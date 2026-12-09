<?php
/**
 * GET  : danh mục hoạt động kèm lịch / trạng thái.
 * POST : {action: save|reset|settle, key, cfg?} — mỗi thao tác ghi một dòng admin_log.
 */
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Activities.php';
Api::boot();
$method = isset($_SERVER['REQUEST_METHOD']) ? strtoupper($_SERVER['REQUEST_METHOD']) : '';
if ($method === 'GET') {
    Auth::requireUser();
    Api::json(Activities::all());
}
Api::method('POST');
$u = Auth::requireUser();
Csrf::requireToken();
$in = Api::input();
$ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
$action = isset($in['action']) ? (string)$in['action'] : '';
$key = isset($in['key']) ? (string)$in['key'] : '';
if (!preg_match('/^[a-z0-9_]{1,32}$/', $key)) {
    Api::error('unprocessable', 'Mã hoạt động không hợp lệ', 422);
}
if (!in_array($action, array('save', 'reset', 'settle'), true)) {
    Api::error('unprocessable', 'Thao tác phải là save, reset hoặc settle', 422);
}
$before = Activities::one($key);
if ($before === null) {
    Api::error('not_found', 'Không có hoạt động ' . $key, 404);
}
$name = $before['name'];
$log = array('admin' => $u, 'ip' => $ip, 'action' => 'activity_' . $action, 'name' => $name,
    'before' => isset($before['cfg']) ? $before['cfg'] : null);
try {
    if ($action === 'save') {
        $cfg = Activities::save($key, isset($in['cfg']) && is_array($in['cfg']) ? $in['cfg'] : array(), $u);
        $log['params'] = array('key' => $key);
        $log['after'] = $cfg;
        $msg = 'Đã lưu lịch ' . $name;
        if ($key === 'boss') {
            $arm = Activities::rearmBoss();
            $log['params']['boss_timer'] = $arm;
            $parts = array();
            foreach ($arm as $id => $r) {
                $parts[] = 'boss ' . $id . ': ' . (is_int($r) ? 'trận tới ' . date('d/m/Y H:i', $r)
                    : ($r === 'alive' ? 'hẹn giờ đang chạy' : ($r === 'over' ? 'không còn trận trong lịch' : 'đã khởi tạo')));
            }
            $msg .= ' (' . implode('; ', $parts) . ')';
        }

    } elseif ($action === 'reset') {
        Activities::reset($key, $u);
        $log['params'] = array('key' => $key);
        $msg = 'Đã khôi phục mặc định ' . $name;
    } else {
        $aid = Activities::settle($key);
        $log['params'] = array('key' => $key, 'aid' => $aid);
        $msg = 'Đã chốt kỳ ' . date('d/m/Y H:i', $aid) . ' của ' . $name;
    }
} catch (InvalidArgumentException $e) {
    $log['params'] = array('key' => $key);
    $log['result'] = 'error';
    $log['message'] = $e->getMessage();
    Audit::log($log);
    Api::error('unprocessable', $e->getMessage(), 422);
}
$log['result'] = 'ok';
$log['message'] = $msg;
Audit::log($log);
Api::json(array('ok' => true, 'message' => $msg, 'row' => Activities::one($key)));
