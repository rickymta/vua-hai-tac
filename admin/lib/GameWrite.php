<?php
require_once dirname(__FILE__) . '/Rpcfw.php';

// Mọi thao tác ghi vào game đi qua lcserver (asyncExecuteRequest), không bao giờ qua PDO.
class GameWrite
{
    private static $userFields = array('belly_num', 'gold_num', 'experience_num', 'prestige_num', 'cur_execution', 'vip');

    public static function modifyUser($uid, $field, $delta)
    {
        if (!in_array($field, self::$userFields, true)) {
            throw new InvalidArgumentException('Trường không được phép: ' . $field);
        }
        Rpcfw::boot();
        $uid = (int)$uid;
        $proxy = new ServerProxy();
        $proxy->asyncExecuteRequest($uid, 'user.modifyUserByOther', array($uid, array($field => (int)$delta)));
    }

    public static function callAdmin($uid, $method, array $args)
    {
        Rpcfw::boot();
        $uid = (int)$uid;
        $proxy = new ServerProxy();
        $proxy->asyncExecuteRequest($uid, 'vhtadmin.' . $method, array_merge(array($uid), $args));
    }

    // Thử lại $check mỗi $interval giây, tối đa $timeout giây.
    public static function waitFor($check, $timeout = 5.0, $interval = 0.3)
    {
        $end = microtime(true) + $timeout;
        while (true) {
            if (call_user_func($check)) {
                return true;
            }
            $left = $end - microtime(true);
            if ($left <= 0) {
                return false;
            }
            usleep((int)(min($interval, $left) * 1000000));
        }
    }
}
