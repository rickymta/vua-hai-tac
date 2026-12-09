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

    // switch của PHP 5 so sánh lỏng (0 == 'soul_blue' là true): khoá/kind không phải chuỗi thì từ chối trước switch.
    private static function requireString($key)
    {
        if (!is_string($key)) {
            Logger::warning('vhtadmin: key is not a string: %s', var_export($key, true));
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
        self::requireString($key);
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

    /* ---------------------------------------------------------------------------------------------
     * Tướng, đặt lại, cấp, điểm sao. Các hàm tĩnh public bên dưới là phép tính thuần (chỉ đọc dữ liệu
     * game qua btstore), trang quản trị dùng lại chúng để kiểm giới hạn và biết giá trị đích.
     * ------------------------------------------------------------------------------------------- */

    // value của resetTreasure trong config/config.json của trang quản trị cũ.
    const TREASURE_HUNT_NUM = 9999;

    // Giá trị đặt lại, lấy từ resetSmelting / resetTreasure / resetElement / resetGetHaki (DatabaseManager.php).
    public static function resetValues($kind)
    {
        $all = array(
            'smelting' => array('smelt_times' => 0),
            'treasure' => array('hunt_aviable_num' => self::TREASURE_HUNT_NUM, 'gold_refresh_num' => 0),
            'element' => array('playtimes' => 3, 'movetimes' => 15, 'refreshtimes' => 5),
            'haki' => array('bellyTimes' => 255, 'goldTimes' => 0),
        );
        return (is_string($kind) && isset($all[$kind])) ? $all[$kind] : null;
    }

    private static function expTable($htid)
    {
        $expId = btstore_get()->CREATURES[intval($htid)][CreatureInfoKey::expId];
        return btstore_get()->EXP_TBL[$expId];
    }

    // Cấp tối đa của tướng chính: hết bảng kinh nghiệm (MasterHeroObj::fixLevel không lên quá bảng) và UserConf::MAX_LEVEL.
    public static function mainHeroMaxLevel($htid)
    {
        $max = 1;
        foreach (self::expTable($htid) as $lv => $exp) {
            $max = max($max, intval($lv));
        }
        return min($max, UserConf::MAX_LEVEL);
    }

    // all_exp của tướng chính vừa đạt cấp $level (exp dư 0): tổng lv_2..lv_<level> của bảng kinh nghiệm, cách cộng như
    // addMainHero1Level của trang cũ. Bảng là bảng game dùng lúc chạy (btstore EXP_TBL, cũng là bảng
    // MasterHeroObj::fixLevel dùng lúc đăng nhập) nên fixLevel tính lại ra đúng $level. Không dùng bảng id 2 của
    // level_up_exp.xml trong trang cũ: bảng đó khác bảng game và tổng tới cấp 200 vượt giới hạn cột all_exp.
    public static function mainHeroAllExp($htid, $level)
    {
        $sum = 0;
        foreach (self::expTable($htid) as $lv => $exp) {
            if (intval($lv) >= 2 && intval($lv) <= $level) {
                $sum += intval($exp);
            }
        }
        return $sum;
    }

    // Sao (consid) dùng khi tinh bàn chính lên từ cấp $k lên $k+1, như Astrolabe::levelUpMain; 0 nếu đã tối đa.
    private static function astrolabeStar($k)
    {
        $tray = btstore_get()->ASTROLABE_TRAYMAIN;
        $stage = intval(ceil(($k + 1) / AstrolabeDef::ASTROLABE_AST_MAIN_STAGE));
        $index = $k % AstrolabeDef::ASTROLABE_AST_MAIN_STAGE;
        if ($stage > count($tray) || $index + 1 > count($tray[$stage])) {
            return 0;
        }
        return intval($tray[$stage][$index]);
    }

    public static function astrolabeMaxLevel()
    {
        $k = 0;
        while (self::astrolabeStar($k) > 0) {
            $k++;
        }
        return $k;
    }

    // all_levlup_exp của tinh bàn chính ở cấp $level: tổng kinh nghiệm của từng lần lên cấp (checkLevelUpCondition:
    // tinh bàn chính dùng mốc 1 của ASTROLABE_EXP[astExpId]). Ở cấp tối đa trùng với updateLevelAstrolabe của trang cũ.
    public static function astrolabeAllExp($level)
    {
        $sum = 0;
        for ($k = 0; $k < $level; $k++) {
            $cid = self::astrolabeStar($k);
            if ($cid == 0) {
                break;
            }
            $expid = intval(btstore_get()->ASTROLABE_STARS[$cid]['astExpId']);
            if ($expid <= 0) {
                continue;
            }
            $aryexp = btstore_get()->ASTROLABE_EXP[$expid];
            if (count($aryexp) >= 1) {
                foreach ($aryexp[1] as $exp => $needLevel) {
                    $sum += intval($exp);
                }
            }
        }
        return $sum;
    }

    private static function tableMax($table, $id)
    {
        $t = btstore_get()->$table;
        if (!isset($t[$id])) {
            return null;
        }
        $max = 0;
        foreach ($t[$id] as $lv => $cost) {
            $max = max($max, intval($lv));
        }
        return $max;
    }

    // Cấp tối đa của một phòng thuyền: hết bảng CABIN_LV[id] (SailboatLogic::checkUpdateCondition đọc CABIN_LV[id][cấp]).
    public static function cabinMaxLevel($cabinId)
    {
        return self::tableMax('CABIN_LV', intval($cabinId));
    }

    // Cấp tối đa theo một bảng chi phí nghiên cứu ST_LV[costId].
    public static function stCostMaxLevel($costId)
    {
        return self::tableMax('ST_LV', intval($costId));
    }

    // Cấp tối đa của một nghiên cứu: hết bảng ST_LV[TECH[id].cost_id] (SciTechLogic::plusSciTechLv). null nếu không rõ.
    public static function techMaxLevel($stId)
    {
        $tech = btstore_get()->TECH;
        if (!isset($tech[intval($stId)]) || empty($tech[intval($stId)]['cost_id'])) {
            return null;
        }
        return self::stCostMaxLevel(intval($tech[intval($stId)]['cost_id']));
    }

    // Cấp đích của từng mục: min($level, tối đa riêng của mục); không $allowLower thì không bao giờ thấp hơn cấp hiện tại.
    // Không rõ tối đa (null) thì giữ nguyên cấp hiện tại.
    public static function capLevels(array $levels, $level, array $maxById, $allowLower = false)
    {
        $res = array();
        foreach ($levels as $id => $cur) {
            $max = isset($maxById[$id]) ? $maxById[$id] : null;
            if ($max === null) {
                $res[$id] = intval($cur);
                continue;
            }
            $t = min(intval($level), intval($max));
            $res[$id] = $allowLower ? $t : max(intval($cur), $t);
        }
        return $res;
    }

    // Cấp đích của mọi phòng thuyền và mọi nghiên cứu khi đặt cấp $level ($cabins, $sci: id => cấp hiện tại).
    // Không $allowLower thì chỉ nâng.
    public static function shipTargets(array $cabins, array $sci, $level, $allowLower = false)
    {
        $cm = array();
        foreach ($cabins as $id => $lv) {
            $cm[$id] = self::cabinMaxLevel($id);
        }
        $sm = array();
        foreach ($sci as $id => $lv) {
            $sm[$id] = self::techMaxLevel($id);
        }
        return array('cabins' => self::capLevels($cabins, $level, $cm, $allowLower),
            'sci' => self::capLevels($sci, $level, $sm, $allowLower));
    }

    // Cấp lớn nhất có phòng thuyền hoặc nghiên cứu đạt được (giới hạn trên của ô nhập; từng mục còn dừng ở tối đa riêng).
    public static function shipTechMaxLevel()
    {
        $max = 0;
        foreach (array('CABIN_LV', 'ST_LV') as $name) {
            foreach (btstore_get()->$name as $id => $levels) {
                foreach ($levels as $lv => $cost) {
                    $max = max($max, intval($lv));
                }
            }
        }
        return $max;
    }

    // Số lần chuyển sinh mặc định khi đặt cấp đồng đội, như addPartnerHeroLevel: floor((cấp - 45) / 5), trong [0, tối đa].
    public static function defaultRebirth($level)
    {
        return intval(max(0, min(floor(($level - 45) / 5), HeroConf::MAX_REBIRTH_NUM)));
    }

    // Mốc chuyển sinh mở từng ô trái ác quỷ của tướng: vị trí => số lần chuyển sinh cần (CREATURES[htid].devilFruitSkill).
    public static function daimonThresholds($htid)
    {
        $res = array();
        $c = btstore_get()->CREATURES[intval($htid)];
        foreach ($c[CreatureInfoKey::devilFruitSkill] as $pos => $rebirthDmTid) {
            $res[intval($pos)] = intval($rebirthDmTid[0]);
        }
        return $res;
    }

    /**
     * Phần ghi của setLevel('partner_hero'): hid => cột cần ghi. Chỉ nâng: tướng nào đang có cấp hoặc chuyển sinh cao
     * hơn đích thì giữ phần cao hơn (max(hiện tại, đích) cho từng cột). Bỏ tướng chính.
     *  - Nâng cấp: exp về 0 (exp cũ có thể vượt mốc cấp mới làm tướng tự lên cấp), upgrade_time như HeroObj::addExp.
     *  - Nâng chuyển sinh: mở mọi ô trái ác quỷ có mốc trong (cũ, mới], như HeroObj::openDaimonPos chạy ở từng lần
     *    chuyển sinh (game chỉ mở ô khi số lần chuyển sinh BẰNG mốc, nên nhảy cóc mà không mở thì mất ô vĩnh viễn);
     *    ô đã mở giữ nguyên. va_hero ghi cùng lần.
     */
    public static function partnerChanges(array $rows, $level, $rebirth, $now)
    {
        $res = array();
        foreach ($rows as $r) {
            $htid = intval($r['htid']);
            if (HeroUtil::isMasterHero($htid)) {
                continue;
            }
            $curLevel = intval($r['level']);
            $curRebirth = intval($r['rebirthNum']);
            $set = array();
            if ($level > $curLevel) {
                $set['level'] = $level;
            }
            if ($rebirth > $curRebirth) {
                $set['rebirthNum'] = $rebirth;
            }
            if ($level > $curLevel) {
                $set['exp'] = 0;
                $set['upgrade_time'] = $now;
            }
            if ($rebirth > $curRebirth) {
                $va = (isset($r['va_hero']) && is_array($r['va_hero'])) ? $r['va_hero'] : array();
                $opened = false;
                foreach (self::daimonThresholds($htid) as $pos => $need) {
                    if ($need > $curRebirth && $need <= $rebirth && !isset($va['daimonApple'][$pos])) {
                        $va['daimonApple'][$pos] = 0;
                        $opened = true;
                    }
                }
                if ($opened) {
                    $set['va_hero'] = $va;
                }
            }
            if (!empty($set)) {
                $res[intval($r['hid'])] = $set;
            }
        }
        return $res;
    }

    private static function checkRange($what, $value, $min, $max)
    {
        if ($value < $min || $value > $max) {
            Logger::warning('vhtadmin: %s %d out of range [%d, %d]', $what, $value, $min, $max);
            throw new Exception('fake');
        }
    }

    // Phiên của người chơi giữ bản sao một số dữ liệu (hero.arrHeroAttr, user.smelting, boat.boatInfo); sau khi ghi
    // thẳng qua Dao thì bỏ bản sao đó để lần gọi sau game đọc lại từ database.
    private static function dropSession($key)
    {
        RPCContext::getInstance()->unsetSession($key);
    }

    private static function dropSmeltingSession()
    {
        self::dropSession('user.smelting');
        MySmelting::release();
    }

    /**
     * Thêm tướng vào va_user['heroes'] (tướng vào quán rượu, người chơi chiêu mộ được), qua đối tượng người chơi
     * của phiên như rpcfw/test/AddHeroTest.php. Trả 'exists' nếu người chơi đã có tướng này.
     */
    public function addHero($uid, $htid)
    {
        $this->guard($uid);
        $uid = intval($uid);
        $htid = intval($htid);
        if (!HeroUtil::checkHtid($htid) || HeroUtil::isMasterHero($htid)) {
            Logger::warning('vhtadmin.addHero: invalid htid %d', $htid);
            throw new Exception('fake');
        }
        $user = EnUser::getUserObj($uid);
        if (in_array($htid, $user->getAllHero())) {
            return 'exists';
        }
        // Hàm của game: thêm htid vào va_user['heroes'] và báo hệ thống thành tựu; update() ghi va_user và phiên.
        $user->addNewHeroToPub($htid);
        $user->update();
        return 'ok';
    }

    /**
     * Gửi thư hệ thống kèm vật phẩm, tạo vật phẩm trong luồng của người chơi (cần cho thời trang: ItemManager::addItem
     * gọi DressLogic::addDressRoom dùng uid của phiên). Cùng logic MailSender::send (tối đa 50 vật phẩm, 5 vật phẩm/thư).
     * $items: template_id => qty (admin đã kiểm tra danh mục trước khi gọi).
     */
    public function sendItems($uid, $subject, $content, $items)
    {
        $this->guard($uid);
        $uid = intval($uid);
        if (!is_string($subject) || !is_string($content) || !is_array($items) || count($items) === 0
            || mb_strlen($subject, 'UTF-8') > 32 || mb_strlen($content, 'UTF-8') > 512) {
            Logger::warning('vhtadmin.sendItems: invalid arguments');
            throw new Exception('fake');
        }
        $total = 0;
        foreach ($items as $tpl => $qty) {
            if (!is_numeric($tpl) || !is_int($qty) || $qty < 1) {
                Logger::warning('vhtadmin.sendItems: invalid item %s => %s', var_export($tpl, true), var_export($qty, true));
                throw new Exception('fake');
            }
            $stack = max(1, intval(ItemAttr::getItemAttr(intval($tpl), ItemDef::ITEM_ATTR_NAME_STACKABLE)));
            $total += (int)ceil($qty / $stack);
            if ($total > 50) {
                Logger::warning('vhtadmin.sendItems: too many items');
                throw new Exception('fake');
            }
        }
        $ids = array();
        foreach ($items as $tpl => $qty) {
            $ids = array_merge($ids, ItemManager::getInstance()->addItem(intval($tpl), $qty));
        }
        ItemManager::getInstance()->update();
        foreach (array_chunk($ids, 5) as $chunk) {
            $mid = MailLogic::sendSysItemMail($uid, MailConf::DEFAULT_TEMPLATE_ID, $subject, $content, $chunk);
            if ($mid === false || $mid === null) {
                Logger::fatal('vhtadmin.sendItems: send mail failed for uid %d', $uid);
                throw new Exception('fake');
            }
        }
        return 'ok';
    }

    // Bảng btstore chứa id hợp lệ của từng loại cấp thẳng (pet chính và pet phụ cùng bảng PET).
    private static $grantTables = array('ride' => 'MOUNTS_RIDING', 'decoration' => 'HORSE_DECORATION_ITEM',
        'pet' => 'PET', 'copet' => 'PET', 'title' => 'TITLE');

    /**
     * Cấp thẳng một thú cưỡi / trang trí thú cưỡi / pet chính / pet phụ / danh hiệu bằng hàm của chính module game.
     * Trả 'ok'; 'exists' (thú cưỡi, trang trí, danh hiệu đã có); với pet: 'no_room' (chưa xây phòng pet),
     * 'not_open' (chưa mở tính năng), 'full' (hết chỗ chứa, hatch trả false). Loại hoặc id sai thì ném fake.
     */
    public function grant($uid, $type, $id)
    {
        $this->guard($uid);
        self::requireString($type);
        $uid = intval($uid);
        // id chỉ nhận số nguyên thật (int, hoặc chuỗi toàn chữ số): "1e2", "7.9", " 7" bị từ chối, không cắt thành id khác.
        if (!isset(self::$grantTables[$type]) || !(is_int($id) || (is_string($id) && preg_match('/^[0-9]+$/', $id)))) {
            Logger::warning('vhtadmin.grant: invalid type %s or id %s', $type, var_export($id, true));
            throw new Exception('fake');
        }
        $id = intval($id);
        $table = self::$grantTables[$type];
        $all = btstore_get()->$table;
        if ($id <= 0 || !isset($all[$id])) {
            Logger::warning('vhtadmin.grant: %s id %d not in %s', $type, $id, $table);
            throw new Exception('fake');
        }
        switch ($type) {
            case 'ride':
                // Thêm vào va_ridids; FALSE nếu đã có (chưa có dòng thì game tạo dòng mặc định [1,2,3] trước).
                return RideLogic::addRide($uid, $id) ? 'ok' : 'exists';
            case 'decoration':
                // addDecorationId không kiểm trùng: kiểm trước trên bộ sưu tập (mọi bộ).
                $row = HorseDecorationDao::get($uid, array('va_info'));
                if (!empty($row) && isset($row['va_info']['collection']) && is_array($row['va_info']['collection'])) {
                    foreach ($row['va_info']['collection'] as $ids) {
                        if (is_array($ids) && in_array($id, array_map('intval', $ids), true)) {
                            return 'exists';
                        }
                    }
                }
                HorseDecorationLogic::addDecorationId($uid, $id);
                return 'ok';
            case 'pet':
            case 'copet':
                // Điều kiện của EnPet::hatch / EnCoPet::hatch (hai hàm ném fake nếu thiếu), kiểm trước để trả mã rõ ràng.
                // Không dùng SailboatInfo để kiểm: chưa có thuyền thì nó tạo thuyền.
                $boat = SailboatDao::getBoatInfoByUid($uid, array('va_boat_info'));
                if (empty($boat) || empty($boat['va_boat_info']['cabin_id_lv'][SailboatDef::PET_ID]['level'])
                    || $boat['va_boat_info']['cabin_id_lv'][SailboatDef::PET_ID]['level'] <= 0) {
                    return 'no_room';
                }
                if (!EnSwitch::isOpen($type === 'pet' ? SwitchDef::PET : SwitchDef::COPET)) {
                    return 'not_open';
                }
                $pet = $type === 'pet' ? EnPet::hatch($id) : EnCoPet::hatch($id);
                return $pet === false ? 'full' : 'ok';
            case 'title':
                if (AchievementsDao::getTitleByID($uid, $id) !== false) {
                    return 'exists';
                }
                // Ghi đúng dòng t_user_title mà EnAchievements::addNewTitle ghi (insertOrUpdate, is_show 0, status 1), nhưng
                // KHÔNG gửi thông báo toàn máy chủ (EnAchievements::addNewTitle gọi ChatTemplate::sendTitleGet khi danh hiệu
                // có msg). Danh sách danh hiệu game đọc thẳng từ DB (AchievementsDao::getTitles), không cần sửa phiên.
                AchievementsDao::addNewTitle($uid, $id);
                return 'ok';
        }
        throw new Exception('fake');
    }

    /**
     * Đặt lại bộ đếm hằng ngày (giá trị: resetValues). Trả 'not_open' nếu người chơi chưa có dòng của tính năng.
     */
    public function reset($uid, $kind)
    {
        $this->guard($uid);
        self::requireString($kind);
        $uid = intval($uid);
        $set = self::resetValues($kind);
        switch ($kind) {
            case 'smelting':
                if (SmeltingDao::getSmeltingInfo($uid) === false) {
                    return 'not_open';
                }
                SmeltingDao::updSmeltingInfo($uid, $set);
                self::dropSmeltingSession();
                return 'ok';
            case 'treasure':
                // Không dùng TreasureLogic::getInfo: hàm đó tạo dòng mặc định.
                $row = TreasureDao::getByUid($uid, array('hunt_aviable_num'));
                if (empty($row)) {
                    return 'not_open';
                }
                TreasureDao::update($uid, $set);
                return 'ok';
            case 'element':
                $row = ElementSysDao::get($uid, array('playtimes'));
                if (empty($row)) {
                    return 'not_open';
                }
                ElementSysDao::update($uid, $set);
                return 'ok';
            case 'haki':
                $row = HakiDao::get($uid, array('bellyTimes'));
                if (empty($row)) {
                    return 'not_open';
                }
                HakiDao::update($uid, $set);
                return 'ok';
        }
        Logger::warning('vhtadmin.reset: unknown kind %s', $kind);
        throw new Exception('fake');
    }

    /**
     * Cộng/trừ cùng một lượng cho sao đỏ và sao tím, như addNumberStarTreasure / addNumberStarSmelting:
     * treasure: va_treasure red_score/purple_score; smelting: va_smelt_info integral red/purple.
     * Mỗi loại sao cắt riêng về [0, 2000000000].
     */
    public function addStars($uid, $kind, $delta)
    {
        $this->guard($uid);
        self::requireString($kind);
        $uid = intval($uid);
        $delta = intval($delta);
        switch ($kind) {
            case 'treasure':
                $row = TreasureDao::getByUid($uid, array('va_treasure'));
                if (empty($row)) {
                    return 'not_open';
                }
                $va = $row['va_treasure'];
                // Như TreasureLogic::getInfo: chưa có red_score thì game coi cả hai loại sao là 0 (purple_score cũ
                // nếu còn sót lại sẽ bị ghi đè ở lần tầm bảo sau).
                if (!isset($va['red_score'])) {
                    $va['red_score'] = 0;
                    $va['purple_score'] = 0;
                }
                $changed = false;
                foreach (array('red_score', 'purple_score') as $f) {
                    $cur = isset($va[$f]) ? intval($va[$f]) : 0;
                    $t = self::clamp($cur, $delta);
                    if ($t != $cur) {
                        $va[$f] = $t;
                        $changed = true;
                    }
                }
                if ($changed) {
                    TreasureDao::update($uid, array('va_treasure' => $va));
                }
                return 'ok';
            case 'smelting':
                $row = SmeltingDao::getSmeltingInfo($uid);
                if ($row === false) {
                    return 'not_open';
                }
                $va = $row['va_smelt_info'];
                if (!isset($va['artificers'])) {
                    // Dữ liệu dạng cũ: chuyển như MySmelting::addKeyForArtificers.
                    $va = array('integral' => array('red' => 0, 'purple' => 0), 'artificers' => $va);
                }
                $changed = false;
                foreach (array('red', 'purple') as $f) {
                    $cur = isset($va['integral'][$f]) ? intval($va['integral'][$f]) : 0;
                    $t = self::clamp($cur, $delta);
                    if ($t != $cur) {
                        $va['integral'][$f] = $t;
                        $changed = true;
                    }
                }
                if ($changed) {
                    SmeltingDao::updSmeltingInfo($uid, array('va_smelt_info' => $va));
                    self::dropSmeltingSession();
                }
                return 'ok';
        }
        Logger::warning('vhtadmin.addStars: unknown kind %s', $kind);
        throw new Exception('fake');
    }

    /**
     * Đặt cấp. $kind: astrolabe (tinh bàn chính), ship_tech (mọi phòng thuyền và mọi nghiên cứu), main_hero (tướng chính),
     * partner_hero (mọi đồng đội: cấp và $rebirth). Cấp ngoài giới hạn của dữ liệu game thì ném fake (trang quản trị
     * đã kiểm trước). Cấp đã đúng thì không ghi gì. Không bao giờ hạ cấp, trừ khi $allowLower = 1 (astrolabe, main_hero,
     * ship_tech); partner_hero luôn chỉ nâng.
     */
    public function setLevel($uid, $kind, $level, $rebirth = 0, $allowLower = 0)
    {
        $this->guard($uid);
        self::requireString($kind);
        $uid = intval($uid);
        $level = intval($level);
        $rebirth = intval($rebirth);
        $allowLower = intval($allowLower) === 1;
        switch ($kind) {
            case 'astrolabe':
                return self::setAstrolabeLevel($uid, $level, $allowLower);
            case 'main_hero':
                return self::setMainHeroLevel($uid, $level, $allowLower);
            case 'partner_hero':
                return self::setPartnerLevel($uid, $level, $rebirth);
            case 'ship_tech':
                return self::setShipTechLevel($uid, $level, $allowLower);
        }
        Logger::warning('vhtadmin.setLevel: unknown kind %s', $kind);
        throw new Exception('fake');
    }

    private static function setAstrolabeLevel($uid, $level, $allowLower)
    {
        self::checkRange('astrolabe level', $level, 0, self::astrolabeMaxLevel());
        $where = array(array(AstrolabeDef::ASTROLABE_SQL_FIELD_UID, '=', $uid),
            array(AstrolabeDef::ASTROLABE_SQL_FIELD_AST_TYPE, '=', AstrolabeDef::ASTROLABE_AST_TYPE_MAIN));
        $rows = AstrolabeDAO::getInfoFromAstTable(array(AstrolabeDef::ASTROLABE_SQL_FIELD_AST_LEVEL), $where);
        if (empty($rows)) {
            return 'not_open';
        }
        $cur = intval($rows[0][AstrolabeDef::ASTROLABE_SQL_FIELD_AST_LEVEL]);
        if ($cur == $level || (!$allowLower && $cur > $level)) {
            return 'ok';
        }
        AstrolabeDAO::updateAstTable(array(AstrolabeDef::ASTROLABE_SQL_FIELD_AST_LEVEL => $level,
            AstrolabeDef::ASTROLABE_SQL_FIELD_AST_ALL_EXP => self::astrolabeAllExp($level)), $where);
        // Như Astrolabe::levelUpMain: thuộc tính tinh bàn đổi thì tính lại thông tin chiến đấu.
        EnUser::modifyBattleInfo();
        return 'ok';
    }

    // Mọi dòng t_hero của người chơi (cả tướng ở quán rượu), như các câu UPDATE của trang cũ. Không lọc theo hid nên
    // LocalQueryCache không giữ bản sao thiếu cột.
    private static function heroRows($uid)
    {
        $data = new CData();
        $rows = $data->select(array('hid', 'htid', 'level', 'rebirthNum', 'exp', 'va_hero'))->from('t_hero')
            ->where(array('uid', '=', $uid))->query();
        return is_array($rows) ? $rows : array();
    }

    private static function masterRow(array $rows)
    {
        foreach ($rows as $r) {
            if (HeroUtil::isMasterHero(intval($r['htid']))) {
                return $r;
            }
        }
        return null;
    }

    // Sau khi ghi t_hero qua HeroDao: bỏ bản sao tướng trong phiên và đánh dấu tính lại thông tin chiến đấu
    // (như HeroObj::update khi đổi cột level/rebirthNum).
    private static function afterHeroWrite()
    {
        self::dropSession('hero.arrHeroAttr');
        EnUser::modifyBattleInfo();
    }

    private static function setMainHeroLevel($uid, $level, $allowLower)
    {
        $m = self::masterRow(self::heroRows($uid));
        if ($m === null) {
            return 'not_open';
        }
        $htid = intval($m['htid']);
        self::checkRange('main_hero level', $level, 1, self::mainHeroMaxLevel($htid));
        if (intval($m['level']) == $level || (!$allowLower && intval($m['level']) > $level)) {
            return 'ok';
        }
        // level, exp, all_exp khớp nhau: MasterHeroObj::fixLevel lúc đăng nhập tính lại cấp từ all_exp; nếu all_exp
        // nhỏ hơn cấp thì game ghi FATAL "level degrade" và đóng kết nối.
        HeroDao::update(intval($m['hid']), array('level' => $level, 'exp' => 0,
            'all_exp' => self::mainHeroAllExp($htid, $level), 'upgrade_time' => Util::getTime()));
        self::afterHeroWrite();
        if (RPCContext::getInstance()->getSession('global.level') !== null) {
            RPCContext::getInstance()->setSession('global.level', $level);
        }
        return 'ok';
    }

    private static function setPartnerLevel($uid, $level, $rebirth)
    {
        $rows = self::heroRows($uid);
        $m = self::masterRow($rows);
        if ($m === null) {
            return 'not_open';
        }
        // Đồng đội không vượt cấp tướng chính (HeroObj::getMaxLevel).
        self::checkRange('partner_hero level', $level, 1, min(intval($m['level']), HeroConf::MAX_LEVEL));
        self::checkRange('partner_hero rebirth', $rebirth, 0, HeroConf::MAX_REBIRTH_NUM);
        $changes = self::partnerChanges($rows, $level, $rebirth, Util::getTime());
        foreach ($changes as $hid => $set) {
            HeroDao::update($hid, $set);
        }
        if (!empty($changes)) {
            self::afterHeroWrite();
        }
        return 'ok';
    }

    private static function setShipTechLevel($uid, $level, $allowLower)
    {
        $m = self::masterRow(self::heroRows($uid));
        if ($m === null) {
            return 'not_open';
        }
        // Phòng thuyền không vượt cấp người chơi (SailboatLogic::upgradeCabinLv). Từng phòng/nghiên cứu còn dừng ở cấp tối
        // đa của bảng riêng (shipTargets), để không có cấp nào mà bảng của game không có.
        self::checkRange('ship_tech level', $level, 1, min(intval($m['level']), self::shipTechMaxLevel()));
        // Không dùng SailboatInfo/MyBoat: chưa có thuyền thì chúng tạo thuyền mới.
        $boat = SailboatDao::getBoatInfoByUid($uid, array('va_boat_info'));
        if (empty($boat)) {
            return 'not_open';
        }
        $va = $boat['va_boat_info'];
        $cabins = array();
        if (isset($va['cabin_id_lv']) && is_array($va['cabin_id_lv'])) {
            foreach ($va['cabin_id_lv'] as $id => $cabin) {
                $cabins[$id] = intval($cabin['level']);
            }
        }
        // Nghiên cứu: như updateLevelRoomShipTechnology, chưa có dòng thì bỏ qua (MySciTech sẽ tạo dòng mới).
        $st = SciTechDao::getStInfo($uid);
        $sci = array();
        if ($st !== false && isset($st['va_st_info']['st_id_lv']) && is_array($st['va_st_info']['st_id_lv'])) {
            foreach ($st['va_st_info']['st_id_lv'] as $id => $tech) {
                $sci[$id] = intval($tech['lv']);
            }
        }
        $target = self::shipTargets($cabins, $sci, $level, $allowLower);
        if ($target['cabins'] !== $cabins) {
            foreach ($target['cabins'] as $id => $lv) {
                $va['cabin_id_lv'][$id]['level'] = $lv;
            }
            SailboatDao::updateBoatInfo($uid, array('va_boat_info' => $va));
            self::dropSession('boat.boatInfo');
            EnUser::modifyBattleInfo();
        }
        if ($target['sci'] !== $sci) {
            // Không dùng MySciTech::upSciTechLv: hàm đó ghi cùng một cấp cho mọi nghiên cứu, bỏ qua tối đa riêng.
            // Ghi va_st_info qua SciTechDao như MySciTech::save(), rồi bỏ bản sao sailboat.sci trong phiên.
            $vaSt = $st['va_st_info'];
            foreach ($target['sci'] as $id => $lv) {
                $vaSt['st_id_lv'][$id]['lv'] = $lv;
            }
            SciTechDao::updStInfo($uid, array('va_st_info' => $vaSt));
            self::dropSession('sailboat.sci');
            EnUser::modifyBattleInfo();
        }
        return 'ok';
    }

    /**
     * Mở miễn phí ô túi đồ và ô kho tới $userTotal / $depotTotal ô (tối đa BagConfig::USER_BAG_GRID_NUM /
     * DEPOT_BAG_GRID_NUM), qua Bag::openGridsTo của chính module bag: dùng túi trong phiên (người chơi đang online)
     * hoặc đọc t_bag, ghi bằng Bag::update() (CData qua dataproxy) và cập nhật phiên. Không bao giờ đóng bớt ô.
     * Client đang mở thấy số ô mới sau khi tải lại trang (bagInfo lúc đăng nhập). Xem docs/bag-20-pages.
     */
    public function openBagGrids($uid, $userTotal, $depotTotal)
    {
        $this->guard($uid);
        if (!is_int($userTotal) || !is_int($depotTotal) || $userTotal < 0 || $depotTotal < 0) {
            Logger::warning('vhtadmin.openBagGrids: invalid totals %s %s', var_export($userTotal, true), var_export($depotTotal, true));
            throw new Exception('fake');
        }
        $r = BagManager::getInstance()->getBag()->openGridsTo($userTotal, $depotTotal);
        Logger::info('vhtadmin.openBagGrids: uid %d user %d depot %d', $uid, $r['user'], $r['depot']);
        return 'ok';
    }
}
/* vim: set ts=4 sw=4 sts=4 tw=100 et: */
