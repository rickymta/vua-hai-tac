<?php
require_once dirname(__FILE__) . '/Config.php';
require_once dirname(__FILE__) . '/Rpcfw.php';
require_once dirname(__FILE__) . '/Catalog.php';

// Lỗi khi gửi dở: một phần thư đã gửi xong.
class MailSendException extends Exception
{
    public $mails = 0;
    public $itemIds = array();
}

// Đường ghi 2: tạo vật phẩm bằng ItemManager và gửi thư hệ thống bằng MailLogic (chạy trong tiến trình admin).
class MailSender
{
    const MAX_IDS = 50;
    const PER_MAIL = 5;
    const DEFAULT_SUBJECT = 'Quà từ quản trị viên';
    const MAX_SUBJECT = 32;
    const MAX_CONTENT = 512;

    public static function stackable($tpl)
    {
        Rpcfw::boot();
        return max(1, (int)ItemAttr::getItemAttr((int)$tpl, ItemDef::ITEM_ATTR_NAME_STACKABLE));
    }

    // Kiểm tra và chuẩn hoá; trả mảng tpl => qty. Ném Exception (tiếng Việt) nếu sai.
    public static function validate($subject, $content, array $items)
    {
        if (mb_strlen($subject, 'UTF-8') > self::MAX_SUBJECT) {
            throw new Exception('Tiêu đề tối đa ' . self::MAX_SUBJECT . ' ký tự');
        }
        if (mb_strlen($content, 'UTF-8') > self::MAX_CONTENT) {
            throw new Exception('Nội dung tối đa ' . self::MAX_CONTENT . ' ký tự');
        }
        if (count($items) === 0) {
            throw new Exception('Chưa chọn vật phẩm nào');
        }
        $total = 0;
        $clean = array();
        foreach ($items as $tpl => $qty) {
            if (!is_int($tpl) && !(is_string($tpl) && ctype_digit($tpl))) {
                throw new Exception('Mã vật phẩm không hợp lệ');
            }
            $tpl = (int)$tpl;
            if (Catalog::itemName($tpl) === null) {
                throw new Exception('Vật phẩm không có trong danh mục (mã ' . $tpl . ')');
            }
            if (!is_int($qty) || $qty < 1) {
                throw new Exception('Số lượng vật phẩm ' . $tpl . ' phải là số nguyên từ 1');
            }
            $total += (int)ceil($qty / self::stackable($tpl));
            if ($total > self::MAX_IDS) {
                throw new Exception('Quá ' . self::MAX_IDS . ' vật phẩm trong một lần gửi');
            }
            $clean[$tpl] = $qty;
        }
        return $clean;
    }

    // Thời trang (nhóm dress, loại ITEM_FASHION_DRESS): ItemManager::addItem gọi DressLogic::addDressRoom, hàm này
    // dùng uid của phiên người chơi; trong tiến trình admin uid = 0 nên ném lỗi. Thư có thời trang phải tạo trong
    // luồng người chơi (VhtAdmin::sendItems, đường ghi 3).
    public static function hasDress(array $items)
    {
        static $dress = null;
        if ($dress === null) {
            $dress = array();
            foreach (Catalog::items() as $it) {
                if (isset($it['cat']) && $it['cat'] === 'dress') {
                    $dress[(int)$it['id']] = true;
                }
            }
        }
        foreach ($items as $tpl => $qty) {
            if (isset($dress[(int)$tpl])) {
                return true;
            }
        }
        return false;
    }

    // Số thư sẽ gửi cho $items (đã validate): ceil(số vật phẩm / PER_MAIL).
    public static function mailCount(array $items)
    {
        $ids = 0;
        foreach ($items as $tpl => $qty) {
            $ids += (int)ceil($qty / self::stackable($tpl));
        }
        return (int)ceil($ids / self::PER_MAIL);
    }

    // $items: template_id => qty. Trả array('mails' => int, 'item_ids' => int[]).
    public static function send($uid, $subject, $content, array $items)
    {
        $uid = (int)$uid;
        $subject = trim((string)$subject);
        if ($subject === '') {
            $subject = self::DEFAULT_SUBJECT;
        }
        $content = (string)$content;
        $items = self::validate($subject, $content, $items);
        Rpcfw::boot();

        $ids = array();
        foreach ($items as $tpl => $qty) {
            $ids = array_merge($ids, ItemManager::getInstance()->addItem($tpl, $qty));
        }
        ItemManager::getInstance()->update();

        $mails = 0;
        foreach (array_chunk($ids, self::PER_MAIL) as $chunk) {
            $mid = MailLogic::sendSysItemMail($uid, MailConf::DEFAULT_TEMPLATE_ID, $subject, $content, $chunk);
            if ($mid === false || $mid === null) {
                $e = new MailSendException('Gửi thư thất bại sau khi đã gửi ' . $mails . ' thư (đã tạo ' . count($ids) . ' vật phẩm)');
                $e->mails = $mails;
                $e->itemIds = $ids;
                throw $e;
            }
            $mails++;
        }
        return array('mails' => $mails, 'item_ids' => $ids);
    }
}
