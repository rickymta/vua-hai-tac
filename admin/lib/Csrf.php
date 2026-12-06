<?php
require_once dirname(__FILE__) . '/Api.php';
require_once dirname(__FILE__) . '/Session.php';

class Csrf
{
    public static function token()
    {
        Session::start();
        if (empty($_SESSION['csrf'])) {
            $_SESSION['csrf'] = bin2hex(openssl_random_pseudo_bytes(32));
        }
        return $_SESSION['csrf'];
    }

    // So sánh hằng thời gian (PHP 5.5 chưa có hash_equals)
    public static function equals($a, $b)
    {
        $a = (string)$a;
        $b = (string)$b;
        $la = strlen($a);
        $lb = strlen($b);
        $diff = $la ^ $lb;
        $n = $la < $lb ? $la : $lb;
        for ($i = 0; $i < $n; $i++) {
            $diff |= ord($a[$i]) ^ ord($b[$i]);
        }
        return $diff === 0;
    }

    public static function check()
    {
        Session::start();
        $sent = isset($_SERVER['HTTP_X_CSRF_TOKEN']) ? $_SERVER['HTTP_X_CSRF_TOKEN'] : '';
        return !empty($_SESSION['csrf']) && $sent !== '' && self::equals($_SESSION['csrf'], $sent);
    }

    public static function requireToken()
    {
        if (!self::check()) {
            Api::error('csrf', 'Mã bảo vệ (CSRF) không hợp lệ, hãy tải lại trang', 403);
        }
    }
}
