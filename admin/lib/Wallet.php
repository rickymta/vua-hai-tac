<?php
require_once dirname(__FILE__) . '/Db.php';
require_once dirname(__FILE__) . '/Cards.php';

/**
 * Số dư xu của portal (cột account.dj, VARCHAR) và sổ portal_ledger, cùng quy ước với portal/www/portal/lib/wallet.php.
 * Người chơi ↔ tài khoản: pirate20002.t_user.pid = account.id.
 */
/** Số dư có thể đã đổi mà sổ không khớp / không biết kết quả: người gọi phải báo "chưa xác nhận". */
class WalletUnconfirmedException extends Exception
{
}

class Wallet
{
    const MAX_AMOUNT = 2000000000;
    const LEDGER_ROWS = 20;
    const NO_ACCOUNT = 'Không có tài khoản portal';
    const NOT_ENOUGH = 'Số dư không đủ';

    // dj NULL (tài khoản cũ) tính là 0.
    const XU_EXPR = 'IFNULL(CAST(dj AS UNSIGNED), 0)';

    /** {account_id, account_name, xu, ledger} của người chơi, hoặc null khi không có nhân vật / tài khoản portal. */
    public static function forUid($uid)
    {
        $st = Db::game()->prepare('SELECT pid FROM t_user WHERE uid = ?');
        $st->execute(array((int)$uid));
        $pid = $st->fetchColumn();
        if ($pid === false || $pid === null) {
            return null;
        }
        return self::forAccount((int)$pid);
    }

    public static function forAccount($accountId)
    {
        $pdo = Cards::db();
        $st = $pdo->prepare('SELECT id, name, ' . self::XU_EXPR . ' AS xu FROM account WHERE id = ?');
        $st->execute(array((int)$accountId));
        $a = $st->fetch();
        if (!$a) {
            return null;
        }
        $st = $pdo->prepare('SELECT id, created_at, kind, amount, balance_after, ref, note FROM portal_ledger
            WHERE account_id = ? ORDER BY id DESC LIMIT ' . self::LEDGER_ROWS);
        $st->execute(array((int)$a['id']));
        $ledger = array();
        foreach ($st->fetchAll() as $r) {
            $ledger[] = array(
                'id' => (int)$r['id'],
                'created_at' => (int)$r['created_at'],
                'kind' => $r['kind'],
                'amount' => (int)$r['amount'],
                'balance_after' => $r['balance_after'] === null ? null : (int)$r['balance_after'],
                'ref' => $r['ref'],
                'note' => $r['note'],
            );
        }
        return array('account_id' => (int)$a['id'], 'account_name' => $a['name'], 'xu' => (int)$a['xu'], 'ledger' => $ledger);
    }

    private static function cut($s, $max)
    {
        return mb_substr((string)$s, 0, $max, 'UTF-8');
    }

    private static function balance(PDO $pdo, $accountId)
    {
        $st = $pdo->prepare('SELECT ' . self::XU_EXPR . ' FROM account WHERE id = ?');
        $st->execute(array((int)$accountId));
        $v = $st->fetchColumn();
        return $v === false ? null : (int)$v;
    }

    // Một câu UPDATE có điều kiện (trừ: chỉ khi đủ số dư). LAST_INSERT_ID(expr) giữ đúng số dư mới của chính câu này
    // (theo kết nối), nên không bị lẫn với thay đổi đồng thời khác. Trả số dòng bị đổi (0 hoặc 1).
    private static function apply(PDO $pdo, $accountId, $amount)
    {
        if ($amount > 0) {
            $st = $pdo->prepare('UPDATE account SET dj = LAST_INSERT_ID(' . self::XU_EXPR . ' + ?) WHERE id = ?');
            $st->bindValue(1, $amount, PDO::PARAM_INT);
            $st->bindValue(2, (int)$accountId, PDO::PARAM_INT);
        } else {
            $st = $pdo->prepare('UPDATE account SET dj = LAST_INSERT_ID(' . self::XU_EXPR . ' - ?) WHERE id = ? AND '
                . self::XU_EXPR . ' >= ?');
            $st->bindValue(1, -$amount, PDO::PARAM_INT);
            $st->bindValue(2, (int)$accountId, PDO::PARAM_INT);
            $st->bindValue(3, -$amount, PDO::PARAM_INT);
        }
        $st->execute();
        return $st->rowCount();
    }

    /**
     * Cộng (amount > 0) hoặc trừ (amount < 0) xu và ghi sổ kind 'admin'.
     * Bảng account là MyISAM (không giao dịch): câu UPDATE có điều kiện là bước nguyên tử; sổ ghi trong giao dịch InnoDB,
     * ghi sổ lỗi thì hoàn lại số dư bằng câu UPDATE ngược.
     * @return array('ok' => bool, 'before' => int|null, 'after' => int|null, 'message' => string)
     */
    public static function add($accountId, $amount, $admin, $note)
    {
        if (!is_int($amount) || $amount === 0) {
            return array('ok' => false, 'before' => null, 'after' => null, 'message' => 'Số xu phải là số nguyên khác 0');
        }
        if (abs($amount) > self::MAX_AMOUNT) {
            return array('ok' => false, 'before' => null, 'after' => null,
                'message' => 'Mỗi lần cộng/trừ tối đa 2.000.000.000 xu');
        }
        $accountId = (int)$accountId;
        $note = trim(is_string($note) ? $note : '');
        $pdo = Cards::db();
        $applied = false;
        $pdo->beginTransaction();
        try {
            if (self::apply($pdo, $accountId, $amount) !== 1) {
                $pdo->rollBack();
                $cur = self::balance($pdo, $accountId);
                return array('ok' => false, 'before' => $cur, 'after' => $cur,
                    'message' => $cur === null ? self::NO_ACCOUNT : self::NOT_ENOUGH);
            }
            $applied = true;
            $after = (int)$pdo->query('SELECT LAST_INSERT_ID()')->fetchColumn();
            $before = $after - $amount;
            $st = $pdo->prepare('INSERT INTO portal_ledger (account_id, created_at, kind, amount, balance_after, ref, note)
                VALUES (?, ?, ?, ?, ?, ?, ?)');
            $st->execute(array($accountId, time(), 'admin', $amount, $after, self::cut('admin:' . $admin, 64),
                self::cut($admin . ':' . ($note === '' ? '' : ' ' . $note), 255)));
            $pdo->commit();
        } catch (Exception $e) {
            try {
                if ($pdo->inTransaction()) {
                    $pdo->rollBack();
                }
            } catch (Exception $e3) {
            }
            if (!$applied) {
                // Chưa biết câu UPDATE đã áp dụng hay chưa (vd. mất phản hồi): không được coi là lỗi thường.
                error_log('admin: Wallet::add không rõ kết quả UPDATE ' . $amount . ' xu cho tài khoản ' . $accountId);
                throw new WalletUnconfirmedException($e->getMessage());
            }
            // Số dư đã đổi nhưng sổ chưa ghi: hoàn lại để số dư khớp sổ.
            $reverted = false;
            try {
                $reverted = (self::apply($pdo, $accountId, -$amount) === 1);
            } catch (Exception $e2) {
            }
            if (!$reverted) {
                error_log('admin: Wallet::add không hoàn lại được ' . $amount . ' xu cho tài khoản ' . $accountId . ': ledger missing');
                throw new WalletUnconfirmedException($e->getMessage());
            }
            throw $e;
        }
        return array('ok' => true, 'before' => $before, 'after' => $after,
            'message' => 'Xu (portal): ' . number_format($before, 0, ',', '.') . ' → ' . number_format($after, 0, ',', '.'));
    }
}
