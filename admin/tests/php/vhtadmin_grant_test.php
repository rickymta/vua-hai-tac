<?php
/**
 * Task 3 (cấp thẳng): VhtAdmin::grant, Readers::grants, Players::detail()['grants'] và năm thao tác grant_*.
 *
 * Trạng thái để lại trên tài khoản thử uid 20400 (cấp là vĩnh viễn, game không có hàm thu hồi): mỗi lần chạy cấp
 *  - một thú cưỡi, một trang trí thú cưỡi, một danh hiệu: id nhỏ nhất trong danh mục mà tài khoản chưa có;
 *  - một pet chính và một pet phụ: id đầu tiên trong danh mục (trùng loại được phép), nếu tài khoản đủ điều kiện
 *    (đã xây phòng pet, đã mở tính năng, còn chỗ chứa); không đủ thì chỉ thử đúng thông báo chặn.
 * Các id đã cấp được in ra.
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
const T_ADMIN = 't_test_grant';

function t_labels()
{
    return array('ride' => 'Thú cưỡi', 'decoration' => 'Trang trí thú cưỡi', 'pet' => 'Pet chính',
        'copet' => 'Pet phụ', 'title' => 'Danh hiệu');
}

// Nhãn trong câu thông báo (chữ thường).
function t_lower($label)
{
    return mb_strtolower($label, 'UTF-8');
}

function t_act($key, array $params, $uid = T_UID)
{
    return Actions::run($uid, $key, $params, T_ADMIN, '127.0.0.1');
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
    $all = t_audit_count($key, $uid);
    $t0 = microtime(true);
    $r = t_act($key, $params, $uid);
    t_assert_eq(false, $r['ok'], $key . ' ' . json_encode($params) . ' bị từ chối');
    t_assert_eq(false, $r['unconfirmed'], $key . ' không phải chưa xác nhận');
    t_assert_eq($msg, $r['message'], $key . ' message');
    t_assert_true(microtime(true) - $t0 < 1.0, $key . ' không gọi lcserver');
    t_assert_eq($n + 1, t_audit_count($key, $uid, 'error'), $key . ' nhật ký result=error');
    t_assert_eq($all + 1, t_audit_count($key, $uid), $key . ' đúng một dòng nhật ký');
    return $r;
}

function t_count(array $g, $type)
{
    return in_array($type, array('pet', 'copet'), true) ? count($g[$type]['tids']) : count($g[$type]);
}

function t_tid_count(array $tids, $id)
{
    $n = 0;
    foreach ($tids as $t) {
        if ($t === $id) {
            $n++;
        }
    }
    return $n;
}

function test_definitions()
{
    foreach (t_labels() as $type => $label) {
        $d = Actions::find('grant_' . $type);
        t_assert_true($d !== null, 'có thao tác grant_' . $type);
        t_assert_eq(3, $d['route'], 'route 3: ' . $type);
        t_assert_eq('grant', $d['group'], 'group: ' . $type);
        t_assert_eq('grant', $d['kind'], 'kind: ' . $type);
        t_assert_eq($type, $d['grant'], 'khoá grant: ' . $type);
        t_assert_eq($label, $d['label'], 'nhãn: ' . $type);
        t_assert_eq('Cấp thẳng vào tài khoản, không thu hồi được.', $d['note'], 'ghi chú: ' . $type);
    }
}

function test_readers_shape()
{
    $g = Readers::grants(T_UID);
    foreach (array('ride', 'decoration', 'title') as $t) {
        t_assert_true(isset($g[$t]) && is_array($g[$t]), 'grants.' . $t . ' là mảng');
        foreach ($g[$t] as $v) {
            t_assert_true(is_int($v), 'grants.' . $t . ' toàn số nguyên: ' . json_encode($g[$t]));
        }
    }
    foreach (array('pet', 'copet') as $t) {
        $p = $g[$t];
        t_assert_true(is_int($p['room']) && is_bool($p['open']) && is_int($p['used']) && is_int($p['slots'])
            && is_array($p['tids']), 'grants.' . $t . ' đúng dạng: ' . json_encode($p));
        foreach ($p['tids'] as $v) {
            t_assert_true(is_int($v), 'grants.' . $t . '.tids toàn số nguyên');
        }
        t_assert_true($p['used'] <= count($p['tids']), 'grants.' . $t . ' used <= số con');
    }
    // Danh hiệu khớp MySQL (đọc thẳng, chỉ để đối chiếu).
    $st = Db::game()->prepare('SELECT title_id FROM t_user_title WHERE uid = ? AND status = 1');
    $st->execute(array(T_UID));
    $want = array_map('intval', $st->fetchAll(PDO::FETCH_COLUMN));
    $got = $g['title'];
    sort($want);
    sort($got);
    t_assert_eq($want, $got, 'danh hiệu khớp t_user_title');
    $d = Players::detail(T_UID);
    t_assert_eq($g, $d['grants'], 'Players::detail có grants = Readers::grants');
}

function test_input_refused()
{
    foreach (t_labels() as $type => $label) {
        t_refused('grant_' . $type, array('id' => 'abc'), 'Mã phải là số nguyên');
        t_refused('grant_' . $type, array(), 'Mã phải là số nguyên');
        t_refused('grant_' . $type, array('id' => 999999), 'Mã không có trong danh mục');
    }
}

// Gọi thẳng VhtAdmin (trong tiến trình test, không qua lcserver): đầu vào sai ném fake trước mọi lần ghi.
function test_vhtadmin_rejects_bad_input()
{
    Rpcfw::boot();
    t_assert_true(class_exists('VhtAdmin'), 'nạp được VhtAdmin');
    $o = new VhtAdmin();
    t_assert_true(method_exists($o, 'grant'), 'VhtAdmin có hàm grant');
    $calls = array(array(T_UID, 0, 1), array(T_UID, 'xxx', 1), array(T_UID, 'ride', 999999),
        array(T_UID, 'decoration', 999999), array(T_UID, 'pet', 999999), array(T_UID, 'copet', 999999),
        array(T_UID, 'title', 999999));
    foreach ($calls as $args) {
        try {
            $ret = call_user_func_array(array($o, 'grant'), $args);
            $msg = 'không ném (trả ' . var_export($ret, true) . ')';
        } catch (Exception $e) {
            $msg = $e->getMessage();
        }
        t_assert_eq('fake', $msg, 'grant ' . json_encode($args) . ' ném fake');
    }
}

// ride / decoration / title: cấp id chưa có, rồi cấp lại bị chặn "đã có".
function t_grant_unique($type)
{
    $label = t_labels();
    $label = $label[$type];
    $key = 'grant_' . $type;
    $g = Readers::grants(T_UID);
    $id = null;
    $name = null;
    foreach (Catalog::grants($type) as $r) {
        if (!in_array((int)$r['id'], $g[$type], true)) {
            $id = (int)$r['id'];
            $name = $r['name'];
            break;
        }
    }
    if ($id === null) {
        echo '  (uid ' . T_UID . ' đã có mọi ' . t_lower($label) . " trong danh mục; chỉ thử phần từ chối)\n";
        $all = Catalog::grants($type);
        t_refused($key, array('id' => $all[0]['id']), 'Người chơi đã có ' . t_lower($label) . ' này');
        return;
    }
    echo '  (cấp ' . t_lower($label) . ' ' . $id . ' cho uid ' . T_UID . ", để lại trên tài khoản thử)\n";
    $before = count($g[$type]);
    $n = t_audit_count($key, T_UID, 'ok');
    $all = t_audit_count($key);
    $r = t_act($key, array('id' => (string)$id));
    t_assert_true($r['ok'], $key . ' ok: ' . $r['message']);
    t_assert_eq('Đã cấp ' . t_lower($label) . ' ' . $name . ' (' . $id . ')', $r['message'], $key . ' message');
    t_assert_eq($before, $r['before'], 'before = số mục trước');
    t_assert_eq($before + 1, $r['after'], 'after = before + 1');
    $g2 = Readers::grants(T_UID);
    t_assert_true(in_array($id, $g2[$type], true), 'đã có ' . $id);
    t_assert_eq($before + 1, count($g2[$type]), 'thêm đúng một mục');
    t_assert_eq($n + 1, t_audit_count($key, T_UID, 'ok'), 'nhật ký result=ok');
    t_assert_eq($all + 1, t_audit_count($key), 'đúng một dòng nhật ký');
    t_refused($key, array('id' => $id), 'Người chơi đã có ' . t_lower($label) . ' này');
    t_assert_eq($g2[$type], Readers::grants(T_UID)[$type], 'lần hai không đổi gì');
}

function test_grant_ride()
{
    t_grant_unique('ride');
}

function test_grant_decoration()
{
    t_grant_unique('decoration');
}

function test_grant_title()
{
    t_grant_unique('title');
}

// pet / copet: đủ điều kiện thì cấp (số con có tid đó tăng 1), không đủ thì đúng thông báo chặn.
function t_grant_pet($type)
{
    $label = t_labels();
    $label = $label[$type];
    $key = 'grant_' . $type;
    $g = Readers::grants(T_UID);
    $p = $g[$type];
    $cat = Catalog::grants($type);
    $id = (int)$cat[0]['id'];
    $name = $cat[0]['name'];
    if ($p['room'] == 0) {
        t_refused($key, array('id' => $id), 'Người chơi chưa xây phòng pet');
        return;
    }
    if (!$p['open']) {
        t_refused($key, array('id' => $id), 'Người chơi chưa mở tính năng ' . t_lower($label));
        return;
    }
    if ($p['used'] >= $p['slots']) {
        t_refused($key, array('id' => $id), 'Hết chỗ chứa ' . t_lower($label));
        return;
    }
    echo '  (cấp ' . t_lower($label) . ' ' . $id . ' cho uid ' . T_UID . ' (đang dùng ' . $p['used'] . '/' . $p['slots']
        . ' chỗ), để lại trên tài khoản thử)' . "\n";
    $before = count($p['tids']);
    $same = t_tid_count($p['tids'], $id);
    $n = t_audit_count($key, T_UID, 'ok');
    $all = t_audit_count($key);
    $r = t_act($key, array('id' => $id));
    t_assert_true($r['ok'], $key . ' ok: ' . $r['message']);
    t_assert_eq('Đã cấp ' . t_lower($label) . ' ' . $name . ' (' . $id . ')', $r['message'], $key . ' message');
    t_assert_eq($before, $r['before'], 'before = số con trước');
    t_assert_eq($before + 1, $r['after'], 'after = before + 1');
    $p2 = Readers::grants(T_UID)[$type];
    t_assert_eq($same + 1, t_tid_count($p2['tids'], $id), 'số con tid ' . $id . ' tăng 1');
    t_assert_eq($p['used'] + 1, $p2['used'], 'chỗ đang dùng tăng 1');
    t_assert_eq($n + 1, t_audit_count($key, T_UID, 'ok'), 'nhật ký result=ok');
    t_assert_eq($all + 1, t_audit_count($key), 'đúng một dòng nhật ký');
}

function test_grant_pet()
{
    t_grant_pet('pet');
}

function test_grant_copet()
{
    t_grant_pet('copet');
}

// Người chơi chưa có thuyền (chưa xây phòng pet): bị chặn trước khi gọi lcserver, không tạo dữ liệu.
function test_pet_no_room()
{
    $uid = (int)Db::game()->query('SELECT uid FROM t_user WHERE dtime = ' . Players::DTIME_NOT_DEL
        . ' AND uid NOT IN (SELECT uid FROM t_sailboat) LIMIT 1')->fetchColumn();
    if ($uid <= 0) {
        echo "  (bỏ qua: không có người chơi nào chưa có thuyền)\n";
        return;
    }
    $g = Readers::grants($uid);
    t_assert_eq(0, $g['pet']['room'], 'uid ' . $uid . ' chưa có phòng pet');
    $cat = Catalog::grants('pet');
    t_refused('grant_pet', array('id' => $cat[0]['id']), 'Người chơi chưa xây phòng pet', $uid);
    $cat = Catalog::grants('copet');
    t_refused('grant_copet', array('id' => $cat[0]['id']), 'Người chơi chưa xây phòng pet', $uid);
}

function t_cleanup_audit()
{
    Db::admin()->prepare('DELETE FROM admin_log WHERE admin_username = ?')->execute(array(T_ADMIN));
}

register_shutdown_function('t_cleanup_audit');
t_run(array('test_definitions', 'test_readers_shape', 'test_input_refused', 'test_vhtadmin_rejects_bad_input',
    'test_grant_ride', 'test_grant_decoration', 'test_grant_title', 'test_grant_pet', 'test_grant_copet',
    'test_pet_no_room'));
