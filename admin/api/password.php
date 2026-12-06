<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
Api::boot();
Api::method('POST');
$u = Auth::requireUser();
Csrf::requireToken();
$in = Api::input();
$old = isset($in['old']) && is_string($in['old']) ? $in['old'] : '';
$new = isset($in['new']) && is_string($in['new']) ? $in['new'] : '';
$ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
if (strlen($new) < Auth::MIN_PASSWORD) {
    Api::error('bad_request', 'Mật khẩu mới phải có tối thiểu ' . Auth::MIN_PASSWORD . ' ký tự', 400);
}
if (!Auth::changePassword($u, $old, $new)) {
    Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'password', 'result' => 'error', 'message' => 'Mật khẩu cũ không đúng'));
    Api::error('bad_request', 'Mật khẩu cũ không đúng', 400);
}
Audit::log(array('admin' => $u, 'ip' => $ip, 'action' => 'password', 'result' => 'ok', 'message' => 'Đã đổi mật khẩu'));
Api::json(array('ok' => true));
