<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Actions.php';
Api::boot();
Api::method('POST');
$u = Auth::requireUser();
Csrf::requireToken();
$in = Api::input();
$ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
$uid = isset($in['uid']) ? Actions::parseInt($in['uid']) : null;
$key = isset($in['action']) && is_string($in['action']) ? $in['action'] : '';
$def = Actions::find($key);
if ($def === null) {
    Api::error('bad_request', 'Thao tác không tồn tại', 400);
}
if ($uid === null || $uid <= 0 || Players::detail($uid) === null) {
    Api::error('not_found', 'Không tìm thấy người chơi', 404);
}
if (($def['kind'] === 'delta' || $def['kind'] === 'set')
    && Actions::parseInt(isset($in['value']) ? $in['value'] : null) === null) {
    Api::error('unprocessable', 'Số lượng phải là số nguyên', 422);
}
if ($key === 'xu' && isset($in['note']) && !is_string($in['note'])) {
    Api::error('unprocessable', 'Ghi chú phải là chuỗi', 422);
}
if ($def['kind'] === 'level') {
    if (Actions::parseInt(isset($in['level']) ? $in['level'] : null) === null) {
        Api::error('unprocessable', 'Cấp phải là số nguyên', 422);
    }
    if (isset($in['rebirth']) && $in['rebirth'] !== '' && Actions::parseInt($in['rebirth']) === null) {
        Api::error('unprocessable', 'Số lần chuyển sinh phải là số nguyên', 422);
    }
}
if ($def['kind'] === 'hero' && Actions::parseInt(isset($in['htid']) ? $in['htid'] : null) === null) {
    Api::error('unprocessable', 'Mã tướng phải là số nguyên', 422);
}
if ($def['kind'] === 'mail') {
    if (!isset($in['items']) || !is_array($in['items']) || count($in['items']) === 0) {
        Api::error('unprocessable', 'Chưa chọn vật phẩm nào', 422);
    }
    foreach ($in['items'] as $it) {
        if (!is_array($it) || Actions::parseInt(isset($it['id']) ? $it['id'] : null) === null
            || Actions::parseInt(isset($it['qty']) ? $it['qty'] : null) === null || Actions::parseInt($it['qty']) < 1) {
            Api::error('unprocessable', 'Danh sách vật phẩm không hợp lệ', 422);
        }
    }
    foreach (array('subject', 'content') as $f) {
        if (isset($in[$f]) && !is_string($in[$f])) {
            Api::error('unprocessable', 'Tiêu đề và nội dung phải là chuỗi', 422);
        }
    }
    if (mb_strlen(isset($in['subject']) ? $in['subject'] : '', 'UTF-8') > MailSender::MAX_SUBJECT) {
        Api::error('unprocessable', 'Tiêu đề tối đa ' . MailSender::MAX_SUBJECT . ' ký tự', 422);
    }
    if (mb_strlen(isset($in['content']) ? $in['content'] : '', 'UTF-8') > MailSender::MAX_CONTENT) {
        Api::error('unprocessable', 'Nội dung tối đa ' . MailSender::MAX_CONTENT . ' ký tự', 422);
    }
}
if ($def['kind'] === 'pack' && isset($in['stacks'])) {
    $st = Actions::parseInt($in['stacks']);
    if ($st === null || $st < 1 || $st > 10) {
        Api::error('unprocessable', 'Số chồng phải từ 1 đến 10', 422);
    }
}
$params = $in;
unset($params['uid'], $params['action']);
Api::json(Actions::run($uid, $key, $params, $u, $ip));
