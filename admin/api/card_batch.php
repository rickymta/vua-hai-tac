<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Cards.php';
Api::boot();
Api::method('POST');
$u = Auth::requireUser();
Csrf::requireToken();
$in = Api::input();
$ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
$value = Cards::intOrNull(isset($in['value']) ? $in['value'] : null);
$qty = Cards::intOrNull(isset($in['qty']) ? $in['qty'] : null);
$note = isset($in['note']) ? $in['note'] : '';
if ($note !== null && !is_string($note)) {
    Api::error('unprocessable', 'Ghi chú phải là chuỗi', 422);
}
$note = trim((string)$note);
// Nhật ký: chỉ mệnh giá, số lượng, ghi chú, lô — không bao giờ có mã thẻ.
$params = array('value' => $value, 'qty' => $qty, 'note' => $note);
try {
    $r = Cards::createBatch($value, $qty, $note, $u);
} catch (CardsInvalid $e) {
    Api::error('unprocessable', $e->getMessage(), 422);
} catch (Exception $e) {
    // Thông báo của createBatch không chứa mã thẻ (chỉ mã lỗi CSDL).
    error_log('admin: card_create: ' . $e->getMessage());
    Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'card_create', 'params' => $params,
        'result' => 'error', 'message' => 'Lỗi khi tạo thẻ'));
    Api::error('server_error', 'Không tạo được thẻ, hãy thử lại', 500);
}
$params['batch'] = $r['batch'];
$count = count($r['codes']);
Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'card_create', 'params' => $params,
    'after' => array('batch' => $r['batch'], 'count' => $count), 'result' => 'ok',
    'message' => 'Tạo ' . $count . ' thẻ × ' . number_format($value, 0, ',', '.') . ' xu (lô ' . $r['batch'] . ')'));
Api::json(array('batch' => $r['batch'], 'count' => $count, 'codes' => $r['codes']));
