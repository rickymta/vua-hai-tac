<?php
class Api
{
    public static function boot()
    {
        header('Content-Type: application/json; charset=utf-8');
        set_exception_handler(array('Api', 'onException'));
    }

    public static function onException($e)
    {
        error_log('admin: ' . get_class($e) . ': ' . $e->getMessage() . ' @ ' . $e->getFile() . ':' . $e->getLine());
        self::error('server_error', 'Lỗi máy chủ', 500);
    }

    public static function json($data, $status = 200)
    {
        if (!headers_sent()) {
            header('Content-Type: application/json; charset=utf-8');
        }
        http_response_code((int)$status);
        echo json_encode($data);
        exit;
    }

    public static function error($code, $message, $status)
    {
        self::json(array('error' => array('code' => $code, 'message' => $message)), $status);
    }

    public static function input()
    {
        $raw = file_get_contents('php://input');
        $data = json_decode($raw, true);
        return is_array($data) ? $data : array();
    }

    public static function method($m)
    {
        if (!isset($_SERVER['REQUEST_METHOD']) || strtoupper($_SERVER['REQUEST_METHOD']) !== strtoupper($m)) {
            self::error('method_not_allowed', 'Phương thức không được hỗ trợ', 405);
        }
    }
}
