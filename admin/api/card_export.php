<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Cards.php';
Api::boot();
Api::method('GET');
$u = Auth::requireUser();
$ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
$batch = isset($_GET['batch']) && is_string($_GET['batch']) ? trim($_GET['batch']) : '';
if ($batch === '' || mb_strlen($batch, 'UTF-8') > Cards::MAX_BATCH) {
    Api::error('unprocessable', 'Chưa chọn lô thẻ (tối đa ' . Cards::MAX_BATCH . ' ký tự)', 422);
}
$x = Cards::exportCsv($batch);
if ($x['count'] === 0) {
    Api::error('not_found', 'Không tìm thấy lô thẻ', 404);
}
// Nhật ký: lô và số thẻ, không có mã.
Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'card_export',
    'params' => array('batch' => $batch, 'count' => $x['count']), 'result' => 'ok',
    'message' => 'Xuất CSV ' . $x['count'] . ' thẻ (lô ' . $batch . ')'));
$file = 'the-nap-' . preg_replace('/[^A-Za-z0-9_-]/', '_', $batch) . '.csv';
header('Content-Type: text/csv; charset=utf-8');
header('Content-Disposition: attachment; filename="' . $file . '"');
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');
echo $x['csv'];
exit;
