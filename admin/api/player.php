<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Players.php';
Api::boot();
Api::method('GET');
Auth::requireUser();
$uid = isset($_GET['uid']) ? (int)$_GET['uid'] : 0;
$d = $uid > 0 ? Players::detail($uid) : null;
if ($d === null) {
    Api::error('not_found', 'Không tìm thấy người chơi', 404);
}
Api::json(array('player' => $d));
