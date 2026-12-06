<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Audit.php';
require_once dirname(__FILE__) . '/../lib/Db.php';
require_once dirname(__FILE__) . '/../lib/Rpcfw.php';
require_once dirname(__FILE__) . '/../lib/Players.php';
Api::boot();
Api::method('GET');
Auth::requireUser();

$res = array('online' => null);
try {
    Rpcfw::boot();
    $proxy = new ServerProxy();
    $res['online'] = intval($proxy->getTotalCount());
} catch (Exception $e) {
    error_log('admin: overview getTotalCount: ' . $e->getMessage());
    $res['online'] = null;
    $res['online_error'] = 'Không lấy được số người online';
}

$st = Db::game()->prepare('SELECT COUNT(*) FROM t_user WHERE dtime = ?');
$st->execute(array(Players::DTIME_NOT_DEL));
$res['characters'] = intval($st->fetchColumn());

$r = Audit::query(array(), 1, 10);
$res['recent'] = $r['rows'];
Api::json($res);
