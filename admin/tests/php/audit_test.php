<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Db.php';
require_once dirname(__FILE__) . '/../../lib/Audit.php';

function t_audit_cleanup()
{
    Db::admin()->exec("DELETE FROM admin_log WHERE admin_username LIKE 't\_test\_%'");
}

function test_audit_roundtrip()
{
    t_audit_cleanup();
    try {
        Audit::log(array(
            'admin' => 't_test_audit', 'ip' => '127.0.0.1', 'uid' => 20400, 'name' => 'Luffy',
            'action' => 't_test_action', 'params' => array('ten' => 'Bạc', 'n' => 5),
            'before' => 10, 'after' => 15, 'result' => 'ok', 'message' => 'Thành công',
        ));
        $r = Audit::query(array('admin' => 't_test_audit'), 1);
        t_assert_eq(1, $r['total'], 'total');
        $row = $r['rows'][0];
        t_assert_true(strpos($row['params'], 'Bạc') !== false, 'params giữ nguyên chữ Bạc: ' . $row['params']);
        $p = json_decode($row['params'], true);
        t_assert_eq('Bạc', $p['ten'], 'params decode');
        t_assert_eq('t_test_action', $row['action'], 'action');
        t_assert_eq('ok', $row['result'], 'result');
        t_assert_eq(20400, intval($row['target_uid']), 'uid');
        t_assert_eq('Thành công', $row['message'], 'message');
    } catch (Exception $e) {
        t_audit_cleanup();
        throw $e;
    }
    t_audit_cleanup();
}

function test_audit_filter_uid()
{
    t_audit_cleanup();
    try {
        foreach (array(111, 111, 222) as $i => $uid) {
            Audit::log(array('admin' => 't_test_audit', 'ip' => '127.0.0.1', 'uid' => $uid,
                'action' => 't_test_a' . $i, 'result' => 'ok'));
        }
        $r = Audit::query(array('admin' => 't_test_audit', 'uid' => 111), 1);
        t_assert_eq(2, $r['total'], 'total theo uid');
        t_assert_eq(2, count($r['rows']), 'rows theo uid');
        $r = Audit::query(array('admin' => 't_test_audit', 'action' => 't_test_a2'), 1);
        t_assert_eq(1, $r['total'], 'lọc action');
        $r = Audit::query(array('admin' => 't_test_audit'), 1, 2);
        t_assert_eq(3, $r['total'], 'total tổng');
        t_assert_eq(2, count($r['rows']), 'phân trang');
        t_assert_eq('t_test_a2', $r['rows'][0]['action'], 'mới nhất trước');
    } catch (Exception $e) {
        t_audit_cleanup();
        throw $e;
    }
    t_audit_cleanup();
}

// Kết quả 'unconfirmed' (đã gửi lệnh ghi nhưng chưa xác nhận được) được lưu nguyên, không bị gộp thành 'error';
// giá trị lạ vẫn thành 'error'.
function test_audit_unconfirmed_result()
{
    t_audit_cleanup();
    try {
        foreach (array('unconfirmed' => 'unconfirmed', 'error' => 'error', 'x' => 'error') as $in => $want) {
            Audit::log(array('admin' => 't_test_audit', 'ip' => '127.0.0.1', 'uid' => 20400,
                'action' => 't_test_r_' . $in, 'before' => 5, 'after' => 6, 'result' => $in));
            $r = Audit::query(array('admin' => 't_test_audit', 'action' => 't_test_r_' . $in), 1);
            t_assert_eq($want, $r['rows'][0]['result'], 'result ' . $in);
        }
    } catch (Exception $e) {
        t_audit_cleanup();
        throw $e;
    }
    t_audit_cleanup();
}

t_run(array('test_audit_roundtrip', 'test_audit_filter_uid', 'test_audit_unconfirmed_result'));
