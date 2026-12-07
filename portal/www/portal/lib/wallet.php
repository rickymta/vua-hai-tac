<?php
/**
 * Portal: accounts, card codes and transfers into the game.
 */
require_once dirname(__FILE__) . '/bootstrap.php';

class PortalAccount
{
    public static function validName($name)
    {
        return (bool)preg_match('/^[A-Za-z0-9_]{4,20}$/', $name);
    }

    /** Checks a password (or security code) against a stored value: a hash, or the old plain text. */
    public static function check($plain, $stored)
    {
        $stored = (string)$stored;
        if ($stored === '') {
            return false;
        }
        if (strpos($stored, '$2y$') === 0) {
            return password_verify($plain, $stored);
        }
        return portal_equals($plain, $stored);
    }

    public static function needsRehash($stored)
    {
        return strpos((string)$stored, '$2y$') !== 0;
    }

    public static function hash($plain)
    {
        return password_hash($plain, PASSWORD_BCRYPT);
    }

    public static function xu($account)
    {
        return (int)$account['dj']; // NULL (old accounts) reads as 0
    }

    /** The account's character in the game (pid = account.id), or null. */
    public static function character($accountId)
    {
        $db = PortalConfig::GAME_DB;
        return PortalDb::one("SELECT u.uid, u.uname, u.gold_num, h.level
            FROM `$db`.t_user u LEFT JOIN `$db`.t_hero h ON h.hid = u.master_hid
            WHERE u.pid = ? ORDER BY u.uid DESC LIMIT 1", array($accountId));
    }

    public static function ledger($accountId, $kind, $amount, $ref, $note)
    {
        $row = PortalDb::one('SELECT IFNULL(CAST(dj AS UNSIGNED), 0) AS xu FROM account WHERE id = ?', array($accountId));
        PortalDb::run('INSERT INTO portal_ledger (account_id, created_at, kind, amount, balance_after, ref, note)
            VALUES (?, ?, ?, ?, ?, ?, ?)',
            array($accountId, time(), $kind, $amount, $row ? $row['xu'] : null, $ref, $note));
    }

    /** Adds (or with a negative amount, takes) xu; taking fails when the balance is short. */
    public static function addXu($accountId, $amount)
    {
        if ($amount >= 0) {
            return PortalDb::run('UPDATE account SET dj = IFNULL(CAST(dj AS UNSIGNED), 0) + ? WHERE id = ?',
                array($amount, $accountId)) === 1;
        }
        return PortalDb::run('UPDATE account SET dj = IFNULL(CAST(dj AS UNSIGNED), 0) - ? WHERE id = ? AND IFNULL(CAST(dj AS UNSIGNED), 0) >= ?',
            array(-$amount, $accountId, -$amount)) === 1;
    }
}

class PortalCards
{
    const ALPHABET = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

    /** "abcd-efgh ..." -> "ABCDEFGH...", or null when it cannot be a card code. */
    public static function normalize($code)
    {
        $c = strtoupper(preg_replace('/[^A-Za-z0-9]/', '', (string)$code));
        if (strlen($c) !== 16 || strspn($c, self::ALPHABET) !== 16) {
            return null;
        }
        return $c;
    }

    public static function format($code)
    {
        return implode('-', str_split($code, 4));
    }

    /** Wrong codes are counted per session; too many in a short time locks redeeming for a while. */
    public static function lockedFor()
    {
        $f = isset($_SESSION['card_fails']) ? $_SESSION['card_fails'] : array();
        $now = time();
        $f = array_values(array_filter($f, function ($t) use ($now) {
            return $t > $now - PortalConfig::LOCK_WINDOW;
        }));
        $_SESSION['card_fails'] = $f;
        if (count($f) >= PortalConfig::MAX_CARD_FAILS) {
            return max(1, $f[0] + PortalConfig::LOCK_WINDOW - $now);
        }
        return 0;
    }

    public static function fail()
    {
        $_SESSION['card_fails'][] = time();
    }

    /** @return array(ok, message, value) */
    public static function redeem($account, $input)
    {
        $wait = self::lockedFor();
        if ($wait) {
            return array(false, 'Bạn nhập sai mã quá nhiều lần. Thử lại sau ' . ceil($wait / 60) . ' phút.', 0);
        }
        $code = self::normalize($input);
        if ($code === null) {
            self::fail();
            return array(false, 'Mã thẻ gồm 16 ký tự, dạng XXXX-XXXX-XXXX-XXXX.', 0);
        }
        $claimed = PortalDb::run('UPDATE portal_card SET used_at = ?, used_by = ?, used_name = ?
            WHERE code = ? AND used_at IS NULL AND disabled = 0',
            array(time(), $account['id'], $account['name'], $code));
        $card = PortalDb::one('SELECT id, value, used_by, disabled FROM portal_card WHERE code = ?', array($code));
        if ($claimed !== 1) {
            self::fail();
            if (!$card) {
                return array(false, 'Mã thẻ không đúng.', 0);
            }
            if ($card['disabled']) {
                return array(false, 'Thẻ này đã bị khoá.', 0);
            }
            return array(false, 'Thẻ này đã được dùng.', 0);
        }
        $value = (int)$card['value'];
        if (!PortalAccount::addXu($account['id'], $value)) {
            // Xu not added: give the card back so it can be used again.
            PortalDb::run('UPDATE portal_card SET used_by = NULL, used_at = NULL, used_name = NULL WHERE id = ?', array($card['id']));
            error_log('portal redeem: addXu failed for account ' . $account['id'] . ', card ' . $card['id'] . ' released');
            return array(false, 'Máy chủ đang bận, thẻ chưa bị trừ. Thử lại sau.', 0);
        }
        PortalAccount::ledger($account['id'], 'card', $value, 'card:' . $card['id'], self::format($code));
        return array(true, 'Nạp thành công ' . number_format($value, 0, ',', '.') . ' xu.', $value);
    }
}

class PortalTransfer
{
    /** @return array(ok, message) */
    public static function toGame($account, $xu)
    {
        $xu = (int)$xu;
        if ($xu < 1) {
            return array(false, 'Số xu phải lớn hơn 0.');
        }
        $gold = $xu * PortalConfig::GOLD_PER_XU;
        if ($gold > PortalConfig::MAX_TRANSFER_GOLD) {
            $max = floor(PortalConfig::MAX_TRANSFER_GOLD / PortalConfig::GOLD_PER_XU);
            return array(false, 'Mỗi lần chuyển tối đa ' . number_format($max, 0, ',', '.') . ' xu.');
        }
        $char = PortalAccount::character($account['id']);
        if (!$char) {
            return array(false, 'Tài khoản chưa có nhân vật. Hãy vào game tạo nhân vật trước.');
        }
        if ((float)$char['gold_num'] + $gold > PortalConfig::MAX_GOLD) {
            $room = max(0, floor((PortalConfig::MAX_GOLD - (float)$char['gold_num']) / PortalConfig::GOLD_PER_XU));
            return array(false, 'Vàng của một nhân vật tối đa ' . number_format(PortalConfig::MAX_GOLD, 0, ',', '.')
                . '. Nhân vật đang có ' . number_format((float)$char['gold_num'], 0, ',', '.') . ' vàng, chỉ chuyển thêm được '
                . number_format($room, 0, ',', '.') . ' xu.');
        }
        if (!PortalAccount::addXu($account['id'], -$xu)) {
            return array(false, 'Số dư xu không đủ.');
        }
        $c = PortalConfig::get();
        $url = $c['recharge'] . 'hzw_recharge.php?uid=' . rawurlencode($account['id']) . '&gold=' . $gold;
        $ctx = stream_context_create(array('http' => array('timeout' => 20)));
        $res = @file_get_contents($url, false, $ctx);
        if ($res === false || strpos($res, 'ok') === false) {
            PortalAccount::addXu($account['id'], $xu);
            return array(false, 'Máy chủ game chưa nhận được, xu đã được hoàn lại. Thử lại sau.');
        }
        PortalAccount::ledger($account['id'], 'transfer', -$xu, 'uid:' . $char['uid'],
            number_format($gold, 0, ',', '.') . ' vàng cho ' . $char['uname']);
        return array(true, 'Đã chuyển ' . number_format($gold, 0, ',', '.') . ' vàng vào nhân vật ' . $char['uname'] . '.');
    }
}
