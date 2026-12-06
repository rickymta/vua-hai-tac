<?php
class Config
{
    const GROUP = 'game20002';
    const GAME_DB = 'pirate20002';
    const T9_DB = 't9-rxhzw-web';
    const ADMIN_DB = 'vht_admin';
    const ENV_FILE = '/etc/vht-split.env';

    private static $values = null;

    public static function get($key)
    {
        if (self::$values === null) {
            $v = @parse_ini_file(self::ENV_FILE);
            if (!is_array($v)) {
                throw new Exception('Không đọc được ' . self::ENV_FILE);
            }
            self::$values = $v;
        }
        if (!isset(self::$values[$key])) {
            throw new Exception('Thiếu khoá cấu hình: ' . $key);
        }
        return (string)self::$values[$key];
    }
}
