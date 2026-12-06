<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Players.php';
Api::boot();
Api::method('GET');
Auth::requireUser();
$q = isset($_GET['q']) ? (string)$_GET['q'] : '';
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$perPage = isset($_GET['per_page']) ? (int)$_GET['per_page'] : 20;
$sort = isset($_GET['sort']) ? (string)$_GET['sort'] : 'uid';
$r = Players::search($q, $page, $perPage, $sort);
$uids = array();
foreach ($r['rows'] as $row) {
    $uids[] = $row['uid'];
}
$online = Players::online($uids);
foreach ($r['rows'] as $i => $row) {
    $r['rows'][$i]['online'] = isset($online[$row['uid']]) ? $online[$row['uid']] : false;
}
Api::json(array('rows' => $r['rows'], 'total' => $r['total'],
    'page' => max(1, $page), 'per_page' => max(1, min(100, $perPage))));
