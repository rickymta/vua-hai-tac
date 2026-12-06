<?php
// Quản lý tài khoản admin: add <tên> | passwd <tên> | list
require_once dirname(__FILE__) . '/../lib/Config.php';
require_once dirname(__FILE__) . '/../lib/Db.php';

function fail($msg)
{
    fwrite(STDERR, $msg . "\n");
    exit(1);
}

function read_secret($prompt)
{
    $tty = function_exists('posix_isatty') && posix_isatty(STDIN);
    if ($tty) {
        fwrite(STDERR, $prompt);
        system('stty -echo');
    }
    $line = fgets(STDIN);
    if ($tty) {
        system('stty echo');
        fwrite(STDERR, "\n");
    }
    if ($line === false) {
        fail('Không đọc được mật khẩu.');
    }
    return rtrim($line, "\r\n");
}

function read_password()
{
    $p1 = read_secret('Mật khẩu: ');
    $p2 = read_secret('Nhập lại mật khẩu: ');
    if ($p1 !== $p2) {
        fail('Hai lần nhập mật khẩu không khớp.');
    }
    if (strlen($p1) < 8) {
        fail('Mật khẩu phải có tối thiểu 8 ký tự.');
    }
    return $p1;
}

function check_name($name)
{
    if (!is_string($name) || !preg_match('/^[a-zA-Z0-9_]{3,32}$/', $name)) {
        fail('Tên phải gồm 3-32 ký tự chữ, số hoặc gạch dưới.');
    }
}

function user_exists($pdo, $name)
{
    $st = $pdo->prepare('SELECT COUNT(*) FROM admin_user WHERE username=?');
    $st->execute(array($name));
    return intval($st->fetchColumn()) > 0;
}

$cmd = isset($argv[1]) ? $argv[1] : '';
$name = isset($argv[2]) ? $argv[2] : '';

try {
    $pdo = Db::admin();
    if ($cmd === 'add') {
        check_name($name);
        if (user_exists($pdo, $name)) {
            fail('Tài khoản đã tồn tại: ' . $name);
        }
        $hash = password_hash(read_password(), PASSWORD_BCRYPT);
        $st = $pdo->prepare('INSERT INTO admin_user (username, password_hash, created_at) VALUES (?,?,?)');
        $st->execute(array($name, $hash, time()));
        echo "Đã tạo tài khoản $name\n";
    } elseif ($cmd === 'passwd') {
        check_name($name);
        if (!user_exists($pdo, $name)) {
            fail('Không có tài khoản: ' . $name);
        }
        $hash = password_hash(read_password(), PASSWORD_BCRYPT);
        $st = $pdo->prepare('UPDATE admin_user SET password_hash=?, failed_count=0, locked_until=0 WHERE username=?');
        $st->execute(array($hash, $name));
        echo "Đã đổi mật khẩu cho $name\n";
    } elseif ($cmd === 'list') {
        $rows = $pdo->query('SELECT username, created_at, last_login_at FROM admin_user ORDER BY id')->fetchAll();
        foreach ($rows as $r) {
            echo $r['username'] . "\tcreated=" . date('Y-m-d H:i:s', $r['created_at'])
                . "\tlast_login=" . ($r['last_login_at'] ? date('Y-m-d H:i:s', $r['last_login_at']) : '-') . "\n";
        }
    } else {
        fail("Cách dùng: admin-user.php add <tên> | passwd <tên> | list");
    }
} catch (Exception $e) {
    fail('Lỗi: ' . $e->getMessage());
}
