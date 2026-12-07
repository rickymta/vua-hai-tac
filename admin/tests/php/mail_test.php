<?php
// LƯU Ý: các test này GỬI THƯ THẬT vào hộp thư của tài khoản thử (uid 20400) và tạo vật phẩm trong
// t_item_*. Thư/vật phẩm test để lại trong hộp thư người chơi thử; KHÔNG xoá thẳng t_mail / t_item
// (người chơi thử tự xoá thư trong game nếu muốn).
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Db.php';
require_once dirname(__FILE__) . '/../../lib/Rpcfw.php';
require_once dirname(__FILE__) . '/../../lib/Catalog.php';
require_once dirname(__FILE__) . '/../../lib/Audit.php';
require_once dirname(__FILE__) . '/../../lib/Players.php';
require_once dirname(__FILE__) . '/../../lib/GameWrite.php';
require_once dirname(__FILE__) . '/../../lib/Readers.php';
require_once dirname(__FILE__) . '/../../lib/Actions.php';
require_once dirname(__FILE__) . '/../../lib/MailSender.php';

const T_UID = 20400;
const T_ADMIN = 't_test_mail';

function t_mail_count($subject = null)
{
    // t_mail được game chia thành t_mail_0..t_mail_9.
    $n = 0;
    for ($i = 0; $i < 10; $i++) {
        if ($subject === null) {
            $st = Db::game()->prepare('SELECT COUNT(*) FROM t_mail_' . $i . ' WHERE reciever_uid = ?');
            $st->execute(array(T_UID));
        } else {
            $st = Db::game()->prepare('SELECT COUNT(*) FROM t_mail_' . $i . ' WHERE reciever_uid = ? AND subject = ?');
            $st->execute(array(T_UID, $subject));
        }
        $n += (int)$st->fetchColumn();
    }
    return $n;
}

function t_item_total()
{
    $n = 0;
    for ($i = 0; $i < 10; $i++) {
        $n += (int)Db::game()->query('SELECT COUNT(*) FROM t_item_' . $i)->fetchColumn();
    }
    return $n;
}

function t_audit_count($action)
{
    $st = Db::admin()->prepare('SELECT COUNT(*) FROM admin_log WHERE admin_username = ? AND action = ? AND target_uid = ?');
    $st->execute(array(T_ADMIN, $action, T_UID));
    return (int)$st->fetchColumn();
}

function t_dress_snapshot()
{
    // Ảnh chụp t_user_dress của mọi người chơi (đọc qua CData/dataproxy, không select cột uid).
    $uids = Db::game()->query('SELECT uid FROM t_user_dress')->fetchAll(PDO::FETCH_COLUMN);
    $o = array();
    foreach ($uids as $u) {
        $d = new CData();
        $r = $d->select(array('cur_dress', 'va_collect_ids', 'va_info'))->from('t_user_dress')
            ->where(array('uid', '=', (int)$u))->noCache()->query();
        $o[(int)$u] = md5(serialize($r));
    }
    return $o;
}

function t_dress_changed(array $a, array $b)
{
    $ch = array();
    foreach ($b as $u => $h) {
        if (!isset($a[$u]) || $a[$u] !== $h) {
            $ch[] = $u;
        }
    }
    return $ch;
}

function t_expect_error($fn, $needle, $msg)
{
    $got = null;
    try {
        call_user_func($fn);
    } catch (Exception $e) {
        $got = $e->getMessage();
    }
    t_assert_true($got !== null, $msg . ': phải ném lỗi');
    t_assert_true(strpos($got, $needle) !== false, $msg . ': thông báo "' . $got . '" thiếu "' . $needle . '"');
}

function test_send_one_item()
{
    $subj = 'T8 một món ' . mt_rand(1000, 9999);
    $before = t_mail_count($subj);
    $r = MailSender::send(T_UID, $subj, 'Nội dung thử', array(120015 => 1));
    t_assert_eq(1, $r['mails'], 'một thư');
    t_assert_eq(1, count($r['item_ids']), 'một id vật phẩm');
    t_assert_eq($before + 1, t_mail_count($subj), 't_mail thêm 1 dòng với tiêu đề vừa gửi');
}

function test_split_into_mails()
{
    $ids = array();
    foreach (Catalog::items() as $it) {
        $ids[(int)$it['id']] = 1;
        if (count($ids) >= 7) {
            break;
        }
    }
    $before = t_mail_count();
    $r = MailSender::send(T_UID, 'T8 chia thư', 'x', $ids);
    t_assert_eq(2, $r['mails'], '7 vật phẩm -> 2 thư');
    t_assert_eq(7, count($r['item_ids']), '7 id');
    t_assert_eq($before + 2, t_mail_count(), 't_mail thêm 2 dòng');
}

function test_over_limit_rejected_before_create()
{
    $before = t_item_total();
    $mb = t_mail_count();
    $stack = ItemAttr::getItemAttr(120015, ItemDef::ITEM_ATTR_NAME_STACKABLE);
    t_expect_error(function () use ($stack) {
        MailSender::send(T_UID, 'T8 quá hạn', 'x', array(120015 => $stack * 51));
    }, 'Quá 50 vật phẩm', 'vượt 50');
    t_assert_eq($before, t_item_total(), 'không tạo vật phẩm');
    t_assert_eq($mb, t_mail_count(), 'không gửi thư');
}

function test_unknown_template_rejected()
{
    $before = t_item_total();
    t_expect_error(function () {
        MailSender::send(T_UID, 'T8 lạ', 'x', array(120015 => 1, 99999999 => 1));
    }, 'Vật phẩm không có trong danh mục', 'mã lạ');
    t_expect_error(function () {
        MailSender::validate('x', 'x', array(80001 => 1));
    }, 'Vật phẩm không có trong danh mục', 'quả ác quỷ không có trong ITEMS');
    t_assert_eq($before, t_item_total(), 'không tạo vật phẩm');
    t_expect_error(function () {
        MailSender::send(T_UID, 'T8 qty', 'x', array(120015 => 0));
    }, 'Số lượng', 'qty 0');
}

function test_default_subject()
{
    $before = t_mail_count('Quà từ quản trị viên');
    MailSender::send(T_UID, '  ', 'x', array(120015 => 1));
    t_assert_eq($before + 1, t_mail_count('Quà từ quản trị viên'), 'tiêu đề mặc định');
}

function test_action_send_items()
{
    $a0 = t_audit_count('send_items');
    $m0 = t_mail_count();
    $r = Actions::run(T_UID, 'send_items', array('subject' => 'T8 action', 'content' => 'c',
        'items' => array(array('id' => 120015, 'qty' => 1), array('id' => 120015, 'qty' => 1))), T_ADMIN, '127.0.0.1');
    t_assert_true($r['ok'], 'ok: ' . $r['message']);
    t_assert_eq($r['before'] + 1, $r['after'], 'số thư chưa đọc +1');
    t_assert_eq($m0 + 1, t_mail_count(), 'một thư');
    t_assert_eq($a0 + 1, t_audit_count('send_items'), 'một dòng nhật ký');
}

function test_action_over_limit_logged()
{
    $a0 = t_audit_count('send_items');
    $it0 = t_item_total();
    $r = Actions::run(T_UID, 'send_items', array('subject' => 's', 'content' => 'c',
        'items' => array(array('id' => 120015, 'qty' => 100000000000))), T_ADMIN, '127.0.0.1');
    t_assert_true(!$r['ok'], 'không ok');
    t_assert_true(strpos($r['message'], 'Quá 50 vật phẩm') !== false, 'thông báo: ' . $r['message']);
    t_assert_eq($it0, t_item_total(), 'không tạo vật phẩm');
    t_assert_eq($a0 + 1, t_audit_count('send_items'), 'vẫn ghi nhật ký');
}

function test_action_pack_gem_lv8()
{
    $m0 = t_mail_count();
    $r = Actions::run(T_UID, 'pack_gem_lv8', array('stacks' => 1), T_ADMIN, '127.0.0.1');
    t_assert_true($r['ok'], 'ok: ' . $r['message']);
    t_assert_eq($m0 + 2, t_mail_count(), 'gói đá quý: 2 thư');
}

function test_action_pack_default_and_bad_stacks()
{
    $m0 = t_mail_count();
    $r = Actions::run(T_UID, 'pack_ancient_crystal', array(), T_ADMIN, '127.0.0.1');
    t_assert_true($r['ok'], 'mặc định ok: ' . $r['message']);
    t_assert_eq($m0 + 1, t_mail_count(), 'gói cổ đại: 1 thư');
    $r = Actions::run(T_UID, 'pack_ancient_crystal', array('stacks' => 11), T_ADMIN, '127.0.0.1');
    t_assert_true(!$r['ok'], 'stacks 11 bị từ chối');
    t_assert_eq($m0 + 1, t_mail_count(), 'không gửi thêm');
}

function test_dress_send_direct_is_unsafe_and_action_uses_player_thread()
{
    // MailSender::send trong tiến trình admin (không có phiên người chơi) ném lỗi với thời trang;
    // thao tác send_items phải đi đường 3 (luồng người chơi) và gửi được.
    $d0 = t_dress_snapshot();
    $it0 = t_item_total();
    $threw = false;
    try {
        MailSender::send(T_UID, 'T2 dress direct', 'x', array(2100001 => 1));
    } catch (Exception $e) {
        $threw = true;
    }
    t_assert_true($threw, 'gửi thẳng thời trang trong tiến trình admin phải ném lỗi (uid 0)');
    t_assert_eq(array(), t_dress_changed($d0, t_dress_snapshot()), 'gửi thẳng lỗi không đổi t_user_dress');
    t_assert_eq($it0, t_item_total(), 'gửi thẳng lỗi không tạo vật phẩm');
}

function test_action_send_dress()
{
    $a0 = t_audit_count('send_items');
    $m0 = t_mail_count();
    $d0 = t_dress_snapshot();
    $it0 = t_item_total();
    $r = Actions::run(T_UID, 'send_items', array('subject' => 'T2 thời trang', 'content' => 'c',
        'items' => array(array('id' => 2100001, 'qty' => 1))), T_ADMIN, '127.0.0.1');
    t_assert_true($r['ok'], 'ok: ' . $r['message']);
    t_assert_eq($r['before'] + 1, $r['after'], 'số thư chưa đọc +1');
    t_assert_eq($m0 + 1, t_mail_count(), 'một thư');
    t_assert_eq($it0 + 1, t_item_total(), 'thư có một vật phẩm mới');
    t_assert_eq(array(), t_dress_changed($d0, t_dress_snapshot()), 'không uid nào đổi t_user_dress (2100001 không thuộc lớp nhân vật của 20400)');
    t_assert_eq($a0 + 1, t_audit_count('send_items'), 'một dòng nhật ký');
}

function test_action_send_dress_mixed_and_plain_unchanged()
{
    $m0 = t_mail_count();
    $r = Actions::run(T_UID, 'send_items', array('subject' => 'T2 hỗn hợp', 'content' => 'c',
        'items' => array(array('id' => 2100001, 'qty' => 1), array('id' => 120015, 'qty' => 1))), T_ADMIN, '127.0.0.1');
    t_assert_true($r['ok'], 'ok: ' . $r['message']);
    t_assert_eq($m0 + 1, t_mail_count(), 'hai vật phẩm -> một thư');
}

function test_dress_exception_after_send_is_unconfirmed()
{
    $a0 = t_audit_count('send_items');
    t_finally(function () use ($a0) {
        Actions::$onSent = function () {
            throw new Exception('t_loi_gia_lap');
        };
        $r = Actions::run(T_UID, 'send_items', array('subject' => 'T2 lỗi sau gửi', 'content' => 'c',
            'items' => array(array('id' => 2100001, 'qty' => 1))), T_ADMIN, '127.0.0.1');
        Actions::$onSent = null;
        t_assert_eq(false, $r['ok'], 'ok=false');
        t_assert_eq(true, $r['unconfirmed'], 'unconfirmed=true: ' . $r['message']);
        t_assert_true(strpos($r['message'], 't_loi_gia_lap') !== false, 'message có lỗi: ' . $r['message']);
        t_assert_eq($a0 + 1, t_audit_count('send_items'), 'một dòng nhật ký');
        $st = Db::admin()->prepare('SELECT result FROM admin_log WHERE admin_username = ? AND action = ? AND target_uid = ? ORDER BY id DESC LIMIT 1');
        $st->execute(array(T_ADMIN, 'send_items', T_UID));
        t_assert_eq('unconfirmed', $st->fetchColumn(), 'nhật ký result=unconfirmed');
    }, function () {
        Actions::$onSent = null;
    });
}

function test_dress_blank_subject_uses_default()
{
    // Tiêu đề chỉ có khoảng trắng: đường thời trang dùng tiêu đề mặc định như đường thường.
    $d0 = t_mail_count('Quà từ quản trị viên');
    $r = Actions::run(T_UID, 'send_items', array('subject' => '   ', 'content' => 'c',
        'items' => array(array('id' => 2100001, 'qty' => 1))), T_ADMIN, '127.0.0.1');
    t_assert_true($r['ok'], 'ok: ' . $r['message']);
    t_assert_eq($d0 + 1, t_mail_count('Quà từ quản trị viên'), 'thư thời trang có tiêu đề mặc định');
}

function test_has_dress()
{
    t_assert_true(MailSender::hasDress(array(2100001 => 1, 120015 => 1)), 'có thời trang');
    t_assert_true(!MailSender::hasDress(array(120015 => 1)), 'không có thời trang');
}

function test_definitions()
{
    foreach (array('send_items' => 'mail', 'pack_ancient_crystal' => 'pack', 'pack_all_blue' => 'pack', 'pack_gem_lv8' => 'pack') as $k => $kind) {
        $d = Actions::find($k);
        t_assert_true($d !== null, "có $k");
        t_assert_eq($kind, $d['kind'], "kind $k");
        t_assert_eq(2, $d['route'], "route $k");
    }
}

Rpcfw::boot();
t_run(array('test_definitions', 'test_send_one_item', 'test_split_into_mails', 'test_over_limit_rejected_before_create',
    'test_unknown_template_rejected', 'test_default_subject', 'test_action_send_items', 'test_action_over_limit_logged',
    'test_action_pack_gem_lv8', 'test_action_pack_default_and_bad_stacks',
    'test_has_dress', 'test_dress_send_direct_is_unsafe_and_action_uses_player_thread', 'test_action_send_dress',
    'test_action_send_dress_mixed_and_plain_unchanged', 'test_dress_exception_after_send_is_unconfirmed', 'test_dress_blank_subject_uses_default'));
