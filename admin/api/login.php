<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
Api::boot();
Api::method('POST');
$in = Api::input();
$username = isset($in['username']) && is_string($in['username']) ? $in['username'] : '';
$password = isset($in['password']) && is_string($in['password']) ? $in['password'] : '';
$ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
$r = Auth::login($username, $password, $ip);
if ($r['ok']) {
    Api::json(array('user' => Auth::user(), 'csrf' => Csrf::token()));
}
if ($r['code'] === 'locked') {
    http_response_code(423);
    Api::json(array('error' => array('code' => 'locked',
        'message' => 'Tài khoản bị khoá do nhập sai nhiều lần, thử lại sau ' . max(1, (int)ceil(($r['until'] - time()) / 60)) . ' phút',
        'until' => $r['until'])), 423);
}
Api::error('bad_credentials', 'Sai tên đăng nhập hoặc mật khẩu', 401);
