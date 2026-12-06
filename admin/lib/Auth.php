<?php
require_once dirname(__FILE__) . '/Api.php';
require_once dirname(__FILE__) . '/Db.php';
require_once dirname(__FILE__) . '/Session.php';
require_once dirname(__FILE__) . '/Csrf.php';
require_once dirname(__FILE__) . '/Audit.php';

class Auth
{
    const MAX_FAILS = 5;
    const LOCK_SECONDS = 900;
    const MIN_PASSWORD = 8;
    // Hash giả để thời gian phản hồi của tên không tồn tại gần giống tên có thật
    const DUMMY_HASH = '$2y$10$abcdefghijklmnopqrstuuYhS2Cq4m1pE0T7oXJrYpV8y7QwQe1Ge';

    private static function audit($user, $ip, $result, $message)
    {
        Audit::log(array('admin' => $user, 'ip' => $ip, 'action' => 'login',
            'result' => $result, 'message' => $message));
    }

    public static function login($username, $password, $ip)
    {
        $username = (string)$username;
        $password = (string)$password;
        $pdo = Db::admin();
        $now = time();

        $st = $pdo->prepare('SELECT id, password_hash, locked_until FROM admin_user WHERE username = ?');
        $st->execute(array($username));
        $u = $st->fetch();

        if (!$u) {
            password_verify($password, self::DUMMY_HASH);
            self::audit($username, $ip, 'error', 'Sai tên đăng nhập hoặc mật khẩu');
            return array('ok' => false, 'code' => 'bad_credentials', 'until' => 0);
        }

        if (intval($u['locked_until']) > $now) {
            self::audit($username, $ip, 'error', 'Tài khoản đang bị khoá');
            return array('ok' => false, 'code' => 'locked', 'until' => intval($u['locked_until']));
        }

        if (!password_verify($password, $u['password_hash'])) {
            // locked_until đặt trước failed_count: MySQL đánh giá SET từ trái sang phải
            $up = $pdo->prepare('UPDATE admin_user SET
                locked_until = IF(failed_count + 1 >= ?, ?, locked_until),
                failed_count = IF(failed_count + 1 >= ?, 0, failed_count + 1)
                WHERE id = ?');
            $up->execute(array(self::MAX_FAILS, $now + self::LOCK_SECONDS, self::MAX_FAILS, $u['id']));
            $st = $pdo->prepare('SELECT locked_until FROM admin_user WHERE id = ?');
            $st->execute(array($u['id']));
            $lu = intval($st->fetchColumn());
            if ($lu > $now) {
                self::audit($username, $ip, 'error', 'Sai mật khẩu quá ' . self::MAX_FAILS . ' lần, tài khoản bị khoá');
                return array('ok' => false, 'code' => 'locked', 'until' => $lu);
            }
            self::audit($username, $ip, 'error', 'Sai tên đăng nhập hoặc mật khẩu');
            return array('ok' => false, 'code' => 'bad_credentials', 'until' => 0);
        }

        $up = $pdo->prepare('UPDATE admin_user SET failed_count = 0, locked_until = 0, last_login_at = ? WHERE id = ?');
        $up->execute(array($now, $u['id']));
        Session::regenerate();
        $_SESSION['user'] = $username;
        unset($_SESSION['csrf']);
        self::audit($username, $ip, 'ok', 'Đăng nhập thành công');
        return array('ok' => true);
    }

    public static function user()
    {
        Session::start();
        return isset($_SESSION['user']) && is_string($_SESSION['user']) ? $_SESSION['user'] : null;
    }

    public static function requireUser()
    {
        $u = self::user();
        if ($u === null) {
            Api::error('unauthorized', 'Phiên đăng nhập đã hết, hãy đăng nhập lại', 401);
        }
        return $u;
    }

    public static function logout()
    {
        Session::destroy();
    }

    public static function changePassword($user, $old, $new)
    {
        if (strlen((string)$new) < self::MIN_PASSWORD) {
            return false;
        }
        $pdo = Db::admin();
        $st = $pdo->prepare('SELECT password_hash FROM admin_user WHERE username = ?');
        $st->execute(array($user));
        $h = $st->fetchColumn();
        if ($h === false || !password_verify((string)$old, $h)) {
            return false;
        }
        $up = $pdo->prepare('UPDATE admin_user SET password_hash = ? WHERE username = ?');
        $up->execute(array(password_hash($new, PASSWORD_BCRYPT), $user));
        return true;
    }
}
