<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Audit.php';
Api::boot();
Api::method('GET');
Auth::requireUser();

date_default_timezone_set('Asia/Shanghai');

// Ngày YYYY-MM-DD hợp lệ -> timestamp 00:00:00 (múi giờ Asia/Shanghai); sai thì null.
function log_parse_day($s)
{
    if (!preg_match('/^(\d{4})-(\d{2})-(\d{2})$/', $s, $m) || !checkdate((int)$m[2], (int)$m[3], (int)$m[1])) {
        return null;
    }
    return mktime(0, 0, 0, (int)$m[2], (int)$m[3], (int)$m[1]);
}

function log_param($k)
{
    return isset($_GET[$k]) && is_string($_GET[$k]) ? trim($_GET[$k]) : '';
}

$f = array();
$uid = log_param('uid');
if ($uid !== '') {
    if (!ctype_digit($uid) || strlen($uid) > 10) {
        Api::error('unprocessable', 'Mã người chơi phải là số nguyên', 422);
    }
    $f['uid'] = $uid;
}
$f['action'] = log_param('action');
$f['admin'] = log_param('admin');
$from = log_param('from');
if ($from !== '') {
    $t = log_parse_day($from);
    if ($t === null) {
        Api::error('unprocessable', 'Ngày bắt đầu phải có dạng YYYY-MM-DD', 422);
    }
    $f['from'] = $t;
}
$to = log_param('to');
if ($to !== '') {
    $t = log_parse_day($to);
    if ($t === null) {
        Api::error('unprocessable', 'Ngày kết thúc phải có dạng YYYY-MM-DD', 422);
    }
    $f['to'] = $t + 86399; // gồm cả ngày kết thúc
}
$page = 1;
if (isset($_GET['page'])) {
    $p = log_param('page');
    if (!ctype_digit($p) || strlen($p) > 9 || (int)$p < 1) {
        Api::error('unprocessable', 'Số trang phải là số nguyên từ 1', 422);
    }
    $page = (int)$p;
}
$perPage = isset($_GET['per_page']) ? (int)$_GET['per_page'] : 50;
$perPage = max(1, min(100, $perPage));

$r = Audit::query($f, $page, $perPage);
Api::json(array('rows' => $r['rows'], 'total' => $r['total'], 'page' => $page, 'per_page' => $perPage));
