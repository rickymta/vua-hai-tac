<?php
require_once dirname(__FILE__) . '/Rpcfw.php';

// Đọc dữ liệu game qua dataproxy (cùng đường với game), dùng để xác nhận sau khi ghi.
class Readers
{
    public static function user($uid, $field)
    {
        if (!preg_match('/^[a-z_]+$/', $field)) {
            throw new InvalidArgumentException('Tên trường không hợp lệ');
        }
        Rpcfw::boot();
        // Cùng truy vấn với UserDao::getUserFieldsByUid nhưng thêm noCache(): cờ này bảo dataproxy
        // bỏ qua cache của nó (LocalQueryCache của game bỏ qua cờ, nhưng chỉ cache dòng có cột uid).
        // Điều kiện bắt buộc: KHÔNG select cột uid ở đây, nếu không LocalQueryCache sẽ trả dòng cũ.
        $data = new CData();
        $rows = $data->select(array($field))->from('t_user')
            ->where(array('uid', '=', (int)$uid))
            ->where(array('status', '!=', UserDef::STATUS_DELETED))
            ->where(array('dtime', '>', Util::getTime()))
            ->noCache()->query();
        $row = empty($rows) ? null : $rows[0];
        if (!is_array($row) || !array_key_exists($field, $row)) {
            throw new Exception('Không đọc được ' . $field . ' của uid ' . (int)$uid);
        }
        return (int)$row[$field];
    }

    // Đọc một dòng của bảng chỉ số phụ qua dataproxy, bỏ qua cache (cùng lý do như user()).
    // Không select cột uid. Trả null khi người chơi chưa có dòng (chưa mở tính năng).
    private static function row($table, array $fields, $uid)
    {
        $data = new CData();
        $rows = $data->select($fields)->from($table)->where(array('uid', '=', (int)$uid))->noCache()->query();
        return empty($rows) ? null : $rows[0];
    }

    private static function intOrNull($row, $field)
    {
        return ($row === null || !array_key_exists($field, $row)) ? null : (int)$row[$field];
    }

    private static function rows($table, array $fields, array $where)
    {
        $data = new CData();
        $data->select($fields)->from($table);
        foreach ($where as $w) {
            $data->where($w);
        }
        $rows = $data->noCache()->query();
        return is_array($rows) ? $rows : array();
    }

    private static function ints(array $row = null, array $fields)
    {
        if ($row === null) {
            return null;
        }
        $res = array();
        foreach ($fields as $f) {
            $res[$f] = isset($row[$f]) ? (int)$row[$f] : 0;
        }
        return $res;
    }

    // Danh sách htid trong va_user['heroes'] (tướng người chơi có, VhtAdmin::addHero thêm vào đây).
    public static function heroes($uid)
    {
        Rpcfw::boot();
        $rows = self::rows('t_user', array('va_user'), array(array('uid', '=', (int)$uid),
            array('status', '!=', UserDef::STATUS_DELETED), array('dtime', '>', Util::getTime())));
        if (empty($rows) || !isset($rows[0]['va_user']['heroes']) || !is_array($rows[0]['va_user']['heroes'])) {
            throw new Exception('Không đọc được danh sách tướng của uid ' . (int)$uid);
        }
        return array_map('intval', array_values($rows[0]['va_user']['heroes']));
    }

    // Bộ đếm mà VhtAdmin::reset đặt lại: kind => cột => int, hoặc null nếu chưa mở tính năng.
    public static function resets($uid)
    {
        Rpcfw::boot();
        $uid = (int)$uid;
        $map = array('smelting' => 't_smelting', 'treasure' => 't_treasure', 'element' => 't_element_sys', 'haki' => 't_haki');
        Rpcfw::vhtAdmin();
        $res = array();
        foreach ($map as $kind => $table) {
            $fields = array_keys(VhtAdmin::resetValues($kind));
            $res[$kind] = self::ints(self::row($table, $fields, $uid), $fields);
        }
        return $res;
    }

    // Điểm sao (VhtAdmin::addStars): kind => array('red' => int, 'purple' => int), hoặc null nếu chưa mở tính năng.
    // Đọc theo đúng cách game hiểu dữ liệu (TreasureLogic::getInfo, MySmelting::addKeyForArtificers).
    public static function stars($uid)
    {
        Rpcfw::boot();
        $uid = (int)$uid;
        $t = self::row('t_treasure', array('va_treasure'), $uid);
        $s = self::row('t_smelting', array('va_smelt_info'), $uid);
        $treasure = null;
        if ($t !== null) {
            $va = is_array($t['va_treasure']) ? $t['va_treasure'] : array();
            // TreasureLogic::getInfo: chưa có red_score thì cả hai loại sao là 0 (bỏ qua purple_score sót lại).
            $has = isset($va['red_score']);
            $treasure = array('red' => $has ? (int)$va['red_score'] : 0,
                'purple' => ($has && isset($va['purple_score'])) ? (int)$va['purple_score'] : 0);
        }
        $smelting = null;
        if ($s !== null) {
            $va = is_array($s['va_smelt_info']) ? $s['va_smelt_info'] : array();
            $in = isset($va['artificers']) && isset($va['integral']) ? $va['integral'] : array();
            $smelting = array('red' => isset($in['red']) ? (int)$in['red'] : 0,
                'purple' => isset($in['purple']) ? (int)$in['purple'] : 0);
        }
        return array('treasure' => $treasure, 'smelting' => $smelting);
    }

    private static function heroRows($uid)
    {
        return self::rows('t_hero', array('hid', 'htid', 'level', 'rebirthNum', 'exp', 'all_exp'),
            array(array('uid', '=', (int)$uid)));
    }

    // Cấp mà VhtAdmin::setLevel đặt, null nếu chưa mở tính năng:
    //  main_hero    => array(level, exp, all_exp) của tướng chính;
    //  astrolabe    => array(level, all_levlup_exp) của tinh bàn chính;
    //  partner_hero => hid => array(htid, level, rebirthNum) của mọi đồng đội (cả ở quán rượu);
    //  ship_tech    => array('cabins' => id phòng => cấp, 'sci' => id nghiên cứu => cấp).
    // Đọc t_hero theo uid (không theo hid) nên LocalQueryCache không dùng tới; noCache bỏ qua cache của dataproxy.
    public static function levels($uid, $kind)
    {
        Rpcfw::boot();
        $uid = (int)$uid;
        switch ($kind) {
            case 'main_hero':
                foreach (self::heroRows($uid) as $r) {
                    if (HeroUtil::isMasterHero((int)$r['htid'])) {
                        return array('level' => (int)$r['level'], 'exp' => (int)$r['exp'], 'all_exp' => (int)$r['all_exp']);
                    }
                }
                return null;
            case 'master_htid':
                foreach (self::heroRows($uid) as $r) {
                    if (HeroUtil::isMasterHero((int)$r['htid'])) {
                        return (int)$r['htid'];
                    }
                }
                return null;
            case 'partner_hero':
                $res = array();
                foreach (self::heroRows($uid) as $r) {
                    if (!HeroUtil::isMasterHero((int)$r['htid'])) {
                        $res[(int)$r['hid']] = array('htid' => (int)$r['htid'], 'level' => (int)$r['level'],
                            'rebirthNum' => (int)$r['rebirthNum']);
                    }
                }
                ksort($res);
                return $res;
            case 'astrolabe':
                $rows = self::rows('t_astrolabe_info', array('ast_lev', 'all_levlup_exp'),
                    array(array('uid', '=', $uid), array('ast_type', '=', 0)));
                return empty($rows) ? null
                    : array('level' => (int)$rows[0]['ast_lev'], 'all_levlup_exp' => (int)$rows[0]['all_levlup_exp']);
            case 'ship_tech':
                $boat = self::rows('t_sailboat', array('va_boat_info'),
                    array(array('uid', '=', $uid), array('status', '!=', DataDef::DELETED)));
                if (empty($boat)) {
                    return null;
                }
                $cabins = array();
                if (isset($boat[0]['va_boat_info']['cabin_id_lv']) && is_array($boat[0]['va_boat_info']['cabin_id_lv'])) {
                    foreach ($boat[0]['va_boat_info']['cabin_id_lv'] as $id => $c) {
                        $cabins[(int)$id] = (int)$c['level'];
                    }
                }
                ksort($cabins);
                $sci = array();
                $st = self::rows('t_sci_tech', array('va_st_info'),
                    array(array('uid', '=', $uid), array('status', '!=', DataDef::DELETED)));
                if (!empty($st) && isset($st[0]['va_st_info']['st_id_lv']) && is_array($st[0]['va_st_info']['st_id_lv'])) {
                    foreach ($st[0]['va_st_info']['st_id_lv'] as $id => $t) {
                        $sci[(int)$id] = (int)$t['lv'];
                    }
                }
                ksort($sci);
                return array('cabins' => $cabins, 'sci' => $sci);
        }
        throw new InvalidArgumentException('kind không hợp lệ: ' . $kind);
    }

    // Chỉ số phụ: key => int, hoặc null nếu chưa mở tính năng. Cùng bảng/cột mà module game ghi
    // (SoulDao, HonourShopDao, ElementSysDao, CruiseDao, SeaSoulDao, JewelryDao, AppleFactoryDao,
    // HakiDao, AstrolabeDAO, t_user.gem_exp).
    // haki: số nhỏ nhất trong 5 chỉ số haki (attack, defense, hp, master, xiuluo); thao tác haki cộng/trừ
    // cùng một lượng cho cả 5, mỗi chỉ số cắt riêng, nên số nhỏ nhất đổi đúng bằng clampDelta.
    public static function secondary($uid)
    {
        Rpcfw::boot();
        $uid = (int)$uid;
        $soul = self::row('t_soul', array('blue', 'purple', 'green'), $uid);
        $honour = self::row('t_honourshop', array('honour_point'), $uid);
        $element = self::row('t_element_sys', array('element_score'), $uid);
        $cruise = self::row('t_cruise', array('carved_stone'), $uid);
        $seasoul = self::row('t_seasoul', array('seasoul_num'), $uid);
        $jewelry = self::row('t_jewelry', array('element', 'energy'), $uid);
        $apple = self::row('t_apple_factory', array('demon_kernel', 'apple_experience'), $uid);
        $hakiRow = self::row('t_haki', array('va_hakiInfo'), $uid);
        $stone = self::row('t_astrolabe_stone', array('stone_num'), $uid);
        $haki = null;
        if ($hakiRow !== null && is_array($hakiRow['va_hakiInfo'])) {
            foreach (array('attack', 'defense', 'hp', 'master', 'xiuluo') as $f) {
                $v = isset($hakiRow['va_hakiInfo'][$f]) ? (int)$hakiRow['va_hakiInfo'][$f] : 0;
                $haki = $haki === null ? $v : min($haki, $v);
            }
        }
        return array(
            'soul_blue' => self::intOrNull($soul, 'blue'),
            'soul_purple' => self::intOrNull($soul, 'purple'),
            'soul_green' => self::intOrNull($soul, 'green'),
            'honour_point' => self::intOrNull($honour, 'honour_point'),
            'element_score' => self::intOrNull($element, 'element_score'),
            'carved_stone' => self::intOrNull($cruise, 'carved_stone'),
            'seasoul_num' => self::intOrNull($seasoul, 'seasoul_num'),
            'jewelry_element' => self::intOrNull($jewelry, 'element'),
            'jewelry_energy' => self::intOrNull($jewelry, 'energy'),
            'demon_kernel' => self::intOrNull($apple, 'demon_kernel'),
            'apple_experience' => self::intOrNull($apple, 'apple_experience'),
            'haki' => $haki,
            'astrolabe_stone' => self::intOrNull($stone, 'stone_num'),
            'gem_exp' => self::user($uid, 'gem_exp'),
        );
    }
}
