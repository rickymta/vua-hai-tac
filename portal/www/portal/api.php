<?php
/**
 * Portal JSON API: /portal/api.php?a=<action>. Every POST carries the CSRF token from "me"
 * in the X-CSRF header.
 */
require_once dirname(__FILE__) . '/lib/wallet.php';

PortalSession::start();
$a = isset($_GET['a']) ? $_GET['a'] : '';

try {
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $token = isset($_SERVER['HTTP_X_CSRF']) ? $_SERVER['HTTP_X_CSRF'] : '';
        if (!portal_equals($token, PortalSession::csrf())) {
            portal_fail('Phiên làm việc đã hết hạn, hãy tải lại trang.', 403);
        }
        $in = json_decode(file_get_contents('php://input'), true);
        if (!is_array($in)) {
            $in = array();
        }
    } elseif ($a !== 'me' && $a !== 'history') {
        portal_fail('Sai phương thức.', 405);
    }

    switch ($a) {
        case 'me':
            portal_json(portal_me());

        case 'login':
            $name = trim((string)@$in['name']);
            $pass = (string)@$in['password'];
            $row = PortalDb::one('SELECT id, name, password FROM account WHERE name = ?', array($name));
            if (!$row || !PortalAccount::check($pass, $row['password'])) {
                portal_fail('Sai tên tài khoản hoặc mật khẩu.');
            }
            if (PortalAccount::needsRehash($row['password'])) {
                PortalDb::run('UPDATE account SET password = ? WHERE id = ?', array(PortalAccount::hash($pass), $row['id']));
            }
            PortalDb::run('UPDATE account SET logintime = ?, loginip = ? WHERE id = ?',
                array(date('Y-m-d H:i:s'), portal_ip(), $row['id']));
            PortalSession::signIn($row['name']);
            portal_json(portal_me());

        case 'register':
            $name = trim((string)@$in['name']);
            $pass = (string)@$in['password'];
            $code = (string)@$in['scode'];
            if (!PortalAccount::validName($name)) {
                portal_fail('Tên tài khoản dài 4–20 ký tự, chỉ gồm chữ không dấu, số và dấu gạch dưới.');
            }
            if (strlen($pass) < 6) {
                portal_fail('Mật khẩu phải có ít nhất 6 ký tự.');
            }
            if (strlen($code) < 6) {
                portal_fail('Mã bảo mật phải có ít nhất 6 ký tự (dùng khi quên mật khẩu).');
            }
            if (PortalDb::one('SELECT id FROM account WHERE name = ?', array($name))) {
                portal_fail('Tên tài khoản đã có người dùng.');
            }
            $now = date('Y-m-d H:i:s');
            PortalDb::run('INSERT INTO account (name, password, Scode, createtime, logintime, createip, loginip, dj)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
                array($name, PortalAccount::hash($pass), PortalAccount::hash($code), $now, $now, portal_ip(), portal_ip(),
                    (string)PortalConfig::REGISTER_BONUS));
            if (PortalConfig::REGISTER_BONUS > 0) {
                $id = PortalDb::pdo()->lastInsertId();
                PortalAccount::ledger($id, 'bonus', PortalConfig::REGISTER_BONUS, null, 'Quà đăng ký');
            }
            PortalSession::signIn($name);
            portal_json(portal_me());

        case 'recover':
            $name = trim((string)@$in['name']);
            $code = (string)@$in['scode'];
            $pass = (string)@$in['password'];
            if (strlen($pass) < 6) {
                portal_fail('Mật khẩu mới phải có ít nhất 6 ký tự.');
            }
            $row = PortalDb::one('SELECT id, Scode FROM account WHERE name = ?', array($name));
            if (!$row || !PortalAccount::check($code, $row['Scode'])) {
                portal_fail('Sai tên tài khoản hoặc mã bảo mật.');
            }
            PortalDb::run('UPDATE account SET password = ?, Scode = ? WHERE id = ?',
                array(PortalAccount::hash($pass), PortalAccount::hash($code), $row['id']));
            portal_json(array('ok' => true, 'message' => 'Đã đặt lại mật khẩu. Hãy đăng nhập bằng mật khẩu mới.'));

        case 'logout':
            PortalSession::signOut();
            portal_json(portal_me()); // kèm token CSRF mới để đăng nhập lại ngay không cần tải trang
    }

    // Everything below needs a signed-in account.
    $acc = PortalSession::account();
    if (!$acc) {
        portal_fail('Bạn chưa đăng nhập.', 401);
    }

    switch ($a) {
        case 'password':
            $old = (string)@$in['old'];
            $new = (string)@$in['password'];
            $row = PortalDb::one('SELECT password FROM account WHERE id = ?', array($acc['id']));
            if (!PortalAccount::check($old, $row['password'])) {
                portal_fail('Mật khẩu hiện tại không đúng.');
            }
            if (strlen($new) < 6) {
                portal_fail('Mật khẩu mới phải có ít nhất 6 ký tự.');
            }
            PortalDb::run('UPDATE account SET password = ? WHERE id = ?', array(PortalAccount::hash($new), $acc['id']));
            portal_json(array('ok' => true, 'message' => 'Đã đổi mật khẩu.'));

        case 'redeem':
            list($ok, $msg) = PortalCards::redeem($acc, @$in['code']);
            if (!$ok) {
                portal_fail($msg);
            }
            portal_json(array_merge(portal_me(), array('message' => $msg)));

        case 'transfer':
            list($ok, $msg) = PortalTransfer::toGame($acc, @$in['xu']);
            if (!$ok) {
                portal_fail($msg);
            }
            portal_json(array_merge(portal_me(), array('message' => $msg)));

        case 'history':
            $rows = PortalDb::all('SELECT kind, amount, balance_after, note, created_at FROM portal_ledger
                WHERE account_id = ? ORDER BY id DESC LIMIT 20', array($acc['id']));
            foreach ($rows as &$r) {
                $r['amount'] = (int)$r['amount'];
                $r['balance_after'] = $r['balance_after'] === null ? null : (int)$r['balance_after'];
                $r['created_at'] = (int)$r['created_at'];
            }
            unset($r);
            portal_json(array('ok' => true, 'items' => $rows));
    }
    portal_fail('Không có thao tác này.', 404);
} catch (Exception $e) {
    error_log('portal api ' . $a . ': ' . $e->getMessage());
    portal_fail('Máy chủ đang bận, thử lại sau.', 500);
}

function portal_me()
{
    $acc = PortalSession::account();
    $out = array('ok' => true, 'csrf' => PortalSession::csrf(), 'goldPerXu' => PortalConfig::GOLD_PER_XU,
        'maxTransferXu' => (int)floor(PortalConfig::MAX_TRANSFER_GOLD / PortalConfig::GOLD_PER_XU), 'account' => null);
    if ($acc) {
        $char = PortalAccount::character($acc['id']);
        $out['account'] = array(
            'id' => (int)$acc['id'],
            'name' => $acc['name'],
            'xu' => PortalAccount::xu($acc),
            'character' => $char ? array('name' => $char['uname'], 'level' => (int)$char['level'],
                'gold' => (float)$char['gold_num']) : null,
        );
    }
    return $out;
}
