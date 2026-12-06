<?php
/**
 * Task 10: VhtAdmin::addHero / reset / setLevel / addStars và các thao tác hero_add, reset_*, level_*, stars_*.
 *
 * Trạng thái để lại trên tài khoản thử uid 20400 (không trả lại được, vì game không có hàm ngược và
 * không được tạo hàm như vậy):
 *  - test_hero_add_and_exists: mỗi lần chạy thêm MỘT tướng vào va_user['heroes'] (htid nhỏ nhất trong danh
 *    mục mà tài khoản chưa có, không phải tướng chính, chưa từng có dòng t_hero). htid được in ra.
 *  - test_reset_each_kind: các bộ đếm đặt lại giữ giá trị đặt lại (đều có lợi cho người chơi):
 *    t_smelting.smelt_times = 0; t_treasure.hunt_aviable_num = 9999, gold_refresh_num = 0;
 *    t_element_sys playtimes/movetimes/refreshtimes = 3/15/5; t_haki bellyTimes/goldTimes = 255/0.
 * Mọi thứ khác (cấp tinh bàn, sao tầm bảo, sao chế đồ) được trả về đúng giá trị gốc theo cách game đọc. Riêng
 * va_treasure: nếu ban đầu chưa có khoá red_score (game coi cả hai loại sao là 0, xem TreasureLogic::getInfo) thì sau
 * test có red_score = 0 và purple_score = 0: giá trị game thấy không đổi, nhưng blob khác byte.
 * Tướng chính, đồng đội, phòng thuyền/nghiên cứu: đang TẠM KHOÁ trong Actions (chưa kiểm chứng ghi thật trên tài khoản
 * thử), nên chỉ thử: Actions từ chối không gọi lcserver; gọi thẳng VhtAdmin với cấp hiện tại / thấp hơn thì không ghi gì.
 * Tinh bàn: chỉ nâng khi không có allow_lower; hạ bằng allow_lower rồi nâng trả về đúng gốc.
 */
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Db.php';
require_once dirname(__FILE__) . '/../../lib/Rpcfw.php';
require_once dirname(__FILE__) . '/../../lib/Audit.php';
require_once dirname(__FILE__) . '/../../lib/Players.php';
require_once dirname(__FILE__) . '/../../lib/GameWrite.php';
require_once dirname(__FILE__) . '/../../lib/Readers.php';
require_once dirname(__FILE__) . '/../../lib/Catalog.php';
require_once dirname(__FILE__) . '/../../lib/Actions.php';

const T_UID = 20400;
const T_ADMIN = 't_test_vhtmore';
const T_XML = '/home/pirate/www/_admincp_v4/config/level_up_exp.xml';

function t_act($key, array $params, $uid = T_UID)
{
    return Actions::run($uid, $key, $params, T_ADMIN, '127.0.0.1');
}

function t_pdo_row($sql, array $args)
{
    $st = Db::game()->prepare($sql);
    $st->execute($args);
    $r = $st->fetch(PDO::FETCH_ASSOC);
    if ($r === false) {
        return null;
    }
    foreach ($r as $k => $v) {
        $r[$k] = (int)$v;
    }
    return $r;
}

function t_main_hero_pdo()
{
    return t_pdo_row('SELECT hid, htid, level, exp, all_exp, rebirthNum, upgrade_time FROM t_hero WHERE uid = ? AND htid IN (11001,11002,11003,11004,11005,11006)', array(T_UID));
}

function t_astrolabe_pdo()
{
    return t_pdo_row('SELECT ast_lev, all_levlup_exp FROM t_astrolabe_info WHERE uid = ? AND ast_type = 0', array(T_UID));
}

function t_audit_count($action, $uid = T_UID, $result = null)
{
    $sql = 'SELECT COUNT(*) FROM admin_log WHERE admin_username = ? AND action = ? AND target_uid = ?';
    $args = array(T_ADMIN, $action, (int)$uid);
    if ($result !== null) {
        $sql .= ' AND result = ?';
        $args[] = $result;
    }
    $st = Db::admin()->prepare($sql);
    $st->execute($args);
    return (int)$st->fetchColumn();
}

// Thao tác bị từ chối ngay ở Actions: ok=false, đúng message, không chờ lcserver, một dòng nhật ký 'error'.
function t_refused($key, array $params, $msg, $uid = T_UID)
{
    $n = t_audit_count($key, $uid, 'error');
    $t0 = microtime(true);
    $r = t_act($key, $params, $uid);
    t_assert_eq(false, $r['ok'], $key . ' ' . json_encode($params) . ' bị từ chối');
    t_assert_eq($msg, $r['message'], $key . ' message');
    t_assert_true(microtime(true) - $t0 < 1.0, $key . ' không gọi lcserver');
    t_assert_eq($n + 1, t_audit_count($key, $uid, 'error'), $key . ' nhật ký result=error');
    return $r;
}

// Tổng kinh nghiệm để tướng chính vừa đạt cấp $level theo bảng kinh nghiệm game dùng lúc chạy (btstore EXP_TBL của
// CREATURES[htid].expId, cùng bảng MasterHeroObj::fixLevel dùng): tổng lv_2..lv_<level>, như addMainHero1Level.
function t_game_all_exp($level, $htid = 11002)
{
    Rpcfw::boot();
    $sum = 0;
    foreach (btstore_get()->EXP_TBL[btstore_get()->CREATURES[$htid][CreatureInfoKey::expId]] as $lv => $exp) {
        if ($lv >= 2 && $lv <= $level) {
            $sum += (int)$exp;
        }
    }
    return $sum;
}

// Cùng tổng nhưng theo bảng id 2 của level_up_exp.xml trong trang quản trị cũ (hàm cũ đọc file này).
function t_xml_all_exp($level)
{
    $xml = simplexml_load_file(T_XML);
    foreach ($xml->level_up_exp as $row) {
        if ((int)$row['id'] === 2) {
            $sum = 0;
            for ($i = 2; $i <= $level; $i++) {
                $sum += (int)$row['lv_' . $i];
            }
            return $sum;
        }
    }
    throw new Exception('không thấy bảng id 2 trong level_up_exp.xml');
}

// Tổng kinh nghiệm tinh bàn chính để đạt cấp $level (cùng cách game tính ở Astrolabe::levelUpMain).
function t_astrolabe_exp($level)
{
    Rpcfw::boot();
    $sum = 0;
    $lv = 0;
    foreach (btstore_get()->ASTROLABE_TRAYMAIN as $stage => $ids) {
        foreach ($ids as $cid) {
            if ($lv >= $level) {
                return $sum;
            }
            $lv++;
            $eid = intval(btstore_get()->ASTROLABE_STARS[intval($cid)]['astExpId']);
            foreach (btstore_get()->ASTROLABE_EXP[$eid][1] as $exp => $need) {
                $sum += intval($exp);
            }
        }
    }
    return $sum;
}

function t_astrolabe_max()
{
    Rpcfw::boot();
    $n = 0;
    foreach (btstore_get()->ASTROLABE_TRAYMAIN as $ids) {
        $n += count($ids);
    }
    return $n;
}

// Cấp lớn nhất mà ít nhất một phòng/nghiên cứu đạt được (từng mục còn dừng ở tối đa riêng của nó).
function t_ship_max()
{
    Rpcfw::boot();
    $m = array();
    foreach (array('CABIN_LV', 'ST_LV') as $t) {
        $mx = 0;
        foreach (btstore_get()->$t as $id => $lvs) {
            foreach ($lvs as $lv => $x) {
                $mx = max($mx, $lv);
            }
        }
        $m[] = $mx;
    }
    return max($m);
}

function t_vhtadmin()
{
    Rpcfw::boot();
    t_assert_true(class_exists('VhtAdmin'), 'nạp được VhtAdmin');
    return new VhtAdmin();
}

function test_definitions()
{
    $want = array(
        'hero_add' => array('hero', 'hero'),
        'reset_smelting' => array('reset', 'reset'), 'reset_treasure' => array('reset', 'reset'),
        'reset_element' => array('reset', 'reset'), 'reset_haki' => array('reset', 'reset'),
        'level_astrolabe' => array('level', 'level'), 'level_ship_tech' => array('level', 'level'),
        'level_main_hero' => array('level', 'level'), 'level_partner_hero' => array('level', 'level'),
        'stars_treasure' => array('secondary', 'delta'), 'stars_smelting' => array('secondary', 'delta'),
    );
    foreach ($want as $key => $gk) {
        $d = Actions::find($key);
        t_assert_true($d !== null, 'có thao tác ' . $key);
        t_assert_eq(3, $d['route'], 'route 3: ' . $key);
        t_assert_eq($gk[0], $d['group'], 'group: ' . $key);
        t_assert_eq($gk[1], $d['kind'], 'kind: ' . $key);
        t_assert_true(is_string($d['label']) && $d['label'] !== '' && is_string($d['note']), 'nhãn/ghi chú: ' . $key);
    }
    Rpcfw::boot();
    $mainMax = 0;
    foreach (btstore_get()->EXP_TBL[2] as $lv => $e) {
        $mainMax = max($mainMax, $lv);
    }
    $lim = array('level_main_hero' => array(1, min($mainMax, UserConf::MAX_LEVEL)),
        'level_astrolabe' => array(0, t_astrolabe_max()),
        'level_partner_hero' => array(1, HeroConf::MAX_LEVEL),
        'level_ship_tech' => array(1, t_ship_max()));
    foreach ($lim as $key => $mm) {
        $d = Actions::find($key);
        t_assert_eq($mm[0], $d['min'], 'min cấp: ' . $key);
        t_assert_eq($mm[1], $d['max'], 'max cấp: ' . $key);
    }
    foreach (array('level_main_hero', 'level_partner_hero', 'level_ship_tech') as $key) {
        $d = Actions::find($key);
        t_assert_eq(true, isset($d['disabled']) && $d['disabled'] === true, 'tạm khoá: ' . $key);
        t_assert_eq(Actions::LEVEL_DISABLED_REASON, $d['disabled_reason'], 'lý do khoá: ' . $key);
    }
    $d = Actions::find('level_astrolabe');
    t_assert_true(empty($d['disabled']), 'tinh bàn không bị khoá');
    foreach (array('stars_treasure', 'stars_smelting', 'reset_smelting', 'reset_treasure', 'reset_element', 'reset_haki') as $key) {
        $d = Actions::find($key);
        t_assert_true(strpos($d['note'], 'mở lại màn hình') !== false, 'ghi chú mở lại màn hình: ' . $key);
    }
    $d = Actions::find('level_partner_hero');
    t_assert_eq(HeroConf::MAX_REBIRTH_NUM, $d['rebirth_max'], 'rebirth_max đồng đội');
    t_assert_true(strpos($d['note'], 'Chỉ nâng') === 0, 'ghi chú đồng đội nói chỉ nâng: ' . $d['note']);
    $d = Actions::find('level_ship_tech');
    t_assert_true(strpos($d['note'], 'tối đa riêng') !== false, 'ghi chú phòng thuyền nói về tối đa riêng: ' . $d['note']);
    foreach (array('stars_treasure', 'stars_smelting') as $key) {
        $d = Actions::find($key);
        t_assert_eq(0, $d['min'], 'min: ' . $key);
        t_assert_eq(2000000000, $d['max'], 'max: ' . $key);
    }
}

// Quyết định của controller: switch của PHP 5 so sánh lỏng (0 == 'soul_blue'), nên khoá/kind không phải chuỗi
// phải bị từ chối trước switch. Gọi thẳng trong tiến trình: nếu thiếu kiểm tra thì addSecondary(0, delta 0)
// chỉ đọc rồi trả 'ok' (không ghi gì); các hàm còn lại có kiểm tra ngay từ đầu nên không ghi gì.
function test_non_string_kind_rejected()
{
    $o = t_vhtadmin();
    $calls = array(
        'addSecondary' => array(T_UID, 0, 0),
        'reset' => array(T_UID, 0),
        'setLevel' => array(T_UID, 0, 1, 0),
        'addStars' => array(T_UID, 0, 0),
    );
    foreach ($calls as $m => $args) {
        t_assert_true(method_exists($o, $m), 'VhtAdmin có hàm ' . $m);
        try {
            $ret = call_user_func_array(array($o, $m), $args);
            $msg = 'không ném (trả ' . var_export($ret, true) . ')';
        } catch (Exception $e) {
            $msg = $e->getMessage();
        }
        t_assert_eq('fake', $msg, $m . ' với khoá kiểu int ném fake');
    }
}

// Danh sách cố định các tướng rẻ nhất: sao (CreatureInfoKey::starLevel) 5-6 và phẩm chất (quality) 1-2, thấp nhất
// trong danh mục (tướng chính bộ Mũ Rơm là sao 10-12, phẩm chất 4-6): Laboon, Sư tử Richie, Bò biển Mohmoo, Helmeppo.
// Mỗi lần chạy thêm tướng đầu tiên chưa có; có đủ cả 4 rồi thì chỉ thử phần từ chối. Tài khoản thử nhận tối đa 4 tướng.
function t_cheap_htids()
{
    return array(10031, 10034, 10030, 10032);
}

function test_cheap_htids_are_cheap()
{
    Rpcfw::boot();
    foreach (t_cheap_htids() as $htid) {
        $c = btstore_get()->CREATURES[$htid];
        t_assert_true(Catalog::heroName($htid) !== null, 'htid ' . $htid . ' có trong danh mục');
        t_assert_true($c[CreatureInfoKey::starLevel] <= 6 && $c[CreatureInfoKey::quality] <= 2, 'htid ' . $htid . ' là tướng rẻ');
    }
}

function test_hero_add_and_exists()
{
    Rpcfw::boot();
    t_refused('hero_add', array('htid' => 11001), 'Không thể thêm tướng chính');
    t_refused('hero_add', array('htid' => 999999), 'Tướng không có trong danh mục');
    t_refused('hero_add', array('htid' => 'abc'), 'Mã tướng phải là số nguyên');
    $before = Readers::heroes(T_UID);
    $htid = null;
    foreach (t_cheap_htids() as $h) {
        if (!in_array($h, $before, true)) {
            $htid = $h;
            break;
        }
    }
    if ($htid === null) {
        $h = t_cheap_htids();
        echo '  (bỏ qua phần thêm tướng: uid ' . T_UID . ' đã có cả ' . implode(', ', $h) . "; chỉ thử phần từ chối)\n";
        t_refused('hero_add', array('htid' => $h[0]), 'Người chơi đã có tướng này');
        t_assert_eq($before, Readers::heroes(T_UID), 'không đổi gì');
        return;
    }
    echo "  (thêm tướng rẻ htid $htid vào uid " . T_UID . ", để lại trên tài khoản thử)\n";
    $r = t_act('hero_add', array('htid' => $htid));
    t_assert_true($r['ok'], 'hero_add ok: ' . $r['message']);
    $after = Readers::heroes(T_UID);
    t_assert_true(in_array($htid, $after, true), 'va_user heroes có htid ' . $htid);
    t_assert_eq(count($before) + 1, count($after), 'thêm đúng một tướng');
    t_assert_eq(array_values($before), array_slice($after, 0, count($before)), 'các tướng cũ giữ nguyên');
    t_assert_eq(count($before), $r['before'], 'before = số tướng');
    t_assert_eq(count($after), $r['after'], 'after = số tướng');
    $r = t_refused('hero_add', array('htid' => $htid), 'Người chơi đã có tướng này');
    t_assert_eq($after, Readers::heroes(T_UID), 'lần hai không đổi gì');
}

function t_reset_targets()
{
    return array(
        'smelting' => array('smelt_times' => 0),
        'treasure' => array('hunt_aviable_num' => 9999, 'gold_refresh_num' => 0),
        'element' => array('playtimes' => 3, 'movetimes' => 15, 'refreshtimes' => 5),
        'haki' => array('bellyTimes' => 255, 'goldTimes' => 0),
    );
}

function t_reset_pdo($kind)
{
    $tables = array('smelting' => 't_smelting', 'treasure' => 't_treasure', 'element' => 't_element_sys', 'haki' => 't_haki');
    $t = t_reset_targets();
    return t_pdo_row('SELECT ' . implode(', ', array_keys($t[$kind])) . ' FROM ' . $tables[$kind] . ' WHERE uid = ?', array(T_UID));
}

function test_reset_each_kind()
{
    foreach (t_reset_targets() as $kind => $target) {
        $before = t_reset_pdo($kind);
        t_assert_true($before !== null, 'uid ' . T_UID . ' đã mở ' . $kind);
        $r = Readers::resets(T_UID);
        t_assert_eq($before, $r[$kind], 'Readers khớp PDO trước: ' . $kind);
        $r = t_act('reset_' . $kind, array());
        t_assert_true($r['ok'], 'reset_' . $kind . ' ok: ' . $r['message']);
        t_assert_eq($before, $r['before'], 'before: ' . $kind);
        t_assert_eq($target, $r['after'], 'after: ' . $kind);
        t_assert_eq($target, t_reset_pdo($kind), 'PDO = giá trị đặt lại: ' . $kind);
        echo "  (reset_$kind: " . json_encode($before) . ' -> ' . json_encode($target) . ", để lại)\n";
    }
}

function test_level_main_hero()
{
    Rpcfw::boot();
    $orig = t_main_hero_pdo();
    t_assert_true($orig !== null, 'có tướng chính');
    $r = Readers::levels(T_UID, 'main_hero');
    t_assert_eq(array('level' => $orig['level'], 'exp' => $orig['exp'], 'all_exp' => $orig['all_exp']), $r, 'Readers khớp PDO');
    // Tạm khoá: mọi lời gọi qua Actions bị từ chối trước khi gọi lcserver, kể cả cấp hợp lệ.
    foreach (array($orig['level'], max(1, $orig['level'] - 1), 'abc') as $lv) {
        t_refused('level_main_hero', array('level' => $lv), Actions::LEVEL_DISABLED_REASON);
    }
    t_assert_eq($orig, t_main_hero_pdo(), 't_hero tướng chính không đổi');
    // Gọi thẳng VhtAdmin trong lcserver với cấp hiện tại: chạy phần đọc t_hero / kiểm giới hạn phía game, không ghi gì.
    // (Không gọi thẳng với cấp thấp hơn: nếu module cũ còn nạp thì sẽ hạ cấp thật và không trả lại được all_exp;
    // phần "không hạ khi thiếu allow_lower" của VhtAdmin được thử sống trên tinh bàn và thử thuần ở test_ship_targets.)
    GameWrite::callAdmin(T_UID, 'setLevel', array('main_hero', $orig['level'], 0));
    usleep(1500000);
    t_assert_eq($orig, t_main_hero_pdo(), 't_hero không đổi sau lời gọi thẳng cùng cấp');
}

// all_exp setLevel tính cho tướng chính theo bảng kinh nghiệm game dùng lúc chạy, và khớp cách game sửa cấp lúc đăng
// nhập (MasterHeroObj::fixLevel): từ all_exp đó fixLevel ra đúng cấp, exp 0, không bị "level degrade".
// Ghi chú: bảng id 2 của level_up_exp.xml trong trang cũ KHÁC bảng game dùng (tổng tới cấp 200 vượt cả giới hạn
// int unsigned của cột all_exp), nên không dùng file đó; test in ra độ lệch để báo cáo.
function test_main_hero_exp_table()
{
    t_vhtadmin();
    foreach (array(1, 2, 3, 50, 199, 200) as $lv) {
        t_assert_eq(t_game_all_exp($lv), VhtAdmin::mainHeroAllExp(11002, $lv), 'all_exp cấp ' . $lv);
        $all = VhtAdmin::mainHeroAllExp(11002, $lv);
        $level = 1;
        $exp = $all;
        foreach (btstore_get()->EXP_TBL[2] as $cfgLevel => $cfgExp) {
            $all -= $cfgExp;
            if ($all < 0) {
                break;
            }
            $level = $cfgLevel;
            $exp = $all;
        }
        t_assert_eq(array($lv, 0), array($level, $exp), 'fixLevel ra cấp ' . $lv);
    }
    t_assert_eq(200, VhtAdmin::mainHeroMaxLevel(11002), 'cấp tối đa tướng chính theo bảng');
    echo '  (level_up_exp.xml id 2 của trang cũ: all_exp cấp 200 = ' . t_xml_all_exp(200) . '; bảng game: '
        . t_game_all_exp(200) . '; giới hạn cột all_exp 4294967295)' . "
";
}

function test_level_astrolabe()
{
    $orig = t_astrolabe_pdo();
    t_assert_true($orig !== null, 'có tinh bàn chính');
    t_assert_eq(array('level' => $orig['ast_lev'], 'all_levlup_exp' => $orig['all_levlup_exp']),
        Readers::levels(T_UID, 'astrolabe'), 'Readers khớp PDO');
    $max = t_astrolabe_max();
    t_refused('level_astrolabe', array('level' => $max + 1), 'Cấp phải từ 0 đến ' . $max);
    t_refused('level_astrolabe', array('level' => -1), 'Cấp phải từ 0 đến ' . $max);
    $r = t_act('level_astrolabe', array('level' => $orig['ast_lev']));
    t_assert_true($r['ok'] && $r['message'] === 'Không có gì thay đổi', 'đặt cấp = cấp gốc: ' . $r['message']);
    if ($orig['all_levlup_exp'] !== t_astrolabe_exp($orig['ast_lev']) || $orig['ast_lev'] < 1) {
        echo '  (bỏ qua đổi cấp tinh bàn: cấp gốc ' . $orig['ast_lev'] . ', all_levlup_exp gốc ' . $orig['all_levlup_exp']
            . ' khác giá trị tính theo bảng hoặc không hạ được)' . "\n";
        return;
    }
    $lower = $orig['ast_lev'] - 1;
    t_finally(function () use ($orig, $lower) {
        // Chỉ nâng: yêu cầu cấp thấp hơn mà không có allow_lower thì không đổi gì, không gọi lcserver.
        $n = t_audit_count('level_astrolabe');
        $t0 = microtime(true);
        foreach (array(array('level' => $lower), array('level' => $lower, 'allow_lower' => false),
            array('level' => $lower, 'allow_lower' => 'true'), array('level' => $lower, 'allow_lower' => 1)) as $p) {
            $r = t_act('level_astrolabe', $p);
            t_assert_true($r['ok'], 'hạ khi không có allow_lower: ok ' . json_encode($p) . ': ' . $r['message']);
            t_assert_true(strpos($r['message'], 'Không có gì thay đổi') === 0, 'không đổi gì ' . json_encode($p) . ': ' . $r['message']);
            t_assert_eq($orig, t_astrolabe_pdo(), 'PDO không đổi ' . json_encode($p));
        }
        t_assert_true(microtime(true) - $t0 < 2.0, 'không gọi lcserver');
        t_assert_eq($n + 4, t_audit_count('level_astrolabe'), 'mỗi lần một dòng nhật ký');
        // Phía game cũng không hạ khi thiếu cờ cho phép (gọi thẳng VhtAdmin).
        GameWrite::callAdmin(T_UID, 'setLevel', array('astrolabe', $lower, 0));
        usleep(1500000);
        t_assert_eq($orig, t_astrolabe_pdo(), 'VhtAdmin không hạ tinh bàn khi thiếu allow_lower');
        $r = t_act('level_astrolabe', array('level' => $lower, 'allow_lower' => true));
        t_assert_true($r['ok'], 'hạ cấp ' . $lower . ' với allow_lower ok: ' . $r['message']);
        t_assert_eq(array('ast_lev' => $lower, 'all_levlup_exp' => t_astrolabe_exp($lower)), t_astrolabe_pdo(), 'PDO sau khi hạ');
        t_assert_eq(array('level' => $lower, 'all_levlup_exp' => t_astrolabe_exp($lower)), $r['after'], 'after');
        $r = t_act('level_astrolabe', array('level' => $orig['ast_lev']));
        t_assert_true($r['ok'], 'nâng trả về cấp gốc (không cần allow_lower) ok: ' . $r['message']);
    }, function () use ($orig) {
        if (t_astrolabe_pdo() !== $orig) {
            GameWrite::callAdmin(T_UID, 'setLevel', array('astrolabe', $orig['ast_lev'], 0, 1));
            GameWrite::waitFor(function () use ($orig) {
                return t_astrolabe_pdo() === $orig;
            }, 8.0);
        }
        t_assert_eq($orig, t_astrolabe_pdo(), 'tinh bàn về đúng gốc');
    });
}

// Cấp đích của tướng chính / tinh bàn: không có allow_lower thì max(hiện tại, đích); có thì đúng đích.
function test_level_target_pure()
{
    t_assert_eq(50, Actions::levelTarget(40, 50, false), 'nâng');
    t_assert_eq(60, Actions::levelTarget(60, 50, false), 'không hạ khi thiếu allow_lower');
    t_assert_eq(50, Actions::levelTarget(60, 50, true), 'hạ khi có allow_lower');
    t_assert_eq(50, Actions::levelTarget(50, 50, false), 'bằng');
}

// Đồng đội và phòng thuyền/nghiên cứu: một lần đặt ghi cùng một cấp cho mọi đồng đội / mọi phòng và mọi nghiên cứu,
// nên không trả lại được các cấp khác nhau ban đầu. Chỉ thử phần từ chối (không gọi lcserver, không ghi gì).
function test_level_partner_and_ship_refused()
{
    $st = Db::game()->prepare('SELECT hid, level, rebirthNum, exp FROM t_hero WHERE uid = ? ORDER BY hid');
    $st->execute(array(T_UID));
    $heroes = $st->fetchAll(PDO::FETCH_ASSOC);
    $ship = Readers::levels(T_UID, 'ship_tech');
    // Tạm khoá: Actions từ chối trước khi gọi lcserver, với mọi tham số.
    foreach (array(array('level' => 50), array('level' => 1, 'rebirth' => 0), array('level' => 0), array('level' => 'x')) as $p) {
        t_refused('level_partner_hero', $p, Actions::LEVEL_DISABLED_REASON);
        t_refused('level_ship_tech', $p, Actions::LEVEL_DISABLED_REASON);
    }
    // Gọi thẳng VhtAdmin trong lcserver: đồng đội cấp 1 / chuyển sinh 0 (luôn chỉ nâng) không ghi gì.
    GameWrite::callAdmin(T_UID, 'setLevel', array('partner_hero', 1, 0));
    usleep(1500000);
    $st->execute(array(T_UID));
    t_assert_eq($heroes, $st->fetchAll(PDO::FETCH_ASSOC), 't_hero không đổi');
    t_assert_eq($ship, Readers::levels(T_UID, 'ship_tech'), 'phòng thuyền/nghiên cứu không đổi');
    t_assert_true(is_array($ship['cabins']) && count($ship['cabins']) > 0 && is_array($ship['sci']), 'Readers đọc được phòng thuyền/nghiên cứu');
    $r = Readers::levels(T_UID, 'partner_hero');
    t_assert_eq(count($heroes) - 1, count($r), 'Readers đọc mọi đồng đội (trừ tướng chính)');
}

// Phần tính toán của setLevel đồng đội (hàm thuần, không ghi): chỉ nâng, không bao giờ hạ cấp hay chuyển sinh của
// tướng đang cao hơn; bỏ tướng chính; đổi cấp thì exp về 0; chuyển sinh tăng qua mốc nào thì mở ô trái ác quỷ của mốc đó
// (như HeroObj::openDaimonPos, mốc lấy từ CREATURES[htid].devilFruitSkill), ghi va_hero cùng lần.
function test_partner_changes_plan()
{
    t_vhtadmin();
    $th = VhtAdmin::daimonThresholds(30017);
    t_assert_true(count($th) >= 2, 'có mốc trái ác quỷ cho 30017: ' . json_encode($th));
    $hi = max($th);
    $va = array('daimonApple' => array(), 'arming' => array(5 => 7));
    $rows = array(
        array('hid' => 1, 'htid' => 11002, 'level' => 10, 'rebirthNum' => 0, 'exp' => 5, 'va_hero' => array()),
        array('hid' => 2, 'htid' => 30017, 'level' => 50, 'rebirthNum' => 1, 'exp' => 0, 'va_hero' => $va),
        array('hid' => 3, 'htid' => 30036, 'level' => 40, 'rebirthNum' => 1, 'exp' => 77, 'va_hero' => array()),
        array('hid' => 4, 'htid' => 30036, 'level' => 60, 'rebirthNum' => 2, 'exp' => 9, 'va_hero' => array()),
        array('hid' => 5, 'htid' => 30017, 'level' => 10, 'rebirthNum' => 0, 'exp' => 3, 'va_hero' => $va),
        array('hid' => 6, 'htid' => 30017, 'level' => 10, 'rebirthNum' => $hi, 'exp' => 3,
            'va_hero' => array('daimonApple' => array(0 => 123))),
    );
    $c = VhtAdmin::partnerChanges($rows, 50, 1, 1234);
    t_assert_eq(array(3, 5, 6), array_keys($c), 'chỉ tướng cần nâng (tướng chính, tướng đã đủ/hơn bị bỏ qua)');
    t_assert_eq(array('level' => 50, 'exp' => 0, 'upgrade_time' => 1234), $c[3], 'chỉ nâng cấp: exp về 0, giữ chuyển sinh');
    t_assert_eq(50, $c[6]['level'], 'tướng chuyển sinh cao hơn vẫn được nâng cấp');
    t_assert_true(!isset($c[6]['rebirthNum']) && !isset($c[6]['va_hero']), 'không hạ chuyển sinh, không đụng va_hero');
    // hid 5: chuyển sinh 0 -> 1 mở các ô có mốc 1.
    $want = array();
    foreach ($th as $pos => $need) {
        if ($need >= 1 && $need <= 1) {
            $want[$pos] = 0;
        }
    }
    t_assert_eq(1, $c[5]['rebirthNum'], 'chuyển sinh 0 -> 1');
    t_assert_eq($want, $c[5]['va_hero']['daimonApple'], 'mở ô của mốc 1');
    t_assert_eq(array(5 => 7), $c[5]['va_hero']['arming'], 'giữ phần khác của va_hero');
    // Nhảy 0 -> mốc cao nhất: mở mọi ô có mốc trong (0, cao nhất], giữ ô đã mở (có trái bên trong).
    $c = VhtAdmin::partnerChanges(array(
        array('hid' => 7, 'htid' => 30017, 'level' => 10, 'rebirthNum' => 0, 'exp' => 0,
            'va_hero' => array('daimonApple' => array(99 => 555))),
    ), 10, $hi, 1);
    $want = array(99 => 555);
    foreach ($th as $pos => $need) {
        if ($need >= 1 && $need <= $hi) {
            $want[$pos] = 0;
        }
    }
    ksort($want);
    $got = $c[7]['va_hero']['daimonApple'];
    ksort($got);
    t_assert_eq($want, $got, 'nhảy 0 -> ' . $hi . ' mở mọi ô đã qua mốc');
    t_assert_eq(array('rebirthNum', 'va_hero'), array_keys($c[7]), 'cùng cấp: chỉ ghi chuyển sinh và va_hero');
    // Mục tiêu thấp hơn mọi tướng: không ghi gì.
    t_assert_eq(array(), VhtAdmin::partnerChanges($rows, 1, 0, 1), 'không bao giờ hạ');
    t_assert_eq(3, VhtAdmin::defaultRebirth(60), 'chuyển sinh mặc định như hàm cũ: floor((60-45)/5)');
    t_assert_eq(0, VhtAdmin::defaultRebirth(30), 'chuyển sinh mặc định không âm');
    t_assert_eq(HeroConf::MAX_REBIRTH_NUM, VhtAdmin::defaultRebirth(200), 'chuyển sinh mặc định không vượt tối đa');
}

// Phòng thuyền/nghiên cứu: mỗi phòng và mỗi nghiên cứu dừng ở cấp tối đa của bảng riêng của nó (CABIN_LV[id],
// ST_LV[TECH[id].cost_id]). Dữ liệu thật có bảng ST_LV 20001 chỉ tới cấp 41.
function test_ship_targets_capped_per_id()
{
    t_vhtadmin();
    t_assert_eq(41, VhtAdmin::stCostMaxLevel(20001), 'ST_LV 20001 tối đa 41');
    t_assert_eq(200, VhtAdmin::stCostMaxLevel(10001), 'ST_LV 10001 tối đa 200');
    t_assert_eq(200, VhtAdmin::techMaxLevel(10001), 'nghiên cứu 10001 (cost 10001) tối đa 200');
    t_assert_eq(null, VhtAdmin::techMaxLevel(99999), 'nghiên cứu không có trong TECH: không biết giới hạn');
    t_assert_eq(200, VhtAdmin::cabinMaxLevel(3), 'phòng 3 tối đa 200');
    t_assert_eq(array(1 => 120, 2 => 41, 3 => 7), VhtAdmin::capLevels(array(1 => 5, 2 => 10, 3 => 7), 120,
        array(1 => 200, 2 => 41, 3 => null)), 'cấp đích = min(L, tối đa riêng); không biết tối đa thì giữ nguyên');
    t_assert_eq(array(2 => 50), VhtAdmin::capLevels(array(2 => 50), 30, array(2 => 41)), 'không allow_lower: không hạ');
    t_assert_eq(array(2 => 30), VhtAdmin::capLevels(array(2 => 50), 30, array(2 => 41), true), 'allow_lower: hạ theo L');
    t_assert_eq(array(2 => 41), VhtAdmin::capLevels(array(2 => 10), 120, array(2 => 41), true), 'allow_lower: vẫn dừng ở tối đa riêng');
    $t = VhtAdmin::shipTargets(array(3 => 182), array(10001 => 144, 99999 => 5), 150);
    t_assert_eq(array('cabins' => array(3 => 182), 'sci' => array(10001 => 150, 99999 => 5)), $t, 'shipTargets chỉ nâng');
    $t = VhtAdmin::shipTargets(array(3 => 182), array(10001 => 144, 99999 => 5), 150, true);
    t_assert_eq(array('cabins' => array(3 => 150), 'sci' => array(10001 => 150, 99999 => 5)), $t, 'shipTargets allow_lower');
}

function t_stars_pdo_free_restore($kind, $orig)
{
    $cur = Readers::stars(T_UID);
    if ($cur[$kind] !== $orig) {
        // Cùng một lượng cho đỏ và tím: chỉ trả lại được nếu hai bên lệch như nhau.
        $d = $orig['red'] - $cur[$kind]['red'];
        GameWrite::callAdmin(T_UID, 'addStars', array($kind, $d));
        GameWrite::waitFor(function () use ($kind, $orig) {
            $s = Readers::stars(T_UID);
            return $s[$kind] === $orig;
        }, 8.0);
    }
    $cur = Readers::stars(T_UID);
    t_assert_eq($orig, $cur[$kind], 'sao ' . $kind . ' về đúng gốc');
}

function test_stars_treasure_and_smelting()
{
    $orig = Readers::stars(T_UID);
    foreach (array('treasure', 'smelting') as $kind) {
        $o = $orig[$kind];
        t_assert_true(is_array($o), 'uid ' . T_UID . ' đã mở ' . $kind);
        t_finally(function () use ($kind, $o) {
            $r = t_act('stars_' . $kind, array('value' => 1));
            t_assert_true($r['ok'], 'stars_' . $kind . ' +1 ok: ' . $r['message']);
            $want = array('red' => $o['red'] + 1, 'purple' => $o['purple'] + 1);
            t_assert_eq($o, $r['before'], 'before ' . $kind);
            t_assert_eq($want, $r['after'], 'after +1 ' . $kind);
            $s = Readers::stars(T_UID);
            t_assert_eq($want, $s[$kind], 'Readers sau +1 ' . $kind);
            $r = t_act('stars_' . $kind, array('value' => -1));
            t_assert_true($r['ok'], 'stars_' . $kind . ' -1 ok: ' . $r['message']);
            t_assert_eq($o, $r['after'], 'after -1 ' . $kind);
        }, function () use ($kind, $o) {
            t_stars_pdo_free_restore($kind, $o);
        });
    }
    $r = t_act('stars_treasure', array('value' => 0));
    t_assert_true($r['ok'] && $r['message'] === 'Không có gì thay đổi', 'delta 0: ' . $r['message']);
    t_refused('stars_treasure', array('value' => 'x'), 'Số lượng phải là số nguyên');
    t_assert_eq($orig, Readers::stars(T_UID), 'sao về đúng gốc');
}

function test_not_open_treasure()
{
    $uid = (int)Db::game()->query('SELECT uid FROM t_user WHERE dtime = ' . Players::DTIME_NOT_DEL
        . ' AND uid NOT IN (SELECT uid FROM t_treasure) LIMIT 1')->fetchColumn();
    t_assert_true($uid > 0, 'có uid chưa mở tầm bảo');
    t_refused('stars_treasure', array('value' => 5), 'Người chơi chưa mở tính năng này', $uid);
    t_refused('reset_treasure', array(), 'Người chơi chưa mở tính năng này', $uid);
    usleep(1500000);
    $st = Db::game()->prepare('SELECT COUNT(*) FROM t_treasure WHERE uid = ?');
    $st->execute(array($uid));
    t_assert_eq(0, (int)$st->fetchColumn(), 'không tạo dòng t_treasure');
}

function t_cleanup_audit()
{
    Db::admin()->prepare('DELETE FROM admin_log WHERE admin_username = ?')->execute(array(T_ADMIN));
}

register_shutdown_function('t_cleanup_audit');
t_run(array('test_definitions', 'test_non_string_kind_rejected', 'test_main_hero_exp_table', 'test_partner_changes_plan',
    'test_ship_targets_capped_per_id', 'test_cheap_htids_are_cheap',
    'test_hero_add_and_exists', 'test_reset_each_kind', 'test_level_main_hero', 'test_level_target_pure', 'test_level_astrolabe',
    'test_level_partner_and_ship_refused', 'test_stars_treasure_and_smelting', 'test_not_open_treasure'));
