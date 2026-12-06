<?php
require_once dirname(__FILE__) . '/Db.php';

class AdminSessionHandler implements SessionHandlerInterface
{
    public function open($savePath, $name)
    {
        return true;
    }

    public function close()
    {
        return true;
    }

    public function read($id)
    {
        $st = Db::admin()->prepare('SELECT data FROM admin_session WHERE id = ? AND updated_at >= ?');
        $st->execute(array($id, time() - Session::IDLE));
        $d = $st->fetchColumn();
        return $d === false ? '' : (string)$d;
    }

    public function write($id, $data)
    {
        $st = Db::admin()->prepare('REPLACE INTO admin_session (id, data, updated_at) VALUES (?,?,?)');
        $st->execute(array($id, $data, time()));
        return true;
    }

    public function destroy($id)
    {
        $st = Db::admin()->prepare('DELETE FROM admin_session WHERE id = ?');
        $st->execute(array($id));
        return true;
    }

    public function gc($maxlifetime)
    {
        $st = Db::admin()->prepare('DELETE FROM admin_session WHERE updated_at < ?');
        $st->execute(array(time() - Session::IDLE));
        return true;
    }
}

class Session
{
    const NAME = 'VHTADMIN';
    const IDLE = 28800;

    private static $started = false;

    public static function start()
    {
        if (self::$started) {
            return;
        }
        ini_set('session.use_cookies', '0');
        ini_set('session.use_only_cookies', '1');
        ini_set('session.use_trans_sid', '0');
        ini_set('session.gc_maxlifetime', (string)self::IDLE);
        ini_set('session.gc_probability', '1');
        ini_set('session.gc_divisor', '100');
        session_name(self::NAME);
        session_set_save_handler(new AdminSessionHandler(), true);

        $id = isset($_COOKIE[self::NAME]) ? $_COOKIE[self::NAME] : '';
        if (is_string($id) && self::validId($id) && self::exists($id)) {
            session_id($id);
        }
        // id lạ hoặc đã hết hạn: để PHP tự sinh id mới (chống session fixation)
        session_start();
        self::$started = true;

        $now = time();
        if (isset($_SESSION['last']) && $now - intval($_SESSION['last']) > self::IDLE) {
            $_SESSION = array();
            session_regenerate_id(true);
        }
        $_SESSION['last'] = $now;
        self::sendCookie();
    }

    public static function regenerate()
    {
        self::start();
        session_regenerate_id(true);
        self::sendCookie();
    }

    public static function destroy()
    {
        self::start();
        $_SESSION = array();
        session_destroy();
        if (!headers_sent()) {
            header('Set-Cookie: ' . self::NAME . '=deleted; Path=/; Expires=Thu, 01 Jan 1970 00:00:01 GMT; Max-Age=0; HttpOnly; SameSite=Strict');
        }
        self::$started = false;
    }

    private static function validId($id)
    {
        return (bool)preg_match('/^[A-Za-z0-9,-]{22,64}$/', $id);
    }

    private static function exists($id)
    {
        $st = Db::admin()->prepare('SELECT COUNT(*) FROM admin_session WHERE id = ? AND updated_at >= ?');
        $st->execute(array($id, time() - self::IDLE));
        return intval($st->fetchColumn()) > 0;
    }

    private static function sendCookie()
    {
        if (!headers_sent()) {
            header('Set-Cookie: ' . self::NAME . '=' . session_id() . '; Path=/; HttpOnly; SameSite=Strict');
        }
    }
}
