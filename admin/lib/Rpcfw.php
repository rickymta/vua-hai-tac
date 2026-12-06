<?php
require_once dirname(__FILE__) . '/Config.php';

class Rpcfw
{
    private static $booted = false;

    public static function boot()
    {
        if (self::$booted) {
            return;
        }
        if (!defined('ROOT')) {
            define('ROOT', '/home/pirate/rpcfw');
            define('LIB_ROOT', ROOT . '/lib');
            define('EXLIB_ROOT', ROOT . '/exlib');
            define('DEF_ROOT', ROOT . '/def');
            define('CONF_ROOT', ROOT . '/conf');
            define('LOG_ROOT', ROOT . '/log');
            define('MOD_ROOT', ROOT . '/module');
            define('HOOK_ROOT', ROOT . '/hook');
            define('COV_ROOT', ROOT . '/cov');
        }
        require_once DEF_ROOT . '/Define.def.php';
        if (!function_exists('btstore_get')) {
            require_once LIB_ROOT . '/SimpleBtstore.php';
        }
        require_once DEF_ROOT . '/Classes.def.php';
        spl_autoload_register(array('Rpcfw', 'autoload'));

        RPCContext::getInstance()->getFramework()->initExtern(
            Config::GROUP, Config::get('DB'), Util::genLogId(), Config::GAME_DB, time(), 0);
        self::$booted = true;
    }

    // Lớp VhtAdmin (module rpcfw của trang quản trị): trang quản trị dùng các hàm tính thuần của nó (giới hạn cấp,
    // giá trị đích). Trong vht-logic lớp nạp qua Classes.def.php đã vá; nơi chưa vá (vht-admin) thì nạp bản trong admin/.
    public static function vhtAdmin()
    {
        self::boot();
        if (!class_exists('VhtAdmin', true)) {
            require_once dirname(__FILE__) . '/../rpcfw/module/vhtadmin/VhtAdmin.class.php';
        }
    }

    public static function autoload($className)
    {
        $key = strtolower($className);
        if (isset(ClassDef::$ARR_CLASS[$key])) {
            require_once ROOT . '/' . ClassDef::$ARR_CLASS[$key];
        }
    }
}
