<?php
require_once dirname(__FILE__) . '/Audit.php';
require_once dirname(__FILE__) . '/Players.php';
require_once dirname(__FILE__) . '/GameWrite.php';
require_once dirname(__FILE__) . '/Readers.php';

class Actions
{
    const MAX_ABS = 100000000000;

    // Bảng định nghĩa duy nhất của mọi thao tác (giao diện lấy về để vẽ form).
    public static function all()
    {
        $res = array(
            array('key' => 'belly', 'group' => 'resource', 'label' => 'Bạc', 'route' => 1, 'kind' => 'delta',
                'field' => 'belly_num', 'min' => 0, 'max' => 2000000000, 'note' => 'Cộng/trừ; tổng tối đa 2.000.000.000'),
            array('key' => 'gold', 'group' => 'resource', 'label' => 'Vàng', 'route' => 1, 'kind' => 'delta',
                'field' => 'gold_num', 'min' => 0, 'max' => 214748364, 'note' => 'Cộng/trừ; tổng tối đa 214.748.364'),
            array('key' => 'experience', 'group' => 'resource', 'label' => 'Kinh nghiệm', 'route' => 1, 'kind' => 'delta',
                'field' => 'experience_num', 'min' => 0, 'max' => 2000000000, 'note' => 'Cộng/trừ; tổng tối đa 2.000.000.000'),
            array('key' => 'prestige', 'group' => 'resource', 'label' => 'Danh vọng', 'route' => 1, 'kind' => 'delta',
                'field' => 'prestige_num', 'min' => 0, 'max' => 2000000000, 'note' => 'Cộng/trừ; tổng tối đa 2.000.000.000'),
            array('key' => 'vip', 'group' => 'resource', 'label' => 'VIP', 'route' => 1, 'kind' => 'set',
                'field' => 'vip', 'min' => 0, 'max' => 12, 'note' => 'Đặt cấp VIP (0 đến 12)'),
        );
        return $res;
    }

    public static function find($key)
    {
        foreach (self::all() as $a) {
            if ($a['key'] === $key) {
                return $a;
            }
        }
        return null;
    }

    // Trả số nguyên hoặc null nếu không phải số nguyên hợp lệ.
    public static function parseInt($v)
    {
        if (is_int($v)) {
            return abs($v) <= self::MAX_ABS ? $v : null;
        }
        if (is_string($v) && preg_match('/^-?[0-9]{1,12}$/', trim($v))) {
            return (int)trim($v);
        }
        return null;
    }

    public static function run($uid, $key, array $params, $admin, $ip)
    {
        $uid = (int)$uid;
        $name = null;
        $res = array('ok' => false, 'before' => null, 'after' => null, 'message' => '', 'clamped' => false);
        try {
            $res = self::exec($uid, $key, $params, $name);
        } catch (Exception $e) {
            error_log('admin: Actions::run ' . $key . ': ' . $e->getMessage());
            $res['ok'] = false;
            $res['message'] = 'Lỗi khi thực hiện thao tác';
        }
        Audit::log(array(
            'admin' => $admin, 'ip' => $ip, 'uid' => $uid, 'name' => $name, 'action' => $key,
            'params' => $params, 'before' => $res['before'], 'after' => $res['after'],
            'result' => $res['ok'] ? 'ok' : 'error', 'message' => $res['message'],
        ));
        return $res;
    }

    // Giá trị đích khi cộng/trừ: cộng không bao giờ làm giảm (giá trị đã vượt $max thì giữ nguyên),
    // trừ không bao giờ làm tăng và không xuống dưới 0.
    public static function clampDelta($before, $delta, $max)
    {
        if ($delta > 0) {
            return min($before + $delta, max($before, $max));
        }
        if ($delta < 0) {
            return max($before + $delta, 0);
        }
        return $before;
    }

    private static function fail($before, $msg)
    {
        return array('ok' => false, 'before' => $before, 'after' => null, 'message' => $msg, 'clamped' => false);
    }

    private static function exec($uid, $key, array $params, &$name)
    {
        $def = self::find((string)$key);
        if ($def === null) {
            return self::fail(null, 'Thao tác không tồn tại');
        }
        $p = Players::detail($uid);
        if ($p === null) {
            return self::fail(null, 'Không tìm thấy người chơi');
        }
        $name = $p['uname'];
        if ($def['route'] === 1) {
            return self::execResource($def, $uid, $params);
        }
        return self::fail(null, 'Thao tác chưa được hỗ trợ');
    }

    private static function execResource(array $def, $uid, array $params)
    {
        $field = $def['field'];
        $value = self::parseInt(isset($params['value']) ? $params['value'] : null);
        if ($value === null) {
            return self::fail(null, 'Số lượng phải là số nguyên');
        }
        $before = Readers::user($uid, $field);
        if ($def['kind'] === 'set') {
            $want = $value;
            $target = min(max($want, $def['min']), $def['max']);
        } else {
            $want = $before + $value;
            $target = self::clampDelta($before, $value, $def['max']);
        }
        $delta = $target - $before;
        $clamped = ($target !== $want);
        $msg = '';
        if ($clamped) {
            $msg = 'Đã cắt về giới hạn ' . $target . '. ';
        }
        if ($delta === 0) {
            return array('ok' => true, 'before' => $before, 'after' => $before,
                'message' => $msg . 'Không có gì thay đổi', 'clamped' => $clamped);
        }
        GameWrite::modifyUser($uid, $field, $delta);
        $ok = GameWrite::waitFor(function () use ($uid, $field, $target) {
            return Readers::user($uid, $field) === $target;
        });
        if (!$ok) {
            return array('ok' => false, 'before' => $before, 'after' => Readers::user($uid, $field),
                'message' => 'Máy chủ game không phản hồi, chưa xác nhận được thay đổi', 'clamped' => $clamped);
        }
        return array('ok' => true, 'before' => $before, 'after' => $target,
            'message' => $msg . $def['label'] . ': ' . $before . ' → ' . $target, 'clamped' => $clamped);
    }
}
