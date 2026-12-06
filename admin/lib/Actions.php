<?php
require_once dirname(__FILE__) . '/Audit.php';
require_once dirname(__FILE__) . '/Players.php';
require_once dirname(__FILE__) . '/GameWrite.php';
require_once dirname(__FILE__) . '/Readers.php';
require_once dirname(__FILE__) . '/Db.php';
require_once dirname(__FILE__) . '/MailSender.php';

class Actions
{
    const MAX_ABS = 100000000000;
    const MAX_SECONDARY = 2000000000;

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
            array('key' => 'send_items', 'group' => 'mail', 'label' => 'Gửi thư kèm vật phẩm', 'route' => 2, 'kind' => 'mail',
                'min' => 1, 'max' => 50, 'note' => 'Tối đa 50 vật phẩm mỗi lần gửi (5 vật phẩm mỗi thư)'),
        );
        foreach (self::secondaries() as $key => $label) {
            $res[] = array('key' => 'secondary_' . $key, 'group' => 'secondary', 'label' => $label, 'route' => 3,
                'kind' => 'delta', 'secondary' => $key, 'min' => 0, 'max' => self::MAX_SECONDARY,
                'note' => 'Nếu người chơi đang mở màn hình này trong game, giá trị mới hiện ra khi mở lại màn hình.');
        }
        foreach (self::packs() as $key => $p) {
            $res[] = array('key' => $key, 'group' => 'mail', 'label' => $p['label'], 'route' => 2, 'kind' => 'pack',
                'min' => 1, 'max' => 10, 'default' => $p['stacks'], 'note' => $p['note']);
        }
        return $res;
    }

    // Chỉ số phụ (đường 3, VhtAdmin::addSecondary): khoá => nhãn. Khoá trùng với Readers::secondary.
    public static function secondaries()
    {
        return array(
            'soul_blue' => 'Linh hồn xanh',
            'soul_purple' => 'Linh hồn tím',
            'soul_green' => 'Linh hồn lục',
            'honour_point' => 'Điểm vinh dự',
            'element_score' => 'Điểm nguyên tố',
            'carved_stone' => 'Đá khắc',
            'seasoul_num' => 'Hải hồn',
            'jewelry_element' => 'Nguyên tố trang sức',
            'jewelry_energy' => 'Năng lượng trang sức',
            'demon_kernel' => 'Hạt quỷ',
            'apple_experience' => 'Kinh nghiệm táo',
            'haki' => 'Haki',
            'astrolabe_stone' => 'Đá chiêm tinh',
            'gem_exp' => 'Kinh nghiệm đá quý',
        );
    }

    // Ba gói của trang quản trị cũ (DatabaseManager.php): mỗi nhóm là một lần gửi; qty = stackable x stacks.
    public static function packs()
    {
        return array(
            'pack_ancient_crystal' => array('label' => 'Gói Kim cương cổ đại', 'stacks' => 5,
                'note' => 'Kim cương cổ đại (120015), số chồng mặc định 5, tối đa 10',
                'groups' => array(array(120015))),
            'pack_all_blue' => array('label' => 'Gói tất cả đồ xanh', 'stacks' => 1,
                'note' => '10 nhóm vật phẩm xanh, mỗi vật phẩm một chồng đầy (tối đa 10 chồng)',
                'groups' => array(
                    array(120101, 120102, 120103, 120104, 120105),
                    array(120201, 120202, 120203, 120204, 120205),
                    array(120301, 120302, 120303, 120304, 120305),
                    array(120401, 120402, 120403, 120404, 120405),
                    array(120501, 120502, 120503, 120504, 120505),
                    array(121101, 121102, 121103, 121104, 121105),
                    array(121201, 121202, 121203, 121204, 121205),
                    array(121301, 121302, 121303, 121304, 121305),
                    array(121401, 121402, 121403, 121404, 121405),
                    array(121451, 121452))),
            'pack_gem_lv8' => array('label' => 'Gói đá quý cấp 8', 'stacks' => 1,
                'note' => 'Đá quý 40071 đến 40077, mỗi loại một chồng đầy (tối đa 10 chồng)',
                'groups' => array(array(40071, 40072, 40073, 40074, 40075), array(40076, 40077))),
        );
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
        if ($def['route'] === 2) {
            return self::execMail($def, $uid, $params);
        }
        if ($def['route'] === 3 && $def['kind'] === 'delta') {
            return self::execSecondary($def, $uid, $params);
        }
        return self::fail(null, 'Thao tác chưa được hỗ trợ');
    }

    private static function unreadMails($uid)
    {
        // t_mail bị chia thành t_mail_0..t_mail_9; thư của một người có thể nằm ở shard bất kỳ.
        $n = 0;
        for ($i = 0; $i < 10; $i++) {
            $st = Db::game()->prepare('SELECT COUNT(*) FROM t_mail_' . $i . ' WHERE reciever_uid = ? AND read_time = 0 AND deleted = 0');
            $st->execute(array((int)$uid));
            $n += (int)$st->fetchColumn();
        }
        return $n;
    }

    private static function execMail(array $def, $uid, array $params)
    {
        $subject = isset($params['subject']) && is_string($params['subject']) ? $params['subject'] : '';
        $content = isset($params['content']) && is_string($params['content']) ? $params['content'] : '';
        $sends = array(); // mỗi phần tử là một mảng tpl => qty gửi bằng một lần send()
        if ($def['kind'] === 'mail') {
            $items = array();
            $list = isset($params['items']) && is_array($params['items']) ? $params['items'] : array();
            foreach ($list as $it) {
                $id = is_array($it) && isset($it['id']) ? self::parseInt($it['id']) : null;
                $qty = is_array($it) && isset($it['qty']) ? self::parseInt($it['qty']) : null;
                if ($id === null || $qty === null || $qty < 1) {
                    return self::fail(null, 'Danh sách vật phẩm không hợp lệ');
                }
                $items[$id] = (isset($items[$id]) ? $items[$id] : 0) + $qty;
            }
            $sends[] = $items;
        } else {
            $packs = self::packs();
            $pack = $packs[$def['key']];
            $stacks = array_key_exists('stacks', $params) ? self::parseInt($params['stacks']) : $pack['stacks'];
            if ($stacks === null || $stacks < 1 || $stacks > 10) {
                return self::fail(null, 'Số chồng phải từ 1 đến 10');
            }
            foreach ($pack['groups'] as $g) {
                $items = array();
                foreach ($g as $tpl) {
                    $items[$tpl] = MailSender::stackable($tpl) * $stacks;
                }
                $sends[] = $items;
            }
        }
        $before = self::unreadMails($uid);
        $mails = 0;
        try {
            // Kiểm tra toàn bộ trước khi tạo bất kỳ vật phẩm nào.
            foreach ($sends as $s) {
                MailSender::validate($subject === '' ? MailSender::DEFAULT_SUBJECT : trim($subject), $content, $s);
            }
            foreach ($sends as $s) {
                $r = MailSender::send($uid, $subject, $content, $s);
                $mails += $r['mails'];
            }
        } catch (MailSendException $e) {
            $mails += $e->mails;
            return array('ok' => false, 'before' => $before, 'after' => self::unreadMails($uid),
                'message' => $e->getMessage() . '; đã gửi thành công ' . $mails . ' thư', 'clamped' => false);
        } catch (Exception $e) {
            return array('ok' => false, 'before' => $before, 'after' => self::unreadMails($uid),
                'message' => $e->getMessage() . ($mails > 0 ? '; đã gửi thành công ' . $mails . ' thư' : ''), 'clamped' => false);
        }
        return array('ok' => true, 'before' => $before, 'after' => self::unreadMails($uid),
            'message' => 'Đã gửi ' . $mails . ' thư', 'clamped' => false);
    }

    private static function readSecondary($uid, $key)
    {
        $s = Readers::secondary($uid);
        return $s[$key];
    }

    // Đường 3: VhtAdmin::addSecondary chạy trong luồng của người chơi; đọc lại để xác nhận.
    private static function execSecondary(array $def, $uid, array $params)
    {
        $key = $def['secondary'];
        $value = self::parseInt(isset($params['value']) ? $params['value'] : null);
        if ($value === null) {
            return self::fail(null, 'Số lượng phải là số nguyên');
        }
        $before = self::readSecondary($uid, $key);
        if ($before === null) {
            return self::fail(null, 'Người chơi chưa mở tính năng này');
        }
        $want = $before + $value;
        $target = self::clampDelta($before, $value, $def['max']);
        $delta = $target - $before;
        $clamped = ($target !== $want);
        $msg = $clamped ? 'Đã cắt về giới hạn ' . $target . '. ' : '';
        if ($delta === 0) {
            return array('ok' => true, 'before' => $before, 'after' => $before,
                'message' => $msg . 'Không có gì thay đổi', 'clamped' => $clamped);
        }
        GameWrite::callAdmin($uid, 'addSecondary', array($key, $delta));
        $ok = GameWrite::waitFor(function () use ($uid, $key, $target) {
            return Actions::readSecondary($uid, $key) === $target;
        });
        if (!$ok) {
            return array('ok' => false, 'before' => $before, 'after' => self::readSecondary($uid, $key),
                'message' => 'Máy chủ game không phản hồi, chưa xác nhận được thay đổi', 'clamped' => $clamped);
        }
        return array('ok' => true, 'before' => $before, 'after' => $target,
            'message' => $msg . $def['label'] . ': ' . $before . ' → ' . $target, 'clamped' => $clamped);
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
