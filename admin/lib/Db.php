<?php
require_once dirname(__FILE__) . '/Config.php';

class Db
{
    private static $conns = array();

    private static function connect($name, $dbname)
    {
        if (!isset(self::$conns[$name])) {
            $dsn = 'mysql:host=' . Config::get('DB') . ';dbname=' . $dbname . ';charset=utf8';
            self::$conns[$name] = new PDO($dsn, 'root', '', array(
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_EMULATE_PREPARES => false,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            ));
        }
        return self::$conns[$name];
    }

    public static function game()
    {
        return self::connect('game', Config::GAME_DB);
    }

    public static function t9()
    {
        return self::connect('t9', Config::T9_DB);
    }

    public static function admin()
    {
        if (!isset(self::$conns['admin'])) {
            require_once dirname(__FILE__) . '/Schema.php';
            Schema::ensure();
        }
        return self::connect('admin', Config::ADMIN_DB);
    }
}
