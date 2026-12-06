<?php
/**
 * Module của trang quản trị VHT (đường ghi 3). Chỉ gọi được từ cổng private của lcserver
 * (FrameworkConfig::$ARR_PRIVATE_METHOD['vhtadmin']); trang quản trị gọi bằng
 * ServerProxy::asyncExecuteRequest(uid, 'vhtadmin.<hàm>', array(uid, ...)), lcserver chạy hàm
 * trong đúng luồng (phiên) của người chơi đó, giống user.modifyUserByOther.
 *
 * Mọi hàm public nhận $uid đầu tiên và trả 'ok', hoặc 'not_open' khi người chơi chưa có dữ liệu
 * của tính năng đó (hàm không bao giờ tạo dữ liệu mặc định cho tính năng chưa mở).
 * Ghi qua đối tượng / Dao / hàm logic của chính module game, không dùng PDO.
 */
class VhtAdmin
{
    const MAX_SECONDARY = 2000000000;

    // Bước bảo vệ giống User::modifyUserByOther (module/user/User.class.php).
    private function guard($uid)
    {
        if ($uid == 0) {
            Logger::fatal('vhtadmin: uid is 0');
            throw new Exception('fake');
        }
        $guid = RPCContext::getInstance()->getSession('global.uid');
        if ($guid == null) {
            RPCContext::getInstance()->setSession('global.uid', $uid);
        } else if ($uid != $guid) {
            Logger::fatal('vhtadmin: uid modified is %d, global uid is %d', $uid, $guid);
            throw new Exception('fake');
        }
    }

    // Giá trị đích khi cộng/trừ (giống Actions::clampDelta của trang quản trị): cộng không làm giảm,
    // trừ không làm tăng và không xuống dưới 0.
    private static function clamp($before, $delta)
    {
        if ($delta > 0) {
            return min($before + $delta, max($before, self::MAX_SECONDARY));
        }
        if ($delta < 0) {
            return max($before + $delta, 0);
        }
        return $before;
    }

    private static function soul($uid)
    {
        $r = SoulDao::get($uid, array('blue', 'purple', 'green'));
        return empty($r) ? null : $r;
    }

    private static function honour($uid)
    {
        $r = HonourShopDao::getHonourInfo($uid);
        return empty($r) ? null : $r;
    }

    private static function element($uid)
    {
        $r = ElementSysDao::get($uid, array('element_score'));
        return empty($r) ? null : $r;
    }

    private static function cruise($uid)
    {
        $r = CruiseDao::get($uid, array('carved_stone'));
        return empty($r) ? null : $r;
    }

    private static function seasoul($uid)
    {
        $r = SeaSoulDao::get($uid, array('seasoul_num'));
        return empty($r) ? null : $r;
    }

    private static function jewelry($uid)
    {
        $r = JewelryDao::getInfo(array(JewelryDef::JEWELRY_SQL_ELEMENT, JewelryDef::JEWELRY_SQL_ENERGY),
            array(array(JewelryDef::JEWELRY_SQL_UID, '=', $uid)));
        return empty($r) ? null : $r[0];
    }

    private static function apple($uid)
    {
        $r = AppleFactoryDao::get($uid, array('apple_experience', 'demon_kernel'));
        return empty($r) ? null : $r;
    }

    private static function haki($uid)
    {
        $r = HakiDao::get($uid, array('va_hakiInfo'));
        return empty($r) ? null : $r;
    }

    private static function astrolabe($uid)
    {
        $r = AstrolabeDAO::getInfoFromStoneTable(array(AstrolabeDef::ASTROLABE_SQL_FIELD_STONE_NUM),
            array(array(AstrolabeDef::ASTROLABE_SQL_FIELD_UID, '=', $uid)));
        return empty($r) ? null : $r[0];
    }

    // Năm chỉ số haki mà trang cũ (addHakiNumber) cộng cùng một lượng; vị trí khớp HakiLogic::updateHakiInfo.
    private static $hakiFields = array(1 => 'attack', 2 => 'defense', 3 => 'hp', 4 => 'master', 5 => 'xiuluo');

    /**
     * Cộng/trừ một chỉ số phụ. Kết quả cắt về [0, 2000000000] (giá trị đã vượt giới hạn thì cộng
     * không làm đổi, trừ vẫn giảm).
     */
    public function addSecondary($uid, $key, $delta)
    {
        $this->guard($uid);
        $uid = intval($uid);
        $delta = intval($delta);
        switch ($key) {
            case 'soul_blue':
            case 'soul_purple':
                $row = self::soul($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $col = $key === 'soul_blue' ? 'blue' : 'purple';
                $d = self::clamp(intval($row[$col]), $delta) - intval($row[$col]);
                if ($d != 0) {
                    $soul = SoulObj::getInstance();
                    if ($col === 'blue') {
                        $soul->addBlue($d);
                    } else {
                        $soul->addPurple($d);
                    }
                    $soul->save();
                }
                return 'ok';
            case 'soul_green':
                // SoulObj không có hàm cộng linh hồn lục (chỉ đổi vật phẩm theo bội số 100): ghi qua SoulDao.
                $row = self::soul($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $t = self::clamp(intval($row['green']), $delta);
                if ($t != intval($row['green'])) {
                    SoulDao::update($uid, array('green' => $t));
                }
                return 'ok';
            case 'honour_point':
                // Không dùng HonourShopLogic::modifyHonourPoint: hàm đó cộng cả daily_honour_point (cột
                // unsigned, trừ sẽ âm). Ghi đúng một cột qua HonourShopDao như modifyHonourPoint vẫn làm.
                $row = self::honour($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $t = self::clamp(intval($row['honour_point']), $delta);
                if ($t != intval($row['honour_point'])) {
                    $row['honour_point'] = $t;
                    HonourShopDao::updateHonourInfo($uid, $row);
                }
                return 'ok';
            case 'element_score':
                $row = self::element($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $t = self::clamp(intval($row['element_score']), $delta);
                if ($t != intval($row['element_score'])) {
                    ElementSysDao::update($uid, array('element_score' => $t));
                }
                return 'ok';
            case 'carved_stone':
                // CruiseLogic::addCarvedStone chỉ cộng đá, không đặt lại lượt xúc xắc.
                $row = self::cruise($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $d = self::clamp(intval($row['carved_stone']), $delta) - intval($row['carved_stone']);
                if ($d != 0) {
                    CruiseLogic::addCarvedStone($uid, $d);
                }
                return 'ok';
            case 'seasoul_num':
                $row = self::seasoul($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $d = self::clamp(intval($row['seasoul_num']), $delta) - intval($row['seasoul_num']);
                if ($d != 0) {
                    SeaSoulLogic::addStone($d);
                }
                return 'ok';
            case 'jewelry_element':
            case 'jewelry_energy':
                $row = self::jewelry($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $col = $key === 'jewelry_element' ? JewelryDef::JEWELRY_SQL_ELEMENT : JewelryDef::JEWELRY_SQL_ENERGY;
                $t = self::clamp(intval($row[$col]), $delta);
                if ($t != intval($row[$col])) {
                    if ($key === 'jewelry_element') {
                        JewelryLogic::updateEnergyElement($uid, null, $t);
                    } else {
                        JewelryLogic::updateEnergyElement($uid, $t, null);
                    }
                }
                return 'ok';
            case 'demon_kernel':
            case 'apple_experience':
                $row = self::apple($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $t = self::clamp(intval($row[$key]), $delta);
                if ($t != intval($row[$key])) {
                    if ($key === 'apple_experience') {
                        AppleFactoryLogic::updateExpKernel($uid, $t, null);
                    } else {
                        AppleFactoryLogic::updateExpKernel($uid, null, $t);
                    }
                }
                return 'ok';
            case 'haki':
                // Như addHakiNumber của trang cũ: cùng một lượng cho cả năm chỉ số, mỗi chỉ số cắt riêng.
                $row = self::haki($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $info = $row['va_hakiInfo'];
                $value = array();
                foreach (self::$hakiFields as $i => $f) {
                    $cur = isset($info[$f]) ? intval($info[$f]) : 0;
                    $d = self::clamp($cur, $delta) - $cur;
                    if ($d != 0) {
                        $value[$i] = $d;
                    }
                }
                if (!empty($value)) {
                    HakiLogic::updateHakiInfo($uid, $value);
                }
                return 'ok';
            case 'astrolabe_stone':
                // AstrolabeLogic::addStone đặt số đá (không cộng dồn).
                $row = self::astrolabe($uid);
                if ($row === null) {
                    return 'not_open';
                }
                $t = self::clamp(intval($row[AstrolabeDef::ASTROLABE_SQL_FIELD_STONE_NUM]), $delta);
                if ($t != intval($row[AstrolabeDef::ASTROLABE_SQL_FIELD_STONE_NUM])) {
                    AstrolabeLogic::addStone($uid, $t);
                }
                return 'ok';
            case 'gem_exp':
                // Đối tượng người chơi của phiên: khi online, game không lưu đè giá trị cũ lúc thoát.
                $user = EnUser::getUserObj($uid);
                $cur = intval($user->getGemExp());
                $d = self::clamp($cur, $delta) - $cur;
                if ($d > 0) {
                    $user->addGemExp($d);
                } else if ($d < 0) {
                    $user->subGemExp(-$d);
                }
                if ($d != 0) {
                    $user->update();
                }
                return 'ok';
        }
        Logger::warning('vhtadmin.addSecondary: unknown key %s', $key);
        throw new Exception('fake');
    }
}
/* vim: set ts=4 sw=4 sts=4 tw=100 et: */
