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
