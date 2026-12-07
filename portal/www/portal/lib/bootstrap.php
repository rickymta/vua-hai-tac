<?php
/**
 * Portal: shared setup (config, database, session, CSRF, JSON helpers).
 * See docs/superpowers/specs/2026-12-06-portal-design.md.
 */
if (defined('VHT_PORTAL')) {
    return;
}
define('VHT_PORTAL', 1);

date_default_timezone_set('Asia/Ho_Chi_Minh');
error_reporting(E_ALL & ~E_NOTICE & ~E_DEPRECATED);
ini_set('display_errors', '0');

class PortalConfig
{
    const SITE_DB = 't9-rxhzw-web';
    const GAME_DB = 'pirate20002';
    /** Gold given in the game for one xu (the old portal's $bili). */
    const GOLD_PER_XU = 10000;
    /** Xu given to a new account (the old portal gave 1,000,000,000; money now comes from cards). */
    const REGISTER_BONUS = 0;
    /** Largest gold amount of one transfer. */
    const MAX_TRANSFER_GOLD = 2000000000;
    /**
     * Most gold a character may hold: 2^53-1. t_user.gold_num is BIGINT UNSIGNED and the Flash client
     * keeps gold as Number (double), exact up to 2^53 (was 2,147,483,647 while the client used int).
     */
    const MAX_GOLD = 9007199254740991;
    /** Wrong card codes allowed per session within LOCK_WINDOW seconds. */
    const MAX_CARD_FAILS = 10;
    const LOCK_WINDOW = 600;

    private static $cfg = null;

    /** array(host, user, password, recharge base URL) */
    public static function get()
    {
        if (self::$cfg !== null) {
            return self::$cfg;
        }
        $env = @parse_ini_file('/etc/vht-split.env');
        if (is_array($env) && !empty($env['DB'])) {
            // Docker, one container per service: MySQL in "db", recharge API on web:10001.
            self::$cfg = array('host' => $env['DB'], 'user' => 'root', 'pass' => '',
                'recharge' => 'http://' . $env['WEB'] . ':10001/');
        } else {
            // One container or the original VM: read the old portal's settings without running it.
            $src = (string)@file_get_contents(dirname(__FILE__) . '/../../core/config.php');
            $v = array('db_host' => '127.0.0.1', 'db_username' => 'root', 'db_password' => '');
            foreach (array_keys($v) as $k) {
                if (preg_match('/\$' . $k . "\s*=\s*'([^']*)'/", $src, $m)) {
                    $v[$k] = $m[1];
                }
            }
            self::$cfg = array('host' => $v['db_host'], 'user' => $v['db_username'], 'pass' => $v['db_password'],
                'recharge' => 'http://' . $v['db_host'] . ':10001/');
        }
        return self::$cfg;
    }
}

class PortalDb
{
    private static $pdo = null;

    /** One connection to the MySQL server; tables are named with their database. */
    public static function pdo()
    {
        if (self::$pdo === null) {
            $c = PortalConfig::get();
            self::$pdo = new PDO('mysql:host=' . $c['host'] . ';charset=utf8', $c['user'], $c['pass'], array(
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_EMULATE_PREPARES => false,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            ));
            self::$pdo->exec('USE `' . PortalConfig::SITE_DB . '`');
            PortalSchema::ensure(self::$pdo);
        }
        return self::$pdo;
    }

    public static function one($sql, $args = array())
    {
        $st = self::pdo()->prepare($sql);
        $st->execute($args);
        $row = $st->fetch();
        return $row === false ? null : $row;
    }

    public static function all($sql, $args = array())
    {
        $st = self::pdo()->prepare($sql);
        $st->execute($args);
        return $st->fetchAll();
    }

    /** @return int affected rows */
    public static function run($sql, $args = array())
    {
        $st = self::pdo()->prepare($sql);
        $st->execute($args);
        return $st->rowCount();
    }
}

class PortalSchema
{
    public static function ensure(PDO $pdo)
    {
        // Same DDL as the admin dashboard (docs/superpowers/specs/2026-12-06-portal-design.md).
        $pdo->exec("CREATE TABLE IF NOT EXISTS portal_card (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code CHAR(16) NOT NULL,
  value INT UNSIGNED NOT NULL,
  batch VARCHAR(32) NULL,
  note VARCHAR(255) NULL,
  created_at INT UNSIGNED NOT NULL,
  created_by VARCHAR(32) NOT NULL,
  disabled TINYINT(1) NOT NULL DEFAULT 0,
  used_at INT UNSIGNED NULL,
  used_by INT UNSIGNED NULL,
  used_name VARCHAR(64) NULL,
  UNIQUE KEY uk_code (code),
  KEY idx_batch (batch),
  KEY idx_used_by (used_by)
) ENGINE=InnoDB DEFAULT CHARSET=utf8");
        $pdo->exec("CREATE TABLE IF NOT EXISTS portal_ledger (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  account_id INT UNSIGNED NOT NULL,
  created_at INT UNSIGNED NOT NULL,
  kind VARCHAR(16) NOT NULL,
  amount BIGINT NOT NULL,
  balance_after BIGINT NULL,
  ref VARCHAR(64) NULL,
  note VARCHAR(255) NULL,
  KEY idx_account (account_id, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8");
        // Hashed passwords and security codes need more than the old VARCHAR(32).
        $len = $pdo->query("SELECT CHARACTER_MAXIMUM_LENGTH FROM information_schema.COLUMNS
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'account' AND COLUMN_NAME = 'password'")->fetchColumn();
        if ($len !== false && (int)$len < 255) {
            $pdo->exec('ALTER TABLE account MODIFY password VARCHAR(255) NULL, MODIFY Scode VARCHAR(255) NULL');
        }
    }
}

class PortalSession
{
    public static function start()
    {
        if (session_id() === '') {
            session_set_cookie_params(0, '/', '', false, true);
            session_start();
        }
    }

    /** The signed-in account row, or null. The old portal kept the name in accountName. */
    public static function account()
    {
        self::start();
        if (empty($_SESSION['accountName'])) {
            return null;
        }
        return PortalDb::one('SELECT id, name, dj, createtime, logintime FROM account WHERE name = ?',
            array($_SESSION['accountName']));
    }

    public static function signIn($name)
    {
        self::start();
        session_regenerate_id(true);
        $_SESSION['accountName'] = $name;
    }

    public static function signOut()
    {
        self::start();
        $_SESSION = array();
        session_regenerate_id(true);
    }

    public static function csrf()
    {
        self::start();
        if (empty($_SESSION['csrf'])) {
            $_SESSION['csrf'] = bin2hex(openssl_random_pseudo_bytes(16));
        }
        return $_SESSION['csrf'];
    }
}

function portal_json($data, $status = 200)
{
    if ($status !== 200) {
        header('HTTP/1.1 ' . $status . ' ' . ($status === 403 ? 'Forbidden' : 'Error'));
    }
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store');
    echo json_encode($data);
    exit;
}

function portal_fail($message, $status = 200)
{
    portal_json(array('ok' => false, 'error' => $message), $status);
}

/** Constant-time string comparison (hash_equals arrived in PHP 5.6). */
function portal_equals($a, $b)
{
    $a = (string)$a;
    $b = (string)$b;
    if (strlen($a) !== strlen($b)) {
        return false;
    }
    $r = 0;
    for ($i = 0; $i < strlen($a); $i++) {
        $r |= ord($a[$i]) ^ ord($b[$i]);
    }
    return $r === 0;
}

function portal_ip()
{
    return isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
}

function portal_h($s)
{
    return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8');
}
