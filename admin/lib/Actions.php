<?php
require_once dirname(__FILE__) . '/Audit.php';
require_once dirname(__FILE__) . '/Players.php';
require_once dirname(__FILE__) . '/GameWrite.php';
require_once dirname(__FILE__) . '/Readers.php';
require_once dirname(__FILE__) . '/Db.php';
require_once dirname(__FILE__) . '/MailSender.php';
require_once dirname(__FILE__) . '/Catalog.php';
require_once dirname(__FILE__) . '/Wallet.php';

class Actions
{
    const MAX_RESOURCE = 9007199254740991;
    const MAX_ABS = 9007199254740991;
    const MAX_SECONDARY = 2000000000;
    const LEVEL_DISABLED_REASON = 'Tạm khoá: chưa kiểm chứng ghi thật trên tài khoản thử';
    const UNCONFIRMED_MESSAGE = 'Đã gửi lệnh nhưng chưa xác nhận được (người chơi có thể đang dùng tài nguyên này). Đừng bấm lại — hãy tải lại và kiểm tra giá trị.';
    const REOPEN_NOTE = ' Nếu người chơi đang mở màn hình này trong game, giá trị mới hiện ra khi mở lại màn hình.';

    // Thời gian chờ xác nhận sau khi gửi lệnh ghi (giây).
    public static $confirmTimeout = 5.0;
    // CHỈ DÙNG TRONG TEST: hàm gọi ngay sau khi lệnh ghi đã gửi (giả lập lỗi sau khi gửi). Luôn null khi chạy thật.
    public static $onSent = null;

    // Cấp đặt bằng setLevel đã chạy thật trên tài khoản thử hay chưa: ba loại dưới chưa, nên tạm khoá (code giữ nguyên).
    private static $disabledLevels = array('main_hero', 'partner_hero', 'ship_tech');

    // Trạng thái của lần run() đang chạy: lệnh ghi đã gửi tới lcserver chưa, và giá trị trước khi gửi.
    private static $sent = false;
    private static $sentBefore = null;

    // Bảng định nghĩa duy nhất của mọi thao tác (giao diện lấy về để vẽ form).
    public static function all()
    {
        $res = array(
            array('key' => 'belly', 'group' => 'resource', 'label' => 'Bạc', 'route' => 1, 'kind' => 'delta',
                'field' => 'belly_num', 'min' => 0, 'max' => self::MAX_RESOURCE, 'note' => 'Cộng/trừ; tổng tối đa 9.007.199.254.740.991'),
            array('key' => 'gold', 'group' => 'resource', 'label' => 'Vàng', 'route' => 1, 'kind' => 'delta',
                'field' => 'gold_num', 'min' => 0, 'max' => self::MAX_RESOURCE, 'note' => 'Cộng/trừ; tổng tối đa 9.007.199.254.740.991'),
            array('key' => 'experience', 'group' => 'resource', 'label' => 'Kinh nghiệm', 'route' => 1, 'kind' => 'delta',
                'field' => 'experience_num', 'min' => 0, 'max' => self::MAX_RESOURCE, 'note' => 'Cộng/trừ; tổng tối đa 9.007.199.254.740.991'),
            array('key' => 'prestige', 'group' => 'resource', 'label' => 'Danh vọng', 'route' => 1, 'kind' => 'delta',
                'field' => 'prestige_num', 'min' => 0, 'max' => self::MAX_RESOURCE, 'note' => 'Cộng/trừ; tổng tối đa 9.007.199.254.740.991'),
            array('key' => 'execution', 'group' => 'resource', 'label' => 'Lực hoạt động', 'route' => 1, 'kind' => 'delta',
                'field' => 'cur_execution', 'min' => 0, 'max' => self::MAX_RESOURCE, 'note' => 'Cộng/trừ; tổng tối đa 9.007.199.254.740.991'),
            array('key' => 'vip', 'group' => 'resource', 'label' => 'VIP', 'route' => 1, 'kind' => 'set',
                'field' => 'vip', 'min' => 0, 'max' => 12, 'note' => 'Đặt cấp VIP (0 đến 12)'),
            // Xu của tài khoản portal (account.dj, DB web): đồng bộ qua PDO, không gọi lcserver; min/max là lượng mỗi lần.
            array('key' => 'xu', 'group' => 'resource', 'label' => 'Xu (portal)', 'route' => 4, 'kind' => 'delta',
                'min' => -Wallet::MAX_AMOUNT, 'max' => Wallet::MAX_AMOUNT,
                'note' => 'Cộng/trừ xu của tài khoản portal; mỗi lần tối đa 2.000.000.000; trừ quá số dư bị từ chối'),
            array('key' => 'send_items', 'group' => 'mail', 'label' => 'Gửi thư kèm vật phẩm', 'route' => 2, 'kind' => 'mail',
                'min' => 1, 'max' => 50, 'note' => 'Tối đa 50 vật phẩm mỗi lần gửi (5 vật phẩm mỗi thư)'),
        );
        foreach (self::secondaries() as $key => $label) {
            $res[] = array('key' => 'secondary_' . $key, 'group' => 'secondary', 'label' => $label, 'route' => 3,
                'kind' => 'delta', 'secondary' => $key, 'min' => 0, 'max' => self::MAX_SECONDARY,
                'note' => ltrim(self::REOPEN_NOTE));
        }
        foreach (self::packs() as $key => $p) {
            $res[] = array('key' => $key, 'group' => 'mail', 'label' => $p['label'], 'route' => 2, 'kind' => 'pack',
                'min' => 1, 'max' => 10, 'default' => $p['stacks'], 'note' => $p['note']);
        }
        foreach (self::starKinds() as $kind => $label) {
            $res[] = array('key' => 'stars_' . $kind, 'group' => 'secondary', 'label' => $label, 'route' => 3,
                'kind' => 'delta', 'stars' => $kind, 'min' => 0, 'max' => self::MAX_SECONDARY,
                'note' => 'Cộng/trừ cùng một lượng cho sao đỏ và sao tím; mỗi loại tối đa 2.000.000.000.' . self::REOPEN_NOTE);
        }
        $res[] = array('key' => 'hero_add', 'group' => 'hero', 'label' => 'Thêm đồng đội vào tài khoản', 'route' => 3,
            'kind' => 'hero', 'min' => null, 'max' => null, 'note' => 'Tướng vào quán rượu để người chơi tự chiêu mộ. Không gỡ lại được. '
            . 'Nếu người chơi đang online, có thể phải đăng nhập lại mới thấy.');
        foreach (self::resetKinds() as $kind => $r) {
            $res[] = array('key' => 'reset_' . $kind, 'group' => 'reset', 'label' => $r[0], 'route' => 3,
                'kind' => 'reset', 'reset' => $kind, 'min' => null, 'max' => null, 'note' => $r[1] . self::REOPEN_NOTE);
        }
        $lim = self::levelLimits();
        foreach (self::levelKinds() as $kind => $l) {
            $d = array('key' => 'level_' . $kind, 'group' => 'level', 'label' => $l[0], 'route' => 3, 'kind' => 'level',
                'level' => $kind, 'min' => $lim[$kind][0], 'max' => $lim[$kind][1],
                'note' => $l[1] . ' Nếu người chơi đang online, có thể phải đăng nhập lại mới thấy.');
            if ($kind === 'partner_hero') {
                $d['rebirth_min'] = $lim['rebirth'][0];
                $d['rebirth_max'] = $lim['rebirth'][1];
            }
            if (in_array($kind, self::$disabledLevels, true)) {
                $d['disabled'] = true;
                $d['disabled_reason'] = self::LEVEL_DISABLED_REASON;
            }
            $res[] = $d;
        }
        foreach (self::grantTypes() as $type => $label) {
            $res[] = array('key' => 'grant_' . $type, 'group' => 'grant', 'label' => $label, 'route' => 3, 'kind' => 'grant',
                'grant' => $type, 'min' => null, 'max' => null, 'note' => self::GRANT_NOTE);
        }
        return $res;
    }

    const GRANT_NOTE = 'Cấp thẳng vào tài khoản, không thu hồi được.';

    // Cấp thẳng (VhtAdmin::grant): loại => nhãn. Loại trùng với Catalog::grants và Readers::grants.
    public static function grantTypes()
    {
        return array('ride' => 'Thú cưỡi', 'decoration' => 'Trang trí thú cưỡi', 'pet' => 'Pet chính',
            'copet' => 'Pet phụ', 'title' => 'Danh hiệu');
    }

    // Điểm sao (VhtAdmin::addStars): kind => nhãn.
    public static function starKinds()
    {
        return array('treasure' => 'Sao tầm bảo', 'smelting' => 'Sao chế đồ');
    }

    // Đặt lại (VhtAdmin::reset): kind => array(nhãn, ghi chú). Giá trị đặt lại: VhtAdmin::resetValues.
    public static function resetKinds()
    {
        return array(
            'smelting' => array('Đặt lại chế tạo', 'Số lần chế tạo trong ngày về 0.'),
            'treasure' => array('Đặt lại tầm bảo', 'Lượt tầm bảo thành 9.999, lượt làm mới bằng vàng về 0.'),
            'element' => array('Đặt lại xếp nguyên tố', 'Lượt chơi 3, lượt di chuyển 15, lượt làm mới 5.'),
            'haki' => array('Đặt lại lượt haki', 'Lượt luyện haki bằng bạc thành 255, lượt bằng vàng về 0.'),
        );
    }

    // Đặt cấp (VhtAdmin::setLevel): kind => array(nhãn, ghi chú).
    public static function levelKinds()
    {
        return array(
            'main_hero' => array('Cấp tướng chính',
                'Nâng cấp tướng chính; kinh nghiệm dư về 0, tổng kinh nghiệm tính theo bảng của game. '
                . 'Chỉ hạ khi chọn "Cho phép hạ cấp"; hạ cấp tướng chính không hạ cấp đồng đội và phòng thuyền.'),
            'partner_hero' => array('Cấp và chuyển sinh đồng đội',
                'Chỉ nâng, không bao giờ hạ: mọi đồng đội (cả tướng ở quán rượu) có cấp hoặc số lần chuyển sinh thấp hơn '
                . 'thì được nâng lên mức đã chọn; tướng đang cao hơn giữ nguyên. Cấp tối đa bằng cấp tướng chính. '
                . 'Bỏ trống chuyển sinh thì lấy như trang cũ: (cấp − 45) / 5, làm tròn xuống. '
                . 'Nâng chuyển sinh thì mở các ô trái ác quỷ của những mốc đã vượt qua.'),
            'astrolabe' => array('Cấp tinh bàn', 'Nâng cấp tinh bàn chính; tổng kinh nghiệm tính theo bảng của game. '
                . 'Chỉ hạ khi chọn "Cho phép hạ cấp" (hạ cấp không gỡ các thiên phú đã kích hoạt).'),
            'ship_tech' => array('Cấp phòng thuyền và nghiên cứu',
                'Nâng mọi phòng thuyền và mọi nghiên cứu lên cùng một cấp; tối đa bằng cấp tướng chính. '
                . 'Phòng hoặc nghiên cứu nào có cấp tối đa riêng thấp hơn thì dừng ở cấp tối đa riêng đó; '
                . 'mục đang cao hơn giữ nguyên, trừ khi chọn "Cho phép hạ cấp".'),
        );
    }

    private static $limits = null;

    // Giới hạn cấp lấy từ dữ liệu game (btstore, Hero.cfg.php, User.cfg.php): kind => array(min, max).
    // partner_hero và ship_tech còn bị chặn bởi cấp tướng chính của từng người chơi (kiểm lúc chạy).
    public static function levelLimits()
    {
        if (self::$limits === null) {
            Rpcfw::vhtAdmin();
            $main = null;
            foreach (UserConf::$MASTER_HEROES as $htid => $x) {
                $m = VhtAdmin::mainHeroMaxLevel($htid);
                $main = ($main === null) ? $m : min($main, $m);
            }
            self::$limits = array(
                'main_hero' => array(1, $main),
                'partner_hero' => array(1, HeroConf::MAX_LEVEL),
                'astrolabe' => array(0, VhtAdmin::astrolabeMaxLevel()),
                'ship_tech' => array(1, VhtAdmin::shipTechMaxLevel()),
                'rebirth' => array(0, HeroConf::MAX_REBIRTH_NUM),
            );
        }
        return self::$limits;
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
        if (is_string($v) && preg_match('/^-?[0-9]{1,16}$/', trim($v))) {
            $n = (int)trim($v);
            return abs($n) <= self::MAX_ABS ? $n : null;
        }
        return null;
    }

    // Kết quả: ok, unconfirmed (đã gửi lệnh ghi nhưng chưa xác nhận được: KHÔNG phải thất bại, đừng thử lại),
    // before, after, message, clamped. Mỗi lần chạy ghi đúng một dòng nhật ký (result ok / unconfirmed / error).
    public static function run($uid, $key, array $params, $admin, $ip)
    {
        $uid = (int)$uid;
        $name = null;
        self::$sent = false;
        self::$sentBefore = null;
        try {
            $res = self::exec($uid, $key, $params, $name, (string)$admin);
        } catch (Exception $e) {
            error_log('admin: Actions::run ' . $key . ': ' . $e->getMessage());
            if (self::$sent) {
                // Lệnh ghi đã đi: có thể đã được áp dụng. Báo "chưa xác nhận" để không ai bấm lại.
                $res = self::unconfirmed(self::$sentBefore, null, false, ' (lỗi sau khi gửi: ' . $e->getMessage() . ')');
            } else {
                $res = self::fail(null, 'Lỗi khi thực hiện thao tác');
            }
        }
        self::$sent = false;
        $res = array_merge(array('ok' => false, 'unconfirmed' => false, 'before' => null, 'after' => null,
            'message' => '', 'clamped' => false), $res);
        $result = $res['ok'] ? 'ok' : ($res['unconfirmed'] ? 'unconfirmed' : 'error');
        Audit::log(array(
            'admin' => $admin, 'ip' => $ip, 'uid' => $uid, 'name' => $name, 'action' => $key,
            'params' => $params, 'before' => $res['before'], 'after' => $res['after'],
            'result' => $result, 'message' => $res['message'],
        ));
        return $res;
    }

    // Số theo kiểu vi-VN (2.000.000.000) cho thông báo.
    public static function num($n)
    {
        return number_format((float)$n, 0, ',', '.');
    }

    // Gọi ngay TRƯỚC GameWrite: từ đây mọi lỗi là "chưa xác nhận". Kể cả lỗi ném ra từ chính hàm gửi, vì PHPProxy
    // ghi xong lệnh rồi mới đọc trả lời (lỗi lúc đọc trả lời không có nghĩa là lcserver chưa nhận lệnh).
    private static function markSent($before)
    {
        self::$sent = true;
        self::$sentBefore = $before;
    }

    // Gọi ngay SAU GameWrite. Chỉ để test giả lập lỗi sau khi gửi; $onSent luôn null khi chạy thật.
    private static function afterSend()
    {
        if (self::$onSent !== null) {
            call_user_func(self::$onSent);
        }
    }

    private static function unconfirmed($before, $after, $clamped = false, $extra = '')
    {
        return array('ok' => false, 'unconfirmed' => true, 'before' => $before, 'after' => $after,
            'message' => self::UNCONFIRMED_MESSAGE . $extra, 'clamped' => $clamped);
    }

    // $a - $b (số, hoặc mảng cùng khoá); null nếu thiếu giá trị.
    private static function diff($a, $b)
    {
        if (is_array($a)) {
            if (!is_array($b)) {
                return null;
            }
            $r = array();
            foreach ($a as $k => $v) {
                $r[$k] = isset($b[$k]) ? $v - $b[$k] : null;
            }
            return $r;
        }
        return ($a === null || $b === null) ? null : $a - $b;
    }

    /**
     * Lệnh cộng/trừ đã được áp dụng chưa, khi người chơi có thể đổi giá trị cùng lúc. $seen: các giá trị đọc được theo
     * thứ tự, phần tử đầu là giá trị trước khi gửi. Đã áp dụng khi một lần đọc thấy đúng $target, hoặc hai lần đọc liền
     * nhau chênh đúng bằng $delta (lượng đã gửi). Lệnh và thay đổi của người chơi rơi vào cùng một khoảng thì không
     * quyết được: trả false (thành "chưa xác nhận", không bao giờ thành "thất bại").
     */
    public static function deltaApplied(array $seen, $target, $delta)
    {
        $n = count($seen);
        for ($i = 1; $i < $n; $i++) {
            if ($seen[$i] === $target || self::diff($seen[$i], $seen[$i - 1]) === $delta) {
                return true;
            }
        }
        return false;
    }

    // Chờ lệnh cộng/trừ (đã gửi) được áp dụng; $read đọc giá trị hiện tại. $last nhận giá trị đọc cuối cùng.
    private static function waitDelta($read, $before, $target, &$last)
    {
        $seen = array($before);
        $delta = self::diff($target, $before);
        $ok = GameWrite::waitFor(function () use ($read, &$seen, $target, $delta) {
            $seen[] = call_user_func($read);
            return Actions::deltaApplied($seen, $target, $delta);
        }, self::$confirmTimeout);
        $last = $seen[count($seen) - 1];
        return $ok;
    }

    // Kết quả thành công của lệnh cộng/trừ; người chơi đổi giá trị cùng lúc thì after là giá trị đọc được và có ghi chú.
    private static function deltaDone($before, $target, $last, $clamped, $msg)
    {
        if ($last !== $target) {
            $msg .= ' (người chơi cũng đổi giá trị trong lúc chờ; hiện tại: '
                . (is_array($last) ? 'đỏ ' . self::num($last['red']) . ', tím ' . self::num($last['purple']) : self::num($last)) . ')';
        }
        return array('ok' => true, 'before' => $before, 'after' => $last, 'message' => $msg, 'clamped' => $clamped);
    }

    // Chờ một điều kiện tuyệt đối (đặt giá trị, đặt lại, thêm tướng, đặt cấp).
    private static function waitExact($check)
    {
        return GameWrite::waitFor($check, self::$confirmTimeout);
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

    private static function exec($uid, $key, array $params, &$name, $admin)
    {
        $def = self::find((string)$key);
        if ($def === null) {
            return self::fail(null, 'Thao tác không tồn tại');
        }
        if (!empty($def['disabled'])) {
            // Tạm khoá: từ chối trước mọi lời gọi lcserver.
            return self::fail(null, $def['disabled_reason']);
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
        if ($def['route'] === 4) {
            return self::execXu($def, $p, $params, $admin);
        }
        if ($def['route'] === 3 && $def['kind'] === 'delta' && isset($def['stars'])) {
            return self::execStars($def, $uid, $params);
        }
        if ($def['route'] === 3 && $def['kind'] === 'delta') {
            return self::execSecondary($def, $uid, $params);
        }
        if ($def['kind'] === 'hero') {
            return self::execHero($def, $uid, $params);
        }
        if ($def['kind'] === 'reset') {
            return self::execReset($def, $uid);
        }
        if ($def['kind'] === 'level') {
            return self::execLevel($def, $uid, $params);
        }
        if ($def['kind'] === 'grant') {
            return self::execGrant($def, $uid, $params);
        }
        return self::fail(null, 'Thao tác chưa được hỗ trợ');
    }

    // Xu (portal): Wallet::add đồng bộ (một câu UPDATE có điều kiện + sổ), nên chỉ có ok hoặc error.
    private static function execXu(array $def, array $p, array $params, $admin)
    {
        $value = self::parseInt(isset($params['value']) ? $params['value'] : null);
        if ($value === null) {
            return self::fail(null, 'Số lượng phải là số nguyên');
        }
        if (empty($p['portal'])) {
            return self::fail(null, Wallet::NO_ACCOUNT);
        }
        $cur = $p['portal']['xu'];
        if ($value < $def['min'] || $value > $def['max']) {
            return self::fail($cur, 'Mỗi lần cộng/trừ từ ' . self::num($def['min']) . ' đến ' . self::num($def['max']) . ' xu');
        }
        if ($value === 0) {
            return array('ok' => true, 'before' => $cur, 'after' => $cur, 'message' => 'Không có gì thay đổi', 'clamped' => false);
        }
        $note = isset($params['note']) && is_string($params['note']) ? $params['note'] : '';
        try {
            $r = Wallet::add($p['portal']['account_id'], $value, $admin, $note);
        } catch (WalletUnconfirmedException $e) {
            error_log('admin: Actions xu chưa xác nhận: ' . $e->getMessage());
            return self::unconfirmed($cur, null);
        }
        return array('ok' => $r['ok'], 'before' => $r['before'], 'after' => $r['after'],
            'message' => $r['message'], 'clamped' => false);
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
                if (MailSender::hasDress($s)) {
                    // Thời trang: tạo vật phẩm trong luồng người chơi (đường 3), xác nhận bằng đọc lại số thư chưa đọc.
                    $clean = MailSender::validate($subject === '' ? MailSender::DEFAULT_SUBJECT : trim($subject), $content, $s);
                    $expect = MailSender::mailCount($clean);
                    $base = self::unreadMails($uid);
                    self::markSent($before);
                    GameWrite::callAdmin($uid, 'sendItems', array($subject === '' ? MailSender::DEFAULT_SUBJECT : trim($subject), $content, $clean));
                    self::afterSend();
                    $ok = self::waitExact(function () use ($uid, $base, $expect) {
                        return self::unreadMails($uid) >= $base + $expect;
                    });
                    if (!$ok) {
                        return self::unconfirmed($before, self::unreadMails($uid));
                    }
                    $mails += $expect;
                    continue;
                }
                $r = MailSender::send($uid, $subject, $content, $s);
                $mails += $r['mails'];
            }
        } catch (MailSendException $e) {
            $mails += $e->mails;
            return array('ok' => false, 'before' => $before, 'after' => self::unreadMails($uid),
                'message' => $e->getMessage() . '; đã gửi thành công ' . $mails . ' thư', 'clamped' => false);
        } catch (Exception $e) {
            if (self::$sent) {
                // Lệnh đường 3 đã đi: kết quả chưa rõ, để run() trả 'unconfirmed' (không ghi 'error').
                throw $e;
            }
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
        $msg = $clamped ? 'Đã cắt về giới hạn ' . self::num($target) . '. ' : '';
        if ($delta === 0) {
            return array('ok' => true, 'before' => $before, 'after' => $before,
                'message' => $msg . 'Không có gì thay đổi', 'clamped' => $clamped);
        }
        self::markSent($before);
        GameWrite::callAdmin($uid, 'addSecondary', array($key, $delta));
        self::afterSend();
        $read = function () use ($uid, $key) {
            return Actions::readSecondary($uid, $key);
        };
        if (!self::waitDelta($read, $before, $target, $last)) {
            return self::unconfirmed($before, call_user_func($read), $clamped);
        }
        return self::deltaDone($before, $target, $last, $clamped,
            $msg . $def['label'] . ': ' . self::num($before) . ' → ' . self::num($target));
    }

    private static function readStars($uid, $kind)
    {
        $s = Readers::stars($uid);
        return $s[$kind];
    }

    // Điểm sao: cùng một lượng cho sao đỏ và sao tím, mỗi loại cắt riêng theo clampDelta (VhtAdmin cắt y như vậy).
    private static function execStars(array $def, $uid, array $params)
    {
        $kind = $def['stars'];
        $value = self::parseInt(isset($params['value']) ? $params['value'] : null);
        if ($value === null) {
            return self::fail(null, 'Số lượng phải là số nguyên');
        }
        $before = self::readStars($uid, $kind);
        if ($before === null) {
            return self::fail(null, 'Người chơi chưa mở tính năng này');
        }
        $target = array();
        $clamped = false;
        foreach (array('red', 'purple') as $f) {
            $target[$f] = self::clampDelta($before[$f], $value, $def['max']);
            if ($target[$f] !== $before[$f] + $value) {
                $clamped = true;
            }
        }
        $msg = $clamped ? 'Đã cắt về giới hạn. ' : '';
        if ($target === $before) {
            return array('ok' => true, 'before' => $before, 'after' => $before,
                'message' => $msg . 'Không có gì thay đổi', 'clamped' => $clamped);
        }
        self::markSent($before);
        GameWrite::callAdmin($uid, 'addStars', array($kind, $value));
        self::afterSend();
        $read = function () use ($uid, $kind) {
            return Actions::readStars($uid, $kind);
        };
        if (!self::waitDelta($read, $before, $target, $last)) {
            return self::unconfirmed($before, call_user_func($read), $clamped);
        }
        return self::deltaDone($before, $target, $last, $clamped,
            $msg . $def['label'] . ': đỏ ' . self::num($before['red']) . ' → ' . self::num($target['red'])
                . ', tím ' . self::num($before['purple']) . ' → ' . self::num($target['purple']));
    }

    // Thêm tướng: before/after là số tướng trong va_user['heroes'].
    private static function execHero(array $def, $uid, array $params)
    {
        $htid = self::parseInt(isset($params['htid']) ? $params['htid'] : null);
        if ($htid === null) {
            return self::fail(null, 'Mã tướng phải là số nguyên');
        }
        Rpcfw::boot();
        if (isset(UserConf::$MASTER_HEROES[$htid])) {
            return self::fail(null, 'Không thể thêm tướng chính');
        }
        $name = Catalog::heroName($htid);
        if ($name === null || !HeroUtil::checkHtid($htid)) {
            return self::fail(null, 'Tướng không có trong danh mục');
        }
        $heroes = Readers::heroes($uid);
        $before = count($heroes);
        if (in_array($htid, $heroes, true)) {
            return self::fail($before, 'Người chơi đã có tướng này');
        }
        self::markSent($before);
        GameWrite::callAdmin($uid, 'addHero', array($htid));
        self::afterSend();
        $ok = self::waitExact(function () use ($uid, $htid) {
            return in_array($htid, Readers::heroes($uid), true);
        });
        $after = count(Readers::heroes($uid));
        if (!$ok) {
            return self::unconfirmed($before, $after);
        }
        return array('ok' => true, 'before' => $before, 'after' => $after, 'clamped' => false,
            'message' => 'Đã thêm tướng ' . $name . ' (' . $htid . ')');
    }

    // Số mục đã có của một loại cấp thẳng (pet/copet: số con, kể cả trong kho).
    private static function grantCount(array $g, $type)
    {
        return isset($g[$type]['tids']) ? count($g[$type]['tids']) : count($g[$type]);
    }

    private static function countOf(array $list, $id)
    {
        $n = 0;
        foreach ($list as $v) {
            if ($v === $id) {
                $n++;
            }
        }
        return $n;
    }

    // Cấp thẳng một thú cưỡi / trang trí / pet chính / pet phụ / danh hiệu (VhtAdmin::grant). before/after là số mục đã có.
    private static function execGrant(array $def, $uid, array $params)
    {
        $type = $def['grant'];
        $label = mb_strtolower($def['label'], 'UTF-8');
        $id = self::parseInt(isset($params['id']) ? $params['id'] : null);
        if ($id === null) {
            return self::fail(null, 'Mã phải là số nguyên');
        }
        $name = Catalog::grantName($type, $id);
        if ($name === null) {
            return self::fail(null, 'Mã không có trong danh mục');
        }
        $g = Readers::grants($uid);
        $before = self::grantCount($g, $type);
        $isPet = in_array($type, array('pet', 'copet'), true);
        if ($isPet) {
            // Cùng điều kiện mà VhtAdmin::grant / EnPet::hatch kiểm. Pet trùng loại được phép.
            $p = $g[$type];
            if ($p['room'] == 0) {
                return self::fail($before, 'Người chơi chưa xây phòng pet');
            }
            if (!$p['open']) {
                return self::fail($before, 'Người chơi chưa mở tính năng ' . $label);
            }
            if ($p['used'] >= $p['slots']) {
                return self::fail($before, 'Hết chỗ chứa ' . $label);
            }
            $same = self::countOf($p['tids'], $id);
            $check = function () use ($uid, $type, $id, $same) {
                $g = Readers::grants($uid);
                return Actions::countOf($g[$type]['tids'], $id) >= $same + 1;
            };
        } else {
            if (in_array($id, $g[$type], true)) {
                return self::fail($before, 'Người chơi đã có ' . $label . ' này');
            }
            $check = function () use ($uid, $type, $id) {
                $g = Readers::grants($uid);
                return in_array($id, $g[$type], true);
            };
        }
        self::markSent($before);
        GameWrite::callAdmin($uid, 'grant', array($type, $id));
        self::afterSend();
        $ok = self::waitExact($check);
        $after = self::grantCount(Readers::grants($uid), $type);
        if (!$ok) {
            return self::unconfirmed($before, $after);
        }
        return array('ok' => true, 'before' => $before, 'after' => $after, 'clamped' => false,
            'message' => 'Đã cấp ' . $label . ' ' . $name . ' (' . $id . ')');
    }

    private static function readReset($uid, $kind)
    {
        $r = Readers::resets($uid);
        return $r[$kind];
    }

    private static function execReset(array $def, $uid)
    {
        $kind = $def['reset'];
        $before = self::readReset($uid, $kind);
        if ($before === null) {
            return self::fail(null, 'Người chơi chưa mở tính năng này');
        }
        Rpcfw::vhtAdmin();
        $target = VhtAdmin::resetValues($kind);
        if ($before === $target) {
            return array('ok' => true, 'before' => $before, 'after' => $before,
                'message' => 'Không có gì thay đổi', 'clamped' => false);
        }
        self::markSent($before);
        GameWrite::callAdmin($uid, 'reset', array($kind));
        self::afterSend();
        $ok = self::waitExact(function () use ($uid, $kind, $target) {
            return Actions::readReset($uid, $kind) === $target;
        });
        if (!$ok) {
            return self::unconfirmed($before, self::readReset($uid, $kind));
        }
        return array('ok' => true, 'before' => $before, 'after' => $target, 'clamped' => false,
            'message' => $def['label'] . ': xong');
    }

    // Cấp đích của tướng chính / tinh bàn: không bao giờ hạ, trừ khi yêu cầu có allow_lower = true.
    public static function levelTarget($cur, $level, $allowLower)
    {
        return $allowLower ? $level : max($cur, $level);
    }

    // Trạng thái sau khi đặt cấp $level (và $rebirth) đã xong chưa. Tướng chính/tinh bàn: $level là cấp đích đã qua
    // levelTarget. $exact: tướng chính/tinh bàn còn phải có đúng tổng kinh nghiệm VhtAdmin tính; false: chỉ so cấp
    // (dùng để biết "không có gì thay đổi").
    private static function levelReached($kind, $cur, $level, $rebirth, $htid, $exact, $allowLower = false)
    {
        if ($cur === null) {
            return false;
        }
        switch ($kind) {
            case 'main_hero':
                return $cur['level'] === $level && (!$exact
                    || ($cur['exp'] === 0 && $cur['all_exp'] === VhtAdmin::mainHeroAllExp($htid, $level)));
            case 'astrolabe':
                return $cur['level'] === $level && (!$exact
                    || $cur['all_levlup_exp'] === VhtAdmin::astrolabeAllExp($level));
            case 'partner_hero':
                // Chỉ nâng: tướng đang cao hơn đích giữ nguyên, nên chỉ cần mọi đồng đội đạt ít nhất đích.
                foreach ($cur as $h) {
                    if ($h['level'] < $level || $h['rebirthNum'] < $rebirth) {
                        return false;
                    }
                }
                return true;
            case 'ship_tech':
                // Từng phòng/nghiên cứu ở min(cấp, tối đa riêng của nó) (chỉ nâng nếu không allow_lower), như VhtAdmin ghi.
                return VhtAdmin::shipTargets($cur['cabins'], $cur['sci'], $level, $allowLower) === $cur;
        }
        return false;
    }

    // Đặt cấp. Cấp (và số lần chuyển sinh) ngoài giới hạn của dữ liệu game bị từ chối trước khi gọi lcserver.
    private static function execLevel(array $def, $uid, array $params)
    {
        $kind = $def['level'];
        $level = self::parseInt(isset($params['level']) ? $params['level'] : null);
        if ($level === null) {
            return self::fail(null, 'Cấp phải là số nguyên');
        }
        Rpcfw::vhtAdmin();
        $main = Readers::levels($uid, 'main_hero');
        $htid = Readers::levels($uid, 'master_htid');
        $before = Readers::levels($uid, $kind);
        if ($main === null || $before === null) {
            return self::fail(null, 'Người chơi chưa mở tính năng này');
        }
        $min = $def['min'];
        $max = $def['max'];
        if ($kind === 'main_hero') {
            $max = VhtAdmin::mainHeroMaxLevel($htid);
        } else if ($kind === 'partner_hero' || $kind === 'ship_tech') {
            $max = min($max, $main['level']);
        }
        if ($level < $min || $level > $max) {
            return self::fail($before, 'Cấp phải từ ' . $min . ' đến ' . $max);
        }
        $rebirth = 0;
        if ($kind === 'partner_hero') {
            $raw = isset($params['rebirth']) ? $params['rebirth'] : null;
            if ($raw === null || $raw === '') {
                $rebirth = VhtAdmin::defaultRebirth($level);
            } else {
                $rebirth = self::parseInt($raw);
                if ($rebirth === null) {
                    return self::fail($before, 'Số lần chuyển sinh phải là số nguyên');
                }
                if ($rebirth < $def['rebirth_min'] || $rebirth > $def['rebirth_max']) {
                    return self::fail($before, 'Số lần chuyển sinh phải từ ' . $def['rebirth_min'] . ' đến ' . $def['rebirth_max']);
                }
            }
        }
        // Chỉ hạ cấp khi yêu cầu ghi rõ allow_lower = true (đúng kiểu boolean của JSON).
        $allowLower = array_key_exists('allow_lower', $params) && $params['allow_lower'] === true;
        $want = $level;
        if ($kind === 'main_hero' || $kind === 'astrolabe') {
            $level = self::levelTarget($before['level'], $level, $allowLower);
        }
        if (self::levelReached($kind, $before, $level, $rebirth, $htid, false, $allowLower)) {
            $msg = 'Không có gì thay đổi';
            if ($want < $level) {
                $msg .= ': cấp hiện tại ' . self::num($level) . ' cao hơn ' . self::num($want)
                    . '; muốn hạ cấp thì chọn "Cho phép hạ cấp"';
            }
            return array('ok' => true, 'before' => $before, 'after' => $before, 'message' => $msg, 'clamped' => false);
        }
        self::markSent($before);
        GameWrite::callAdmin($uid, 'setLevel', array($kind, $level, $rebirth, $allowLower ? 1 : 0));
        self::afterSend();
        $ok = self::waitExact(function () use ($uid, $kind, $level, $rebirth, $htid, $allowLower) {
            return Actions::levelReached($kind, Readers::levels($uid, $kind), $level, $rebirth, $htid, true, $allowLower);
        });
        $after = Readers::levels($uid, $kind);
        if (!$ok) {
            return self::unconfirmed($before, $after);
        }
        if ($kind === 'partner_hero') {
            $msg = count($after) . ' đồng đội: cấp ít nhất ' . self::num($level) . ', chuyển sinh ít nhất ' . self::num($rebirth);
        } else if ($kind === 'ship_tech') {
            $msg = count($after['cabins']) . ' phòng thuyền và ' . count($after['sci']) . ' nghiên cứu: '
                . ($allowLower ? 'cấp ' : 'ít nhất cấp ') . self::num($level) . ' (hoặc cấp tối đa riêng nếu thấp hơn)';
        } else {
            $msg = self::num($before['level']) . ' → ' . self::num($level);
        }
        return array('ok' => true, 'before' => $before, 'after' => $after, 'clamped' => false,
            'message' => $def['label'] . ': ' . $msg);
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
            $msg = 'Đã cắt về giới hạn ' . self::num($target) . '. ';
        }
        if ($delta === 0) {
            return array('ok' => true, 'before' => $before, 'after' => $before,
                'message' => $msg . 'Không có gì thay đổi', 'clamped' => $clamped);
        }
        self::markSent($before);
        GameWrite::modifyUser($uid, $field, $delta);
        self::afterSend();
        $read = function () use ($uid, $field) {
            return Readers::user($uid, $field);
        };
        $last = $target;
        if ($def['kind'] === 'set') {
            $ok = self::waitExact(function () use ($read, $target) {
                return call_user_func($read) === $target;
            });
        } else {
            $ok = self::waitDelta($read, $before, $target, $last);
        }
        if (!$ok) {
            return self::unconfirmed($before, call_user_func($read), $clamped);
        }
        return self::deltaDone($before, $target, $last, $clamped,
            $msg . $def['label'] . ': ' . self::num($before) . ' → ' . self::num($target));
    }
}
