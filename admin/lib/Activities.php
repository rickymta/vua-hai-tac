<?php
/**
 * Trang "Hoạt động": danh mục mọi hoạt động/event (rpcfw conf/ActivityRegistry.cfg.php) và lịch, thưởng của chúng.
 * Ghi qua code rpcfw (ActivityMgr::save, CData) — route 3, không PDO vào bảng game.
 * Thiết kế: docs/superpowers/specs/2026-12-07-activity-manager-design.md
 */
require_once dirname(__FILE__) . '/Rpcfw.php';
require_once dirname(__FILE__) . '/Catalog.php';

class Activities
{
    const MAX_ITEMS = 20;
    const MAX_TIERS = 20;

    private static function boot()
    {
        Rpcfw::boot();
    }

    private static function ymd($ts)
    {
        return $ts > 0 ? date('YmdHis', $ts) : '';
    }

    /** Danh mục kèm trạng thái hiện tại. */
    public static function all()
    {
        self::boot();
        $now = time();
        $rows = array();
        $over = ActivityMgr::overrides();
        foreach (ActivityRegistryConf::$ITEMS as $key => $it) {
            $rows[] = self::row($key, $it, $over, $now);
        }
        return array('rows' => $rows, 'now' => $now, 'server_open' => ActivityXml::serverOpen(), 'tz_offset' => intval(date('Z', $now)));
    }

    public static function one($key)
    {
        self::boot();
        if (!isset(ActivityRegistryConf::$ITEMS[$key])) {
            return null;
        }
        return self::row($key, ActivityRegistryConf::$ITEMS[$key], ActivityMgr::overrides(), time());
    }

    private static function row($key, $it, $over, $now)
    {
        $hooked = !empty($it['hooked']);
        $r = array(
            'key' => $key,
            'name' => $it['name'],
            'group' => intval($it['group']),
            'hooked' => $hooked,
            'status' => isset($it['status']) ? $it['status'] : '',
            'where' => isset($it['where']) ? $it['where'] : '',
            'per_period' => !empty($it['per_period']),
            'fields' => array(),
            'overridden' => isset($over[$key]),
            'version' => isset($over[$key]) ? $over[$key]['version'] : 0,
            'update_time' => isset($over[$key]) ? $over[$key]['update_time'] : 0,
            'update_by' => isset($over[$key]) ? $over[$key]['update_by'] : '',
            'default' => array('start' => isset($it['start']) ? $it['start'] : '', 'end' => isset($it['end']) ? $it['end'] : ''),
        );
        if (isset($it['fields'])) {
            foreach ($it['fields'] as $f => $def) {
                $r['fields'][] = array('key' => $f, 'type' => $def[0], 'label' => $def[1]);
            }
        }
        if (!$hooked && !isset($it['start'])) {
            $r['state'] = $it['group'] == 0 ? 'fixed' : 'unmanaged';
            return $r;
        }
        $cfg = ActivityMgr::get($key);
        $c = array(
            'enabled' => !empty($cfg['enabled']),
            'start' => isset($cfg['start']) ? self::ymd(ActivityMgr::toTime($cfg['start'])) : '',
            'end' => isset($cfg['end']) ? self::ymd(ActivityMgr::toTime($cfg['end'])) : '',
            'cycle' => isset($cfg['cycle']) ? $cfg['cycle'] : 'none',
            'duration' => isset($cfg['duration']) ? intval($cfg['duration']) : 0,
            'until' => isset($cfg['until']) ? self::ymd(ActivityMgr::toTime($cfg['until'])) : '',
        );
        foreach ($r['fields'] as $f) {
            $k = $f['key'];
            $v = $k === 'rewards' ? ActivityMgr::rewards($key, self::defaultRewards($key)) : (isset($cfg[$k]) ? $cfg[$k] : null);
            $c[$k] = $v;
        }
        $r['cfg'] = $c;
        $cur = ActivityMgr::window($key, null, null, $now);
        $occ = ActivityMgr::occurrenceAt($cfg, $now);
        $r['current'] = $cur ? array('start' => $cur['start'], 'end' => $cur['end']) : null;
        $r['next'] = (!$cur && $occ && $occ[0] > $now) ? array('start' => $occ[0], 'end' => $occ[1]) : null;
        if (!$hooked) {
            $r['state'] = 'unmanaged';
        } elseif (!$c['enabled']) {
            $r['state'] = 'off';
        } elseif ($cur) {
            $r['state'] = 'open';
        } elseif ($r['next']) {
            $r['state'] = 'scheduled';
        } else {
            $r['state'] = 'ended';
        }
        if ($key === 'bounty') {
            $last = ActivityMgr::lastEnded($key, $now);
            $settled = ActivityMgr::settled($key);
            $r['last_ended'] = $last ? array('start' => $last[0], 'end' => $last[1], 'settled' => isset($settled[$last[0]])) : null;
        }
        return $r;
    }

    /** Thưởng mặc định (khi chưa ghi đè) để form hiện sẵn. */
    private static function defaultRewards($key)
    {
        if ($key === 'bounty') {
            return BountyConf::$RANK_REWARDS;
        }
        if ($key === 'sprfest') {
            $ret = array();
            $bt = btstore_get()->REWARD_SPRFEST_WELFARE;
            foreach ($bt['prize_data'] as $day => $p) {
                $ret[$day] = intval($p['item']);
            }
            return $ret;
        }
        return null;
    }

    private static function fail($msg)
    {
        throw new InvalidArgumentException($msg);
    }

    private static function parseTime($v, $label, $allowEmpty)
    {
        $v = trim((string)$v);
        if ($v === '') {
            if (!$allowEmpty) {
                self::fail($label . ' không được để trống');
            }
            return '';
        }
        if (!preg_match('/^\d{14}$/', $v) || strtotime(substr($v, 0, 8) . ' ' . substr($v, 8, 2) . ':' . substr($v, 10, 2) . ':' . substr($v, 12, 2)) === false) {
            self::fail($label . ' phải có dạng YYYYMMDDhhmmss');
        }
        return $v;
    }

    private static function parseItems($v, $label)
    {
        if (!is_array($v)) {
            self::fail($label . ': danh sách vật phẩm không hợp lệ');
        }
        $out = array();
        foreach ($v as $id => $n) {
            $id = intval($id);
            $n = intval($n);
            if ($id <= 0 || $n <= 0) {
                self::fail($label . ': id và số lượng phải là số nguyên dương');
            }
            if (Catalog::itemName($id) === null) {
                self::fail($label . ': không có vật phẩm id ' . $id);
            }
            $out[$id] = $n;
        }
        if (count($out) == 0 || count($out) > self::MAX_ITEMS) {
            self::fail($label . ': cần từ 1 đến ' . self::MAX_ITEMS . ' vật phẩm');
        }
        return $out;
    }

    /** Kiểm tra và chuẩn hoá dữ liệu form -> cfg lưu DB. */
    public static function normalize($key, $in)
    {
        $it = ActivityRegistryConf::$ITEMS[$key];
        $cfg = array();
        $cfg['enabled'] = !empty($in['enabled']);
        $cfg['start'] = self::parseTime(isset($in['start']) ? $in['start'] : '', 'Thời gian bắt đầu', false);
        $cfg['end'] = self::parseTime(isset($in['end']) ? $in['end'] : '', 'Thời gian kết thúc', true);
        $cycle = isset($in['cycle']) ? (string)$in['cycle'] : 'none';
        if (!in_array($cycle, array('none', 'weekly', 'monthly'), true)) {
            self::fail('Chu kỳ phải là none, weekly hoặc monthly');
        }
        $cfg['cycle'] = $cycle;
        if ($cycle === 'none') {
            if ($cfg['end'] === '') {
                self::fail('Không lặp thì cần thời gian kết thúc');
            }
            if ($cfg['end'] <= $cfg['start']) {
                self::fail('Thời gian kết thúc phải sau thời gian bắt đầu');
            }
        } else {
            $d = isset($in['duration']) ? intval($in['duration']) : 0;
            $max = $cycle === 'weekly' ? 7 * 86400 : 28 * 86400;
            if ($d < 3600 || $d > $max) {
                self::fail('Thời lượng mỗi kỳ phải từ 1 giờ đến ' . ($cycle === 'weekly' ? '7' : '28') . ' ngày');
            }
            $cfg['duration'] = $d;
            $cfg['until'] = self::parseTime(isset($in['until']) ? $in['until'] : '', 'Ngày dừng lặp', true);
            $cfg['end'] = '';
        }
        if (isset($it['fields'])) {
            foreach ($it['fields'] as $f => $def) {
                if (!array_key_exists($f, $in) || $in[$f] === null) {
                    continue;
                }
                $v = $in[$f];
                $label = $def[1];
                switch ($def[0]) {
                    case 'int':
                        if (!is_numeric($v) || intval($v) < 0 || intval($v) > 100000000) {
                            self::fail($label . ' phải là số nguyên không âm');
                        }
                        $cfg[$f] = intval($v);
                        if ($f === 'exchange_item' && Catalog::itemName($cfg[$f]) === null) {
                            self::fail($label . ': không có vật phẩm id ' . $cfg[$f]);
                        }
                        break;
                    case 'items':
                        $cfg[$f] = self::parseItems($v, $label);
                        break;
                    case 'tiers':
                        if (!is_array($v) || count($v) == 0 || count($v) > self::MAX_TIERS) {
                            self::fail($label . ': cần từ 1 đến ' . self::MAX_TIERS . ' bậc');
                        }
                        $tiers = array();
                        $prev = 0;
                        foreach (array_values($v) as $i => $t) {
                            $top = isset($t['top']) ? intval($t['top']) : 0;
                            $bottom = isset($t['bottom']) ? intval($t['bottom']) : 0;
                            if ($top != $prev + 1 || $bottom < $top || $bottom > 10000) {
                                self::fail($label . ': bậc ' . ($i + 1) . ' phải nối tiếp hạng trước (từ hạng ' . ($prev + 1) . ')');
                            }
                            $tiers[] = array('top' => $top, 'bottom' => $bottom,
                                'items' => self::parseItems(isset($t['items']) ? $t['items'] : null, $label . ' bậc ' . ($i + 1)));
                            $prev = $bottom;
                        }
                        $cfg[$f] = $tiers;
                        break;
                    case 'libmap':
                        if (!is_array($v)) {
                            self::fail($label . ' không hợp lệ');
                        }
                        $lib = btstore_get()->REWARD_ONLINE_LIB;
                        $map = array();
                        foreach ($v as $day => $id) {
                            $day = intval($day);
                            $id = intval($id);
                            if ($day < 1 || $day > 31 || $id <= 0 || !isset($lib[$id])) {
                                self::fail($label . ': ngày ' . $day . ' có gói thưởng ' . $id . ' không tồn tại');
                            }
                            $map[$day] = $id;
                        }
                        $cfg[$f] = $map;
                        break;
                }
            }
        }
        return $cfg;
    }

    public static function save($key, $in, $by)
    {
        self::boot();
        self::requireHooked($key);
        $cfg = self::normalize($key, $in);
        ActivityMgr::save($key, $cfg, $by);
        return $cfg;
    }

    /**
     * Boss: chuỗi hẹn giờ trận đánh dừng khi hết lịch, nên sau khi lưu lịch mới phải khởi động lại
     * (Boss::rearmTimer, code rpcfw, route 3). Trả về boss_id => 'alive' | 'over' | 'init' | thời điểm trận tới.
     */
    public static function rearmBoss()
    {
        self::boot();
        ActivityXml::serverOpen(); // nạp GameConf (BossUtil cần), boot initExtern của admin chưa nạp
        $ret = array();
        $boss = new Boss();
        foreach (btstore_get()->BOSS as $id => $v) {
            $ret[$id] = $boss->rearmTimer($id);
        }
        return $ret;
    }

    public static function reset($key, $by)

    {
        self::boot();
        self::requireHooked($key);
        ActivityMgr::reset($key, $by);
    }

    /** Chốt kỳ đã kết thúc gần nhất (gửi thưởng xếp hạng). Trả về aid đã chốt. */
    public static function settle($key)
    {
        self::boot();
        if ($key !== 'bounty') {
            self::fail('Hoạt động này không có xếp hạng để chốt');
        }
        $last = ActivityMgr::lastEnded($key);
        if ($last === null) {
            self::fail('Chưa có kỳ nào kết thúc');
        }
        $aid = ActivityMgr::settle($key, $last[0], array('BountyLogic', 'settle'));
        if ($aid == 0) {
            self::fail('Kỳ ' . date('d/m/Y H:i', $last[0]) . ' đã được chốt trước đó');
        }
        return $aid;
    }

    private static function requireHooked($key)
    {
        if (!isset(ActivityRegistryConf::$ITEMS[$key])) {
            self::fail('Không có hoạt động ' . $key);
        }
        if (empty(ActivityRegistryConf::$ITEMS[$key]['hooked'])) {
            self::fail('Hoạt động này chưa được nối với trình quản lý lịch, chỉ xem được');
        }
    }
}
