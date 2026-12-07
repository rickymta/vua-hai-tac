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
const T_ADMIN = 't_test_route1';

function t_pdo_value($field)
{
    $st = Db::game()->prepare('SELECT ' . $field . ' FROM t_user WHERE uid = ?');
    $st->execute(array(T_UID));
    return (int)$st->fetchColumn();
}

function t_audit_count($action)
{
    $st = Db::admin()->prepare('SELECT COUNT(*) FROM admin_log WHERE admin_username = ? AND action = ? AND target_uid = ?');
    $st->execute(array(T_ADMIN, $action, T_UID));
    return (int)$st->fetchColumn();
}

function t_run_action($key, $value, $uid = T_UID)
{
    return Actions::run($uid, $key, array('value' => $value), T_ADMIN, '127.0.0.1');
}

// Trả trường về giá trị gốc qua lcserver (delta), chờ xác nhận.
function t_restore($field, $orig)
{
    Rpcfw::boot();
    $cur = Readers::user(T_UID, $field);
    if ($cur !== $orig) {
        GameWrite::modifyUser(T_UID, $field, $orig - $cur);
        GameWrite::waitFor(function () use ($field, $orig) {
            return Readers::user(T_UID, $field) === $orig;
        }, 8.0, 0.3);
    }
    if (Readers::user(T_UID, $field) !== $orig) {
        throw new Exception('KHÔNG trả lại được ' . $field . ' về ' . $orig);
    }
}

function test_belly_minus_then_plus()
{
    $orig = Readers::user(T_UID, 'belly_num');
    t_finally(function () use ($orig) {
        $r = t_run_action('belly', -1000);
        t_assert_true($r['ok'], 'trừ ok: ' . $r['message']);
        t_assert_eq($orig - 1000, $r['after'], 'after = before - 1000');
        t_assert_eq(false, $r['unconfirmed'], 'unconfirmed=false khi xác nhận được');
        t_assert_eq('Bạc: ' . number_format($orig, 0, ',', '.') . ' → ' . number_format($orig - 1000, 0, ',', '.'),
            $r['message'], 'message: số định dạng vi-VN');
        t_assert_eq($r['after'], Readers::user(T_UID, 'belly_num'), 'Readers khớp after');
        t_assert_eq($r['after'], t_pdo_value('belly_num'), 'PDO khớp after');
        $r = t_run_action('belly', 1000);
        t_assert_true($r['ok'], 'cộng ok: ' . $r['message']);
        t_assert_eq($orig, $r['after'], 'trả lại giá trị gốc');
    }, function () use ($orig) {
        t_restore('belly_num', $orig);
    });
}

function test_audit_written()
{
    $before = t_audit_count('belly');
    test_belly_minus_then_plus();
    t_assert_eq($before + 2, t_audit_count('belly'), 'thêm đúng hai dòng nhật ký');
    $st = Db::admin()->prepare("SELECT COUNT(*) FROM admin_log WHERE admin_username = ? AND action = 'belly' AND target_uid = ? AND result = 'ok'");
    $st->execute(array(T_ADMIN, T_UID));
    t_assert_true((int)$st->fetchColumn() >= 2, 'có dòng result=ok');
}

function test_clamp_lower()
{
    $orig = Readers::user(T_UID, 'gold_num');
    t_finally(function () use ($orig) {
        $r = t_run_action('gold', -($orig + 5));
        t_assert_true($r['ok'], 'ok: ' . $r['message']);
        t_assert_eq(0, $r['after'], 'cắt về 0');
        t_assert_eq(true, $r['clamped'], 'clamped');
        t_assert_eq(0, t_pdo_value('gold_num'), 'PDO thấy 0');
    }, function () use ($orig) {
        t_restore('gold_num', $orig);
    });
}

function test_vip_set()
{
    $orig = Readers::user(T_UID, 'vip');
    $target = $orig >= 12 ? 11 : $orig + 1;
    t_finally(function () use ($orig, $target) {
        $r = t_run_action('vip', $target);
        t_assert_true($r['ok'], 'đặt ok: ' . $r['message']);
        t_assert_eq($target, $r['after'], 'after = target');
        t_assert_eq($target, t_pdo_value('vip'), 'PDO thấy VIP mới');
        $r = t_run_action('vip', $orig);
        t_assert_true($r['ok'], 'trả ok: ' . $r['message']);
        t_assert_eq($orig, $r['after'], 'về gốc');
    }, function () use ($orig) {
        t_restore('vip', $orig);
    });
}

function test_zero_change_no_call()
{
    $orig = Readers::user(T_UID, 'belly_num');
    $n = t_audit_count('belly');
    $t0 = microtime(true);
    $r = t_run_action('belly', 0);
    $dt = microtime(true) - $t0;
    t_assert_true($r['ok'], 'ok');
    t_assert_eq('Không có gì thay đổi', $r['message'], 'message');
    t_assert_eq($orig, $r['after'], 'không đổi');
    t_assert_true($dt < 1.0, 'không chờ lcserver (' . $dt . ' s)');
    t_assert_eq($n + 1, t_audit_count('belly'), 'vẫn ghi một dòng nhật ký');
}

function test_unknown_uid_rejected()
{
    $t0 = microtime(true);
    $st = Db::admin()->prepare('SELECT COUNT(*) FROM admin_log WHERE admin_username = ? AND target_uid = 999999999');
    $st->execute(array(T_ADMIN));
    $n = (int)$st->fetchColumn();
    $r = t_run_action('belly', 1, 999999999);
    t_assert_eq(false, $r['ok'], 'ok=false');
    t_assert_eq('Không tìm thấy người chơi', $r['message'], 'message');
    t_assert_true(microtime(true) - $t0 < 1.0, 'trả về nhanh');
    $st->execute(array(T_ADMIN));
    t_assert_eq($n + 1, (int)$st->fetchColumn(), 'một dòng nhật ký lỗi');
}

function test_waitfor_times_out()
{
    $t0 = microtime(true);
    $ok = GameWrite::waitFor(function () { return false; }, 1.0, 0.2);
    $dt = microtime(true) - $t0;
    t_assert_eq(false, $ok, 'hết giờ trả false');
    t_assert_true($dt >= 0.9 && $dt < 2.0, 'mất ~1 s (' . $dt . ')');
    t_assert_eq(true, GameWrite::waitFor(function () { return true; }, 1.0, 0.2), 'đúng ngay thì true');
}

function test_validation_errors_audited()
{
    $n = t_audit_count('belly');
    $r = t_run_action('belly', 'abc');
    t_assert_eq(false, $r['ok'], 'value lạ bị từ chối');
    t_assert_eq('Số lượng phải là số nguyên', $r['message'], 'message');
    $r2 = Actions::run(T_UID, 'khong_co', array(), T_ADMIN, '127.0.0.1');
    t_assert_eq(false, $r2['ok'], 'action lạ bị từ chối');
    t_assert_eq($n + 1, t_audit_count('belly'), 'một dòng cho belly lỗi');
}

function test_all_definitions()
{
    $keys = array();
    foreach (Actions::all() as $a) {
        foreach (array('key', 'group', 'label', 'route', 'kind', 'min', 'max', 'note') as $k) {
            t_assert_true(array_key_exists($k, $a), 'thiếu ' . $k);
        }
        $keys[] = $a['key'];
    }
    foreach (array('belly', 'gold', 'experience', 'prestige', 'execution', 'vip') as $k) {
        t_assert_true(in_array($k, $keys), 'có ' . $k);
    }
}

function test_modifyuser_rejects_bad_field()
{
    try {
        GameWrite::modifyUser(T_UID, 'uid', 1);
    } catch (Exception $e) {
        return;
    }
    throw new Exception('phải ném lỗi với trường không hợp lệ');
}

function test_clamp_delta_pure()
{
    t_assert_eq(150, Actions::clampDelta(100, 50, 1000), 'cộng thường');
    t_assert_eq(1000, Actions::clampDelta(900, 500, 1000), 'cộng chạm max');
    t_assert_eq(0, Actions::clampDelta(10, -50, 1000), 'trừ xuống dưới 0');
    t_assert_eq(1500, Actions::clampDelta(1500, 10, 1000), 'trên max, cộng: giữ nguyên');
    t_assert_eq(1400, Actions::clampDelta(1500, -100, 1000), 'trên max, trừ: giảm bình thường');
    t_assert_eq(1500, Actions::clampDelta(1500, 0, 1000), 'delta 0');
    t_assert_eq(7, Actions::clampDelta(7, 0, 1000), 'delta 0 thường');
}

function test_resource_definitions_max()
{
    foreach (array('belly', 'gold', 'experience', 'prestige', 'execution') as $k) {
        $d = Actions::find($k);
        t_assert_true($d !== null, 'có định nghĩa ' . $k);
        t_assert_eq(9007199254740991, $d['max'], 'max ' . $k);
        t_assert_eq(9007199254740991, Actions::MAX_RESOURCE, 'MAX_RESOURCE');
        t_assert_eq('resource', $d['group'], 'group ' . $k);
        t_assert_eq('Cộng/trừ; tổng tối đa 9.007.199.254.740.991', $d['note'], 'note ' . $k);
    }
    $e = Actions::find('execution');
    t_assert_eq('Lực hoạt động', $e['label'], 'nhãn execution');
    t_assert_eq('cur_execution', $e['field'], 'field execution');
    t_assert_eq(1, $e['route'], 'route execution');
    t_assert_eq('delta', $e['kind'], 'kind execution');
    t_assert_eq(0, $e['min'], 'min execution');
    $order = array();
    foreach (Actions::all() as $a) {
        $order[] = $a['key'];
    }
    t_assert_eq(array_search('prestige', $order) + 1, array_search('execution', $order), 'execution ngay sau prestige');
}

function test_big_numbers_pure()
{
    t_assert_eq(3399322122, Actions::clampDelta(2199322122, 1200000000, Actions::MAX_RESOURCE), 'clampDelta số lớn');
    t_assert_eq(Actions::MAX_RESOURCE, Actions::clampDelta(Actions::MAX_RESOURCE - 5, 10, Actions::MAX_RESOURCE), 'chạm trần MAX_RESOURCE');
    t_assert_eq(Actions::MAX_RESOURCE, Actions::clampDelta(Actions::MAX_RESOURCE, Actions::MAX_RESOURCE, Actions::MAX_RESOURCE), 'đã ở trần, cộng thêm: giữ nguyên');
    t_assert_eq(9007199254740991, Actions::parseInt('9007199254740991'), 'parse số lớn dạng chuỗi');
    t_assert_eq(9007199254740991, Actions::parseInt(9007199254740991), 'parse số lớn dạng int');
    t_assert_eq(null, Actions::parseInt('9007199254740992'), 'vượt khoảng (chuỗi)');
    t_assert_eq(null, Actions::parseInt(9007199254740992), 'vượt khoảng (int)');
    t_assert_eq(null, Actions::parseInt('99999999999999999'), 'quá 16 chữ số');
}

function test_execution_live()
{
    $orig = Readers::user(T_UID, 'cur_execution');
    t_assert_true(is_int($orig), 'đọc được cur_execution');
    t_finally(function () use ($orig) {
        $r = t_run_action('execution', 1);
        t_assert_true($r['ok'], 'cộng ok: ' . $r['message']);
        t_assert_eq($orig + 1, $r['after'], 'after = before + 1');
        t_assert_eq($orig + 1, t_pdo_value('cur_execution'), 'PDO khớp');
        $r = t_run_action('execution', -1);
        t_assert_true($r['ok'], 'trừ ok: ' . $r['message']);
        t_assert_eq($orig, $r['after'], 'về giá trị gốc');
    }, function () use ($orig) {
        t_restore('cur_execution', $orig);
    });
}

function test_gold_over_int32_live()
{
    $orig = Readers::user(T_UID, 'gold_num');
    t_finally(function () use ($orig) {
        $r = t_run_action('gold', 3000000000);
        t_assert_true($r['ok'], 'cộng ok: ' . $r['message']);
        t_assert_eq($orig + 3000000000, $r['after'], 'after vượt 2^31');
        t_assert_eq($orig + 3000000000, t_pdo_value('gold_num'), 'PDO khớp');
        $r = t_run_action('gold', -3000000000);
        t_assert_true($r['ok'], 'trừ ok: ' . $r['message']);
        t_assert_eq($orig, $r['after'], 'về giá trị gốc');
    }, function () use ($orig) {
        t_restore('gold_num', $orig);
    });
    t_assert_eq($orig, Readers::user(T_UID, 'gold_num'), 'đã trả gold về gốc');
}

// Đẩy Lực hoạt động lên đúng trần rồi trả về gốc (cột BIGINT UNSIGNED, trả về bằng delta chính xác).
function test_execution_clamp_live()
{
    $orig = Readers::user(T_UID, 'cur_execution');
    t_finally(function () use ($orig) {
        $r = t_run_action('execution', Actions::MAX_RESOURCE - 5 - $orig + 10);
        t_assert_true($r['ok'], 'ok: ' . $r['message']);
        t_assert_eq(true, $r['clamped'], 'clamped');
        t_assert_eq(Actions::MAX_RESOURCE, $r['after'], 'after = trần');
        t_assert_eq(Actions::MAX_RESOURCE, Readers::user(T_UID, 'cur_execution'), 'Readers khớp');
    }, function () use ($orig) {
        t_restore('cur_execution', $orig);
    });
    t_assert_eq($orig, Readers::user(T_UID, 'cur_execution'), 'đã trả cur_execution về gốc');
}

function test_out_of_range_rejected()
{
    $n = t_audit_count('gold');
    $r = t_run_action('gold', '9007199254740992');
    t_assert_eq(false, $r['ok'], 'ok=false');
    t_assert_eq('Số lượng phải là số nguyên', $r['message'], 'message');
    t_assert_eq($n + 1, t_audit_count('gold'), 'một dòng nhật ký lỗi');
}

function t_last_audit($action)
{
    $st = Db::admin()->prepare('SELECT * FROM admin_log WHERE admin_username = ? AND action = ? AND target_uid = ? ORDER BY id DESC LIMIT 1');
    $st->execute(array(T_ADMIN, $action, T_UID));
    return $st->fetch();
}

// Lệnh đã gửi tới lcserver: chờ cho nó được áp dụng (giá trị = $want) rồi trả về gốc.
function t_wait_then_restore($field, $want, $orig)
{
    $seen = GameWrite::waitFor(function () use ($field, $want) {
        return Readers::user(T_UID, $field) === $want;
    }, 8.0);
    t_restore($field, $orig);
    t_assert_true($seen, 'lệnh đã gửi thật sự được áp dụng (' . $field . ' = ' . $want . ')');
}

// Hết thời gian chờ xác nhận sau khi đã gửi: không phải "thất bại" mà là "chưa xác nhận" (ok=false, unconfirmed=true),
// thông báo dặn đừng bấm lại, nhật ký result='unconfirmed' với before, after đọc lại và params. Giả lập hết giờ bằng
// thời gian chờ 0 giây (kiểm một lần ngay sau khi gửi, trước khi lcserver kịp ghi).
function test_unconfirmed_on_timeout()
{
    $orig = Readers::user(T_UID, 'belly_num');
    $n = t_audit_count('belly');
    t_finally(function () use ($orig, $n) {
        Actions::$confirmTimeout = 0.0;
        $r = t_run_action('belly', -1);
        Actions::$confirmTimeout = 5.0;
        t_assert_eq(false, $r['ok'], 'ok=false');
        t_assert_eq(true, $r['unconfirmed'], 'unconfirmed=true: ' . $r['message']);
        t_assert_eq(Actions::UNCONFIRMED_MESSAGE, $r['message'], 'message chưa xác nhận');
        t_assert_eq($orig, $r['before'], 'before');
        t_assert_true(is_int($r['after']), 'after là giá trị đọc lại');
        t_assert_eq($n + 1, t_audit_count('belly'), 'đúng một dòng nhật ký');
        $row = t_last_audit('belly');
        t_assert_eq('unconfirmed', $row['result'], 'nhật ký result=unconfirmed');
        t_assert_eq((string)$orig, $row['before_value'], 'nhật ký before');
        t_assert_eq((string)$r['after'], $row['after_value'], 'nhật ký after đọc lại');
        t_assert_eq(array('value' => -1), json_decode($row['params'], true), 'nhật ký params');
    }, function () use ($orig) {
        Actions::$confirmTimeout = 5.0;
        t_wait_then_restore('belly_num', $orig - 1, $orig);
    });
}

// Lỗi xảy ra SAU khi đã gửi lệnh: nhật ký ghi 'unconfirmed' (lệnh đã gửi) kèm thông báo lỗi và before, không phải 'error'.
function test_exception_after_send_is_unconfirmed()
{
    $orig = Readers::user(T_UID, 'belly_num');
    $n = t_audit_count('belly');
    t_finally(function () use ($orig, $n) {
        Actions::$onSent = function () {
            throw new Exception('t_loi_gia_lap');
        };
        $r = t_run_action('belly', -1);
        Actions::$onSent = null;
        t_assert_eq(false, $r['ok'], 'ok=false');
        t_assert_eq(true, $r['unconfirmed'], 'unconfirmed=true: ' . $r['message']);
        t_assert_true(strpos($r['message'], Actions::UNCONFIRMED_MESSAGE) === 0, 'message chưa xác nhận: ' . $r['message']);
        t_assert_true(strpos($r['message'], 't_loi_gia_lap') !== false, 'message có lỗi: ' . $r['message']);
        t_assert_eq($orig, $r['before'], 'giữ before');
        t_assert_eq($n + 1, t_audit_count('belly'), 'đúng một dòng nhật ký');
        $row = t_last_audit('belly');
        t_assert_eq('unconfirmed', $row['result'], 'nhật ký result=unconfirmed');
        t_assert_eq((string)$orig, $row['before_value'], 'nhật ký before');
    }, function () use ($orig) {
        Actions::$onSent = null;
        t_wait_then_restore('belly_num', $orig - 1, $orig);
    });
}

// Lỗi TRƯỚC khi gửi vẫn là 'error' và không có unconfirmed.
function test_error_before_send_not_unconfirmed()
{
    $r = t_run_action('belly', 'abc');
    t_assert_eq(false, $r['ok'], 'ok=false');
    t_assert_eq(false, $r['unconfirmed'], 'unconfirmed=false');
    t_assert_eq('error', t_last_audit('belly')['result'], 'nhật ký error');
}

// Xác nhận lệnh cộng/trừ khi người chơi đổi giá trị cùng lúc: $seen là các giá trị đọc được (đầu tiên là giá trị trước khi
// gửi). Xác nhận khi thấy đúng đích, hoặc hai lần đọc liền nhau chênh đúng bằng lượng đã gửi; còn lại là chưa xác nhận.
function test_delta_applied_pure()
{
    t_assert_eq(false, Actions::deltaApplied(array(100), 150, 50), 'chưa đọc lần nào');
    t_assert_eq(true, Actions::deltaApplied(array(100, 150), 150, 50), 'thấy đúng đích');
    t_assert_eq(true, Actions::deltaApplied(array(100, 100, 150), 150, 50), 'đích ở lần đọc sau');
    t_assert_eq(true, Actions::deltaApplied(array(100, 80, 130), 150, 50), 'người chơi tiêu 20 trước, rồi lệnh +50');
    t_assert_eq(true, Actions::deltaApplied(array(100, 150, 120), 150, 50), 'lệnh +50 rồi người chơi tiêu 30');
    t_assert_eq(false, Actions::deltaApplied(array(100, 130), 150, 50), 'lệnh và người chơi cùng một khoảng: chưa rõ');
    t_assert_eq(false, Actions::deltaApplied(array(100, 100, 100), 150, 50), 'không đổi');
    t_assert_eq(true, Actions::deltaApplied(array(1000, 990, 980), 980, -20), 'trừ');
    t_assert_eq(true, Actions::deltaApplied(array(1000, 1005, 985), 980, -20), 'trừ, người chơi cộng 5 trước');
    $b = array('red' => 1, 'purple' => 2);
    t_assert_eq(true, Actions::deltaApplied(array($b, array('red' => 6, 'purple' => 7)), array('red' => 6, 'purple' => 7),
        array('red' => 5, 'purple' => 5)), 'mảng: đúng đích');
    t_assert_eq(true, Actions::deltaApplied(array($b, array('red' => 0, 'purple' => 2), array('red' => 5, 'purple' => 7)),
        array('red' => 6, 'purple' => 7), array('red' => 5, 'purple' => 5)), 'mảng: chênh đúng lượng gửi');
    t_assert_eq(false, Actions::deltaApplied(array($b, array('red' => 6, 'purple' => 2)), array('red' => 6, 'purple' => 7),
        array('red' => 5, 'purple' => 5)), 'mảng: chỉ một bên đổi');
}

function t_cleanup_audit()
{
    Db::admin()->prepare('DELETE FROM admin_log WHERE admin_username = ?')->execute(array(T_ADMIN));
}

register_shutdown_function('t_cleanup_audit');
t_run(array('test_all_definitions', 'test_modifyuser_rejects_bad_field', 'test_waitfor_times_out', 'test_delta_applied_pure',
    'test_error_before_send_not_unconfirmed', 'test_unconfirmed_on_timeout', 'test_exception_after_send_is_unconfirmed',
    'test_unknown_uid_rejected', 'test_validation_errors_audited', 'test_zero_change_no_call',
    'test_belly_minus_then_plus', 'test_audit_written', 'test_clamp_lower', 'test_vip_set', 'test_clamp_delta_pure', 'test_resource_definitions_max', 'test_big_numbers_pure', 'test_execution_live', 'test_gold_over_int32_live', 'test_execution_clamp_live', 'test_out_of_range_rejected'));
