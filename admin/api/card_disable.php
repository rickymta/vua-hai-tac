<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Cards.php';
Api::boot();
Api::method('POST');
$u = Auth::requireUser();
Csrf::requireToken();
$in = Api::input();
$ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
$id = Cards::intOrNull(isset($in['id']) ? $in['id'] : null);
if ($id === null || $id < 1) {
    Api::error('unprocessable', 'Mã số thẻ (id) phải là số nguyên dương', 422);
}
$card = Cards::find($id);
// Nhật ký: id, lô, mệnh giá — không có mã thẻ.
$params = $card === null ? array('id' => $id) : array('id' => $id, 'batch' => $card['batch'], 'value' => $card['value']);
if ($card === null) {
    Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'card_disable', 'params' => $params,
        'result' => 'error', 'message' => 'Không tìm thấy thẻ'));
    Api::error('not_found', 'Không tìm thấy thẻ', 404);
}
if (!Cards::disable($id)) {
    Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'card_disable', 'params' => $params,
        'result' => 'error', 'message' => 'Thẻ đã dùng hoặc đã khoá'));
    Api::error('unprocessable', 'Thẻ đã dùng hoặc đã khoá', 422);
}
Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'card_disable', 'params' => $params,
    'result' => 'ok', 'message' => 'Đã khoá thẻ #' . $id));
Api::json(array('ok' => true, 'id' => $id));
