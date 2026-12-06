<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Db.php';
require_once dirname(__FILE__) . '/../../lib/Rpcfw.php';
require_once dirname(__FILE__) . '/../../lib/Audit.php';
require_once dirname(__FILE__) . '/../../lib/Players.php';
require_once dirname(__FILE__) . '/../../lib/GameWrite.php';
require_once dirname(__FILE__) . '/../../lib/Readers.php';
require_once dirname(__FILE__) . '/../../lib/Actions.php';

const T_UID = 20400;
const T_ADMIN = 't_test_vhtadmin';
const T_NOTE = 'Nếu người chơi đang mở màn hình này trong game, giá trị mới hiện ra khi mở lại màn hình.';

// key => array(bảng, cột) để đọc đối chứng bằng PDO (chỉ đọc). haki nằm trong va_hakiInfo (AMF), không đọc bằng PDO.
function t_keys()
{
    return array(
        'soul_blue' => array('t_soul', 'blue'),
        'soul_purple' => array('t_soul', 'purple'),
        'soul_green' => array('t_soul', 'green'),
        'honour_point' => array('t_honourshop', 'honour_point'),
        'element_score' => array('t_element_sys', 'element_score'),
        'carved_stone' => array('t_cruise', 'carved_stone'),
        'seasoul_num' => array('t_seasoul', 'seasoul_num'),
        'jewelry_element' => array('t_jewelry', 'element'),
        'jewelry_energy' => array('t_jewelry', 'energy'),
        'demon_kernel' => array('t_apple_factory', 'demon_kernel'),
        'apple_experience' => array('t_apple_factory', 'apple_experience'),
        'haki' => null,
        'astrolabe_stone' => array('t_astrolabe_stone', 'stone_num'),
        'gem_exp' => array('t_user', 'gem_exp'),
    );
}

function t_pdo_secondary($key, $uid = T_UID)
{
    $keys = t_keys();
    $tc = $keys[$key];
    $st = Db::game()->prepare('SELECT ' . $tc[1] . ' FROM ' . $tc[0] . ' WHERE uid = ?');
    $st->execute(array((int)$uid));
    $v = $st->fetchColumn();
    return $v === false ? null : (int)$v;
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

function t_run_action($key, $value, $uid = T_UID)
{
    return Actions::run($uid, $key, array('value' => $value), T_ADMIN, '127.0.0.1');
}

// Trả chỉ số phụ về giá trị gốc qua vhtadmin (delta), chờ xác nhận.
function t_restore_secondary($key, $orig)
{
    $cur = Readers::secondary(T_UID);
    if ($cur[$key] !== $orig) {
        GameWrite::callAdmin(T_UID, 'addSecondary', array($key, $orig - $cur[$key]));
        GameWrite::waitFor(function () use ($key, $orig) {
            $s = Readers::secondary(T_UID);
            return $s[$key] === $orig;
        }, 8.0, 0.3);
    }
    $cur = Readers::secondary(T_UID);
    if ($cur[$key] !== $orig) {
        throw new Exception('KHÔNG trả lại được ' . $key . ' về ' . $orig . ' (đang ' . var_export($cur[$key], true) . ')');
    }
}

function test_definitions()
{
    foreach (array_keys(t_keys()) as $key) {
        $d = Actions::find('secondary_' . $key);
        t_assert_true($d !== null, 'có thao tác secondary_' . $key);
        t_assert_eq(3, $d['route'], 'route 3: ' . $key);
        t_assert_eq('delta', $d['kind'], 'kind delta: ' . $key);
        t_assert_eq(0, $d['min'], 'min 0: ' . $key);
        t_assert_eq(2000000000, $d['max'], 'max: ' . $key);
        t_assert_eq(T_NOTE, $d['note'], 'note: ' . $key);
        t_assert_eq($key, $d['secondary'], 'khoá chỉ số phụ: ' . $key);
    }
}

function test_reader_matches_pdo()
{
    $s = Readers::secondary(T_UID);
    t_assert_eq(array_keys(t_keys()), array_keys($s), 'đủ khoá, đúng thứ tự');
    foreach (t_keys() as $key => $tc) {
        if ($tc === null) {
            t_assert_true($s[$key] === null || is_int($s[$key]), 'haki là int hoặc null');
            continue;
        }
        t_assert_eq(t_pdo_secondary($key), $s[$key], 'Readers khớp PDO: ' . $key);
    }
}

function test_detail_has_secondary()
{
    $d = Players::detail(T_UID);
    t_assert_true(isset($d['secondary']) && is_array($d['secondary']), 'detail có secondary');
    t_assert_eq(array_keys(t_keys()), array_keys($d['secondary']), 'đủ khoá trong detail');
    t_assert_true(is_int($d['secondary']['gem_exp']), 'gem_exp luôn có');
}

function test_each_key_minus_then_back()
{
    $orig = Readers::secondary(T_UID);
    $done = 0;
    foreach (t_keys() as $key => $tc) {
        if ($orig[$key] === null) {
            echo "  (bỏ qua $key: uid " . T_UID . " chưa mở)\n";
            continue;
        }
        $before = $orig[$key];
        $v = $before >= 1 ? -1 : 1;
        t_finally(function () use ($key, $tc, $before, $v) {
            $r = t_run_action('secondary_' . $key, $v);
            t_assert_true($r['ok'], $key . ' ok: ' . $r['message']);
            t_assert_eq($before, $r['before'], $key . ' before');
            t_assert_eq($before + $v, $r['after'], $key . ' after = before ' . ($v > 0 ? '+1' : '-1'));
            $s = Readers::secondary(T_UID);
            t_assert_eq($before + $v, $s[$key], $key . ' Readers khớp after');
            if ($tc !== null) {
                t_assert_eq($before + $v, t_pdo_secondary($key), $key . ' PDO khớp after');
            }
            $r = t_run_action('secondary_' . $key, -$v);
            t_assert_true($r['ok'], $key . ' trả lại ok: ' . $r['message']);
            t_assert_eq($before, $r['after'], $key . ' về gốc');
            if ($tc !== null) {
                t_assert_eq($before, t_pdo_secondary($key), $key . ' PDO về gốc');
            }
        }, function () use ($key, $before) {
            t_restore_secondary($key, $before);
        });
        $done++;
    }
    t_assert_true($done >= 10, 'đã thử ít nhất 10 khoá (' . $done . ')');
    t_assert_eq($orig, Readers::secondary(T_UID), 'mọi chỉ số phụ về đúng giá trị gốc');
}

function test_zero_change_no_call()
{
    $n = t_audit_count('secondary_soul_blue');
    $t0 = microtime(true);
    $r = t_run_action('secondary_soul_blue', 0);
    t_assert_true($r['ok'], 'ok');
    t_assert_eq('Không có gì thay đổi', $r['message'], 'message');
    t_assert_true(microtime(true) - $t0 < 1.0, 'không chờ lcserver');
    t_assert_eq($n + 1, t_audit_count('secondary_soul_blue'), 'một dòng nhật ký');
}

function test_clamp_upper_no_call()
{
    $s = Readers::secondary(T_UID);
    $max = 2000000000;
    $before = $s['soul_blue'];
    t_assert_true($before !== null && $before <= $max, 'soul_blue đã mở, không vượt giới hạn');
    $r = t_run_action('secondary_soul_blue', $max - $before + 5);
    t_assert_true($r['ok'], 'ok: ' . $r['message']);
    t_assert_eq(true, $r['clamped'], 'clamped');
    t_assert_eq($max, $r['after'], 'after = giới hạn');
    t_assert_true(strpos($r['message'], 'Đã cắt về giới hạn') === 0, 'message báo cắt: ' . $r['message']);
    t_restore_secondary('soul_blue', $before);
}

// VhtAdmin tự cắt về [0, 2000000000] dù lời gọi gửi lượng vượt giới hạn (gọi thẳng, không qua Actions).
function test_vhtadmin_clamps_itself()
{
    $s = Readers::secondary(T_UID);
    $orig = $s['element_score'];
    t_assert_true($orig !== null && $orig < 2000000000, 'element_score đã mở và dưới giới hạn');
    t_finally(function () use ($orig) {
        GameWrite::callAdmin(T_UID, 'addSecondary', array('element_score', 2000000000 - $orig + 12345));
        t_assert_true(GameWrite::waitFor(function () {
            $s = Readers::secondary(T_UID);
            return $s['element_score'] === 2000000000;
        }), 'cắt trên về 2000000000');
        GameWrite::callAdmin(T_UID, 'addSecondary', array('element_score', -2000000000 - 12345));
        t_assert_true(GameWrite::waitFor(function () {
            $s = Readers::secondary(T_UID);
            return $s['element_score'] === 0;
        }), 'cắt dưới về 0');
    }, function () use ($orig) {
        t_restore_secondary('element_score', $orig);
    });
}

function test_not_open_feature()
{
    $uid = (int)Db::game()->query('SELECT uid FROM t_user WHERE dtime = ' . Players::DTIME_NOT_DEL
        . ' AND uid NOT IN (SELECT uid FROM t_soul) LIMIT 1')->fetchColumn();
    t_assert_true($uid > 0, 'có uid chưa mở linh hồn');
    $n = t_audit_count('secondary_soul_blue', $uid, 'error');
    $t0 = microtime(true);
    $r = t_run_action('secondary_soul_blue', 5, $uid);
    t_assert_eq(false, $r['ok'], 'ok=false');
    t_assert_eq('Người chơi chưa mở tính năng này', $r['message'], 'message');
    t_assert_true(microtime(true) - $t0 < 1.0, 'không gọi lcserver');
    t_assert_eq($n + 1, t_audit_count('secondary_soul_blue', $uid, 'error'), 'nhật ký result=error');
    usleep(1500000);
    $st = Db::game()->prepare('SELECT COUNT(*) FROM t_soul WHERE uid = ?');
    $st->execute(array($uid));
    t_assert_eq(0, (int)$st->fetchColumn(), 'không tạo dòng t_soul');
}

function test_guard_rejects_other_session()
{
    Rpcfw::boot();
    t_assert_true(class_exists('VhtAdmin'), 'nạp được VhtAdmin qua Classes.def.php');
    $o = new VhtAdmin();
    $ctx = RPCContext::getInstance();
    $old = $ctx->getSession('global.uid');
    $ctx->setSession('global.uid', 999999999);
    try {
        $o->addSecondary(T_UID, 'soul_blue', 0);
        $msg = 'không ném';
    } catch (Exception $e) {
        $msg = $e->getMessage();
    }
    $ctx->setSession('global.uid', $old);
    t_assert_eq('fake', $msg, 'uid lệch phiên ném fake');
    try {
        $o->addSecondary(0, 'soul_blue', 0);
        $msg = 'không ném';
    } catch (Exception $e) {
        $msg = $e->getMessage();
    }
    t_assert_eq('fake', $msg, 'uid 0 ném fake');
}

function test_patch_idempotent()
{
    exec('sh /home/pirate/admin/tools/patch-rpcfw.sh 2>&1', $out, $code);
    t_assert_eq(0, $code, 'patch-rpcfw.sh lần hai thành công: ' . implode(' | ', $out));
    foreach (array('/home/pirate/rpcfw/def/Classes.def.php', '/home/pirate/rpcfw/conf/Framework.cfg.php') as $f) {
        // Đúng một mục 'vhtadmin' (dòng Classes.def.php còn chứa đường dẫn module/vhtadmin/).
        t_assert_eq(1, substr_count(file_get_contents($f), "'vhtadmin'"), 'đúng một chuỗi vhtadmin trong ' . $f);
        t_assert_true(is_file($f . '.orig'), 'có ' . $f . '.orig');
        t_assert_eq(0, substr_count(file_get_contents($f . '.orig'), 'vhtadmin'), '.orig là bản gốc: ' . $f);
    }
    t_assert_eq(file_get_contents('/home/pirate/admin/rpcfw/module/vhtadmin/VhtAdmin.class.php'),
        file_get_contents('/home/pirate/rpcfw/module/vhtadmin/VhtAdmin.class.php'), 'module đã chép vào rpcfw');
}

function t_cleanup_audit()
{
    Db::admin()->prepare('DELETE FROM admin_log WHERE admin_username = ?')->execute(array(T_ADMIN));
}

register_shutdown_function('t_cleanup_audit');
t_run(array('test_patch_idempotent', 'test_definitions', 'test_reader_matches_pdo', 'test_detail_has_secondary',
    'test_guard_rejects_other_session', 'test_zero_change_no_call', 'test_clamp_upper_no_call',
    'test_vhtadmin_clamps_itself', 'test_not_open_feature',
    'test_each_key_minus_then_back'));
