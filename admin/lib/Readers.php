<?php
require_once dirname(__FILE__) . '/Rpcfw.php';

// Đọc dữ liệu game qua dataproxy (cùng đường với game), dùng để xác nhận sau khi ghi.
class Readers
{
    public static function user($uid, $field)
    {
        if (!preg_match('/^[a-z_]+$/', $field)) {
            throw new InvalidArgumentException('Tên trường không hợp lệ');
        }
        Rpcfw::boot();
        // Cùng truy vấn với UserDao::getUserFieldsByUid nhưng thêm noCache(): cờ này bảo dataproxy
        // bỏ qua cache của nó (LocalQueryCache của game bỏ qua cờ, nhưng chỉ cache dòng có cột uid).
        // Điều kiện bắt buộc: KHÔNG select cột uid ở đây, nếu không LocalQueryCache sẽ trả dòng cũ.
        $data = new CData();
        $rows = $data->select(array($field))->from('t_user')
            ->where(array('uid', '=', (int)$uid))
            ->where(array('status', '!=', UserDef::STATUS_DELETED))
            ->where(array('dtime', '>', Util::getTime()))
            ->noCache()->query();
        $row = empty($rows) ? null : $rows[0];
        if (!is_array($row) || !array_key_exists($field, $row)) {
            throw new Exception('Không đọc được ' . $field . ' của uid ' . (int)$uid);
        }
        return (int)$row[$field];
    }
}
