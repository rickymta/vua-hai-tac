<?php
require_once dirname(__FILE__) . '/Config.php';
require_once dirname(__FILE__) . '/Db.php';
require_once dirname(__FILE__) . '/Rpcfw.php';
require_once dirname(__FILE__) . '/Catalog.php';
require_once dirname(__FILE__) . '/Readers.php';

class Players
{
    // t_user.dtime của người chơi chưa bị xoá (User.def.php: DTIME_NOT_DEL)
    const DTIME_NOT_DEL = 1893427200;
    const MAX_PER_PAGE = 100;
    const MAX_ONLINE = 100;
    const MAX_ACCOUNT_MATCH = 1000;

    private static $sortMap = array(
        'uid' => 'u.uid',
        'uname' => 'u.uname',
        'level' => 'h.level',
        'vip' => 'u.vip',
        'belly_num' => 'u.belly_num',
        'gold_num' => 'u.gold_num',
        'last_login_time' => 'u.last_login_time',
    );

    private static function sortExpr($sort)
    {
        $dir = 'ASC';
        $sort = (string)$sort;
        if (substr($sort, 0, 1) === '-') {
            $dir = 'DESC';
            $sort = substr($sort, 1);
        }
        $col = isset(self::$sortMap[$sort]) ? self::$sortMap[$sort] : self::$sortMap['uid'];
        $order = $col . ' ' . $dir;
        if ($col !== 'u.uid') {
            $order .= ', u.uid ASC';
        }
        return $order;
    }

    private static function escapeLike($s)
    {
        return str_replace(array('\\', '%', '_'), array('\\\\', '\\%', '\\_'), $s);
    }

    public static function search($q, $page, $perPage, $sort)
    {
        $page = max(1, (int)$page);
        $perPage = (int)$perPage;
        if ($perPage < 1) {
            $perPage = 20;
        }
        $perPage = min(self::MAX_PER_PAGE, $perPage);
        $q = trim((string)$q);

        $where = 'u.dtime = ?';
        $params = array(self::DTIME_NOT_DEL);
        if ($q !== '') {
            $like = '%' . self::escapeLike($q) . '%';
            $conds = array("u.uname LIKE ? ESCAPE '\\\\'");
            $cparams = array($like);
            if (ctype_digit($q) && strlen($q) <= 18) {
                $conds[] = 'u.uid = ?';
                $cparams[] = (int)$q;
            }
            $st = Db::t9()->prepare("SELECT id FROM account WHERE name LIKE ? ESCAPE '\\\\' LIMIT " . self::MAX_ACCOUNT_MATCH);
            $st->execute(array($like));
            $pids = array();
            foreach ($st->fetchAll() as $r) {
                $pids[] = (int)$r['id'];
            }
            if ($pids) {
                $conds[] = 'u.pid IN (' . implode(',', array_fill(0, count($pids), '?')) . ')';
                $cparams = array_merge($cparams, $pids);
            }
            $where .= ' AND (' . implode(' OR ', $conds) . ')';
            $params = array_merge($params, $cparams);
        }

        $db = Db::game();
        $st = $db->prepare('SELECT COUNT(*) AS c FROM t_user u WHERE ' . $where);
        $st->execute($params);
        $row = $st->fetch();
        $total = (int)$row['c'];

        $sql = 'SELECT u.uid, u.uname, u.pid, h.level, u.vip, u.belly_num, u.gold_num, u.last_login_time'
            . ' FROM t_user u LEFT JOIN t_hero h ON h.hid = u.master_hid WHERE ' . $where
            . ' ORDER BY ' . self::sortExpr($sort)
            . ' LIMIT ' . (int)$perPage . ' OFFSET ' . (int)(($page - 1) * $perPage);
        $st = $db->prepare($sql);
        $st->execute($params);
        $rows = self::attachAccounts($st->fetchAll());
        return array('rows' => $rows, 'total' => $total);
    }

    private static function attachAccounts(array $users)
    {
        $pids = array();
        foreach ($users as $u) {
            $pids[(int)$u['pid']] = true;
        }
        $names = array();
        if ($pids) {
            $ids = array_keys($pids);
            $st = Db::t9()->prepare('SELECT id, name FROM account WHERE id IN ('
                . implode(',', array_fill(0, count($ids), '?')) . ')');
            $st->execute($ids);
            foreach ($st->fetchAll() as $r) {
                $names[(int)$r['id']] = $r['name'];
            }
        }
        $out = array();
        foreach ($users as $u) {
            $pid = (int)$u['pid'];
            $out[] = array(
                'uid' => (int)$u['uid'],
                'uname' => $u['uname'],
                'account' => isset($names[$pid]) ? $names[$pid] : null,
                'level' => $u['level'] === null ? null : (int)$u['level'],
                'vip' => (int)$u['vip'],
                'belly_num' => (int)$u['belly_num'],
                'gold_num' => (int)$u['gold_num'],
                'last_login_time' => (int)$u['last_login_time'],
            );
        }
        return $out;
    }

    public static function online(array $uids)
    {
        Rpcfw::boot();
        $proxy = new ServerProxy();
        $res = array();
        $n = 0;
        foreach ($uids as $uid) {
            if ($n >= self::MAX_ONLINE) {
                break;
            }
            $n++;
            $uid = (int)$uid;
            $res[$uid] = (bool)$proxy->checkUser($uid, false);
        }
        return $res;
    }

    public static function detail($uid)
    {
        $uid = (int)$uid;
        $st = Db::game()->prepare('SELECT u.uid, u.uname, u.pid, h.level, u.vip, u.belly_num, u.gold_num, u.last_login_time'
            . ' FROM t_user u LEFT JOIN t_hero h ON h.hid = u.master_hid WHERE u.uid = ? AND u.dtime = ?');
        $st->execute(array($uid, self::DTIME_NOT_DEL));
        $u = $st->fetch();
        if (!$u) {
            return null;
        }
        $list = self::attachAccounts(array($u));
        $d = $list[0];
        $o = self::online(array($uid));
        $d['online'] = $o[$uid];
        $st = Db::game()->prepare('SELECT hid, htid, level FROM t_hero WHERE uid = ? ORDER BY hid');
        $st->execute(array($uid));
        $heroes = array();
        foreach ($st->fetchAll() as $h) {
            $heroes[] = array('hid' => (int)$h['hid'], 'htid' => (int)$h['htid'],
                'name' => Catalog::heroName((int)$h['htid']), 'level' => (int)$h['level']);
        }
        $d['heroes'] = $heroes;
        $d['secondary'] = Readers::secondary($uid);
        return $d;
    }
}
