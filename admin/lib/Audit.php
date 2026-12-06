<?php
require_once dirname(__FILE__) . '/Db.php';

class Audit
{
    private static function cut($s, $max)
    {
        $s = (string)$s;
        if (function_exists('mb_substr')) {
            return mb_substr($s, 0, $max, 'UTF-8');
        }
        return substr($s, 0, $max);
    }

    private static function enc($v)
    {
        if ($v === null) {
            return null;
        }
        if (is_string($v)) {
            return $v;
        }
        return json_encode($v, JSON_UNESCAPED_UNICODE);
    }

    public static function log(array $e)
    {
        $uid = isset($e['uid']) && $e['uid'] !== '' ? intval($e['uid']) : null;
        $name = isset($e['name']) ? self::cut($e['name'], 64) : null;
        // 'unconfirmed': lệnh ghi đã gửi nhưng chưa xác nhận được (có thể đã được áp dụng). Giá trị lạ thành 'error'.
        $result = (isset($e['result']) && in_array($e['result'], array('ok', 'unconfirmed'), true)) ? $e['result'] : 'error';
        $st = Db::admin()->prepare('INSERT INTO admin_log
            (created_at, admin_username, ip, target_uid, target_name, action, params, before_value, after_value, result, message)
            VALUES (?,?,?,?,?,?,?,?,?,?,?)');
        $st->execute(array(
            time(),
            self::cut(isset($e['admin']) ? $e['admin'] : '', 32),
            self::cut(isset($e['ip']) ? $e['ip'] : '', 45),
            $uid,
            $name,
            self::cut(isset($e['action']) ? $e['action'] : '', 64),
            isset($e['params']) ? self::enc($e['params']) : null,
            isset($e['before']) ? self::enc($e['before']) : null,
            isset($e['after']) ? self::enc($e['after']) : null,
            $result,
            isset($e['message']) ? self::cut($e['message'], 255) : null,
        ));
    }

    public static function query(array $f, $page, $perPage = 50)
    {
        $where = array();
        $args = array();
        if (isset($f['uid']) && $f['uid'] !== '') {
            $where[] = 'target_uid = ?';
            $args[] = intval($f['uid']);
        }
        if (isset($f['action']) && $f['action'] !== '') {
            $where[] = 'action = ?';
            $args[] = (string)$f['action'];
        }
        if (isset($f['admin']) && $f['admin'] !== '') {
            $where[] = 'admin_username = ?';
            $args[] = (string)$f['admin'];
        }
        if (isset($f['from']) && $f['from'] !== '') {
            $where[] = 'created_at >= ?';
            $args[] = intval($f['from']);
        }
        if (isset($f['to']) && $f['to'] !== '') {
            $where[] = 'created_at <= ?';
            $args[] = intval($f['to']);
        }
        $w = $where ? ' WHERE ' . implode(' AND ', $where) : '';
        $pdo = Db::admin();
        $st = $pdo->prepare('SELECT COUNT(*) FROM admin_log' . $w);
        $st->execute($args);
        $total = intval($st->fetchColumn());

        $perPage = max(1, min(500, intval($perPage)));
        $offset = (max(1, intval($page)) - 1) * $perPage;
        // LIMIT/OFFSET là số nguyên đã ép kiểu (không phải dữ liệu người dùng thô).
        $st = $pdo->prepare('SELECT * FROM admin_log' . $w . ' ORDER BY id DESC LIMIT ' . $perPage . ' OFFSET ' . $offset);
        $st->execute($args);
        return array('rows' => $st->fetchAll(), 'total' => $total);
    }
}
