<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Cards.php';
Api::boot();
Api::method('GET');
Auth::requireUser();

function cards_param($k)
{
    return isset($_GET[$k]) && is_string($_GET[$k]) ? trim($_GET[$k]) : '';
}

$batch = cards_param('batch');
if (mb_strlen($batch, 'UTF-8') > Cards::MAX_BATCH) {
    Api::error('unprocessable', 'Tên lô tối đa ' . Cards::MAX_BATCH . ' ký tự', 422);
}
$status = cards_param('status');
if ($status !== '' && !in_array($status, array('unused', 'used', 'disabled'), true)) {
    Api::error('unprocessable', 'Trạng thái phải là unused, used hoặc disabled', 422);
}
$page = 1;
if (isset($_GET['page'])) {
    $p = cards_param('page');
    if (!ctype_digit($p) || strlen($p) > 9 || (int)$p < 1) {
        Api::error('unprocessable', 'Số trang phải là số nguyên từ 1', 422);
    }
    $page = (int)$p;
}
$perPage = isset($_GET['per_page']) ? (int)$_GET['per_page'] : 50;
$perPage = max(1, min(Cards::MAX_QTY, $perPage));

$r = Cards::search(array('batch' => $batch, 'status' => $status), $page, $perPage);
Api::json(array('rows' => $r['rows'], 'total' => $r['total'], 'page' => $page, 'per_page' => $perPage,
    'batches' => Cards::batches()));
