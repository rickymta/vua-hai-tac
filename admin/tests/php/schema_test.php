<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Db.php';
require_once dirname(__FILE__) . '/../../lib/Schema.php';

function t_cli($input, $args)
{
    $cmd = 'printf ' . escapeshellarg($input) . ' | ' . escapeshellarg(PHP_BINARY)
        . ' -c /home/pirate/programs/php/lib/php.ini '
        . escapeshellarg(dirname(__FILE__) . '/../../bin/admin-user.php') . ' ' . $args . ' 2>&1';
    $out = array();
    $rc = 0;
    exec($cmd, $out, $rc);
    return array($rc, implode("\n", $out));
}

function t_cleanup()
{
    Db::admin()->exec("DELETE FROM admin_user WHERE username LIKE 't\_test\_%'");
}

function test_schema_creates_tables()
{
    Schema::ensure();
    $rows = Db::admin()->query('SHOW TABLES FROM vht_admin')->fetchAll(PDO::FETCH_COLUMN);
    foreach (array('admin_user', 'admin_log', 'admin_session') as $t) {
        t_assert_true(in_array($t, $rows), 'thiếu bảng ' . $t);
    }
}

function test_cli_add_and_verify()
{
    t_cleanup();
    try {
        list($rc, $out) = t_cli("matkhau123\nmatkhau123\n", 'add t_test_admin');
        t_assert_eq(0, $rc, 'exit 0: ' . $out);
        $st = Db::admin()->prepare('SELECT password_hash FROM admin_user WHERE username=?');
        $st->execute(array('t_test_admin'));
        $h = $st->fetchColumn();
        t_assert_true($h !== false && password_verify('matkhau123', $h), 'password_verify đúng');
    } catch (Exception $e) {
        t_cleanup();
        throw $e;
    }
    t_cleanup();
}

function test_cli_rejects_short_password()
{
    t_cleanup();
    list($rc, $out) = t_cli("abc12\nabc12\n", 'add t_test_short');
    $st = Db::admin()->prepare('SELECT COUNT(*) FROM admin_user WHERE username=?');
    $st->execute(array('t_test_short'));
    $n = intval($st->fetchColumn());
    t_cleanup();
    t_assert_true($rc !== 0, 'mật khẩu ngắn phải exit khác 0');
    t_assert_eq(0, $n, 'không được tạo user');
}

function test_cli_rejects_duplicate()
{
    t_cleanup();
    list($rc1, $o1) = t_cli("matkhau123\nmatkhau123\n", 'add t_test_dup');
    list($rc2, $o2) = t_cli("matkhau123\nmatkhau123\n", 'add t_test_dup');
    t_cleanup();
    t_assert_eq(0, $rc1, 'lần 1 ok: ' . $o1);
    t_assert_true($rc2 !== 0, 'lần 2 phải lỗi');
}

function test_cli_passwd_resets_lock()
{
    t_cleanup();
    t_cli("matkhau123\nmatkhau123\n", 'add t_test_pw');
    Db::admin()->exec("UPDATE admin_user SET failed_count=5, locked_until=99999999999 WHERE username='t_test_pw'");
    list($rc, $out) = t_cli("matkhau456\nmatkhau456\n", 'passwd t_test_pw');
    $r = Db::admin()->query("SELECT * FROM admin_user WHERE username='t_test_pw'")->fetch();
    t_cleanup();
    t_assert_eq(0, $rc, 'passwd ok: ' . $out);
    t_assert_eq(0, intval($r['failed_count']), 'failed_count=0');
    t_assert_eq(0, intval($r['locked_until']), 'locked_until=0');
    t_assert_true(password_verify('matkhau456', $r['password_hash']), 'hash mới');
}

t_run(array('test_schema_creates_tables', 'test_cli_add_and_verify', 'test_cli_rejects_short_password',
    'test_cli_rejects_duplicate', 'test_cli_passwd_resets_lock'));
