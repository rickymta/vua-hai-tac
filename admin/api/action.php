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
$params = $in;
unset($params['uid'], $params['action']);
Api::json(Actions::run($uid, $key, $params, $u, $ip));
