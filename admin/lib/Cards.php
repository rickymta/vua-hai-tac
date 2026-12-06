<?php
require_once dirname(__FILE__) . '/Db.php';

// Lỗi dữ liệu đầu vào (thông báo tiếng Việt, API trả 422).
class CardsInvalid extends Exception
{
}

/**
 * Thẻ nạp xu của portal (bảng portal_card trong DB t9-rxhzw-web, dùng chung với portal/www/portal/lib/wallet.php).
 * Mã thẻ là bí mật: không bao giờ đưa mã vào admin_log, error_log hay thông báo lỗi.
 */
class Cards
{
    const ALPHABET = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    const CODE_LEN = 16;
    const MAX_VALUE = 2000000000;
    const MAX_QTY = 500;
    const MAX_NOTE = 255;
    const MAX_BATCH = 32;
    const CODE_RETRIES = 5;

    // CHỈ DÙNG TRONG TEST: hàm trả mã (chuỗi) để dùng thay mã ngẫu nhiên, hoặc null để sinh ngẫu nhiên. Luôn null khi chạy thật.
    public static $codeSource = null;

    private static $ready = false;

    // DDL chép nguyên văn từ spec portal (mục "Bảng mới"); bảng có sẵn thì không làm gì.
    public static function ensureTables()
    {
        $pdo = Db::t9();
        $pdo->exec('CREATE TABLE IF NOT EXISTS portal_card (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code CHAR(16) NOT NULL,
  value INT UNSIGNED NOT NULL,
  batch VARCHAR(32) NULL,
  note VARCHAR(255) NULL,
  created_at INT UNSIGNED NOT NULL,
  created_by VARCHAR(32) NOT NULL,
  disabled TINYINT(1) NOT NULL DEFAULT 0,
  used_at INT UNSIGNED NULL,
  used_by INT UNSIGNED NULL,
  used_name VARCHAR(64) NULL,
  UNIQUE KEY uk_code (code),
  KEY idx_batch (batch),
  KEY idx_used_by (used_by)
) ENGINE=InnoDB DEFAULT CHARSET=utf8');
        $pdo->exec('CREATE TABLE IF NOT EXISTS portal_ledger (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  account_id INT UNSIGNED NOT NULL,
  created_at INT UNSIGNED NOT NULL,
  kind VARCHAR(16) NOT NULL,
  amount BIGINT NOT NULL,
  balance_after BIGINT NULL,
  ref VARCHAR(64) NULL,
  note VARCHAR(255) NULL,
  KEY idx_account (account_id, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8');
        self::$ready = true;
    }

    // PDO tới t9-rxhzw-web, bảng chắc chắn đã có. Gọi trước beginTransaction (CREATE TABLE tự commit).
    public static function db()
    {
        if (!self::$ready) {
            self::ensureTables();
        }
        return Db::t9();
    }

    // Số nguyên (kiểu int của JSON, hoặc chuỗi chữ số có thể có dấu trừ) hoặc null.
    public static function intOrNull($v)
    {
        if (is_int($v)) {
            return $v;
        }
        if (is_string($v) && preg_match('/^-?[0-9]{1,12}$/', trim($v))) {
            return (int)trim($v);
        }
        return null;
    }

    // 16 ký tự từ bảng 32 chữ: mỗi byte ngẫu nhiên lấy 5 bit thấp (byte & 31), không lệch.
    public static function newCode()
    {
        if (self::$codeSource !== null) {
            $c = call_user_func(self::$codeSource);
            if (is_string($c)) {
                return $c;
            }
        }
        $strong = false;
        $bytes = openssl_random_pseudo_bytes(self::CODE_LEN, $strong);
        if ($bytes === false || strlen($bytes) !== self::CODE_LEN || !$strong) {
            throw new Exception('Không sinh được số ngẫu nhiên an toàn');
        }
        $code = '';
        for ($i = 0; $i < self::CODE_LEN; $i++) {
            $code .= substr(self::ALPHABET, ord($bytes[$i]) & 31, 1);
        }
        return $code;
    }

    public static function format($code)
    {
        return implode('-', str_split((string)$code, 4));
    }

    private static function newBatchName()
    {
        $strong = false;
        $b = openssl_random_pseudo_bytes(2, $strong);
        if ($b === false || strlen($b) !== 2) {
            throw new Exception('Không sinh được số ngẫu nhiên an toàn');
        }
        return date('Ymd-His') . '-' . bin2hex($b);
    }

    private static function validateBatch($value, $qty, $note)
    {
        if (!is_int($value) || $value < 1 || $value > self::MAX_VALUE) {
            throw new CardsInvalid('Mệnh giá phải là số nguyên từ 1 đến 2.000.000.000 xu');
        }
        if (!is_int($qty) || $qty < 1 || $qty > self::MAX_QTY) {
            throw new CardsInvalid('Số lượng phải là số nguyên từ 1 đến ' . self::MAX_QTY);
        }
        if (!is_string($note)) {
            throw new CardsInvalid('Ghi chú phải là chuỗi');
        }
        if (mb_strlen($note, 'UTF-8') > self::MAX_NOTE) {
            throw new CardsInvalid('Ghi chú tối đa ' . self::MAX_NOTE . ' ký tự');
        }
    }

    /**
     * Tạo một lô thẻ trong một giao dịch. Mã trùng uk_code thì sinh lại mã đó (tối đa CODE_RETRIES lần), không hỏng cả lô.
     * @return array('batch' => string, 'ids' => int[], 'codes' => string[] (đã format))
     */
    public static function createBatch($value, $qty, $note, $admin)
    {
        $note = is_string($note) ? trim($note) : $note;
        self::validateBatch($value, $qty, $note);
        $pdo = self::db();
        $batch = self::newBatchName();
        $chk = $pdo->prepare('SELECT 1 FROM portal_card WHERE batch = ? LIMIT 1');
        for ($i = 0; $i < 5; $i++) {
            $chk->execute(array($batch));
            if ($chk->fetchColumn() === false) {
                break;
            }
            $batch = self::newBatchName();
        }
        $now = time();
        $ids = array();
        $codes = array();
        $pdo->beginTransaction();
        try {
            $st = $pdo->prepare('INSERT INTO portal_card (code, value, batch, note, created_at, created_by)
                VALUES (?, ?, ?, ?, ?, ?)');
            for ($n = 0; $n < $qty; $n++) {
                for ($try = 1; ; $try++) {
                    $code = self::newCode();
                    try {
                        $st->execute(array($code, $value, $batch, $note === '' ? null : $note, $now, (string)$admin));
                        break;
                    } catch (PDOException $e) {
                        // Không dùng $e->getMessage(): thông báo trùng khoá có chứa mã thẻ.
                        $info = is_array($e->errorInfo) ? $e->errorInfo : $st->errorInfo();
                        $errno = isset($info[1]) ? (int)$info[1] : 0;
                        if ($errno === 1062 && $try < self::CODE_RETRIES) {
                            continue;
                        }
                        throw new Exception('Không tạo được thẻ (lỗi CSDL ' . $errno . ')');
                    }
                }
                $ids[] = (int)$pdo->lastInsertId();
                $codes[] = self::format($code);
            }
            $pdo->commit();
        } catch (Exception $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            if ($e instanceof PDOException) {
                // Lỗi CSDL khác (ngoài vòng chèn): giữ mã lỗi, bỏ thông báo gốc.
                throw new Exception('Không tạo được thẻ (lỗi CSDL ' . $e->getCode() . ')');
            }
            throw $e;
        }
        return array('batch' => $batch, 'ids' => $ids, 'codes' => $codes);
    }

    private static function status(array $r)
    {
        if ($r['used_at'] !== null) {
            return 'used';
        }
        return (int)$r['disabled'] ? 'disabled' : 'unused';
    }

    public static function statusLabel($status)
    {
        $l = array('unused' => 'Chưa dùng', 'used' => 'Đã dùng', 'disabled' => 'Đã khoá');
        return $l[$status];
    }

    // Điều kiện WHERE (chỉ tham số gắn kết) cho bộ lọc batch/status.
    private static function where(array $f, array &$args)
    {
        $w = array();
        if (isset($f['batch']) && $f['batch'] !== '' && $f['batch'] !== null) {
            $w[] = 'batch = ?';
            $args[] = (string)$f['batch'];
        }
        $status = isset($f['status']) ? (string)$f['status'] : '';
        if ($status === 'unused') {
            $w[] = 'used_at IS NULL AND disabled = 0';
        } else if ($status === 'used') {
            $w[] = 'used_at IS NOT NULL';
        } else if ($status === 'disabled') {
            $w[] = 'used_at IS NULL AND disabled <> 0';
        } else if ($status !== '') {
            throw new CardsInvalid('Trạng thái phải là unused, used hoặc disabled');
        }
        return $w ? ' WHERE ' . implode(' AND ', $w) : '';
    }

    private static function row(array $r)
    {
        return array(
            'id' => (int)$r['id'],
            'code' => self::format($r['code']),
            'value' => (int)$r['value'],
            'batch' => $r['batch'],
            'note' => $r['note'],
            'created_at' => (int)$r['created_at'],
            'created_by' => $r['created_by'],
            'disabled' => (int)$r['disabled'],
            'used_at' => $r['used_at'] === null ? null : (int)$r['used_at'],
            'used_by' => $r['used_by'] === null ? null : (int)$r['used_by'],
            'used_name' => $r['used_name'],
            'status' => self::status($r),
        );
    }

    public static function search(array $filter, $page, $perPage)
    {
        $args = array();
        $w = self::where($filter, $args);
        $pdo = self::db();
        $st = $pdo->prepare('SELECT COUNT(*) FROM portal_card' . $w);
        $st->execute($args);
        $total = (int)$st->fetchColumn();
        $perPage = max(1, min(self::MAX_QTY, (int)$perPage));
        $offset = (max(1, (int)$page) - 1) * $perPage;
        // LIMIT/OFFSET là số nguyên đã ép kiểu.
        $st = $pdo->prepare('SELECT id, code, value, batch, note, created_at, created_by, disabled, used_at, used_by, used_name
            FROM portal_card' . $w . ' ORDER BY id DESC LIMIT ' . $perPage . ' OFFSET ' . $offset);
        $st->execute($args);
        $rows = array();
        foreach ($st->fetchAll() as $r) {
            $rows[] = self::row($r);
        }
        return array('rows' => $rows, 'total' => $total);
    }

    // Thông tin thẻ để kiểm tra/ghi nhật ký (không có mã), hoặc null.
    public static function find($id)
    {
        $st = self::db()->prepare('SELECT id, value, batch, disabled, used_at FROM portal_card WHERE id = ?');
        $st->execute(array((int)$id));
        $r = $st->fetch();
        return $r ? array('id' => (int)$r['id'], 'value' => (int)$r['value'], 'batch' => $r['batch']) : null;
    }

    // Khoá thẻ chưa dùng. Cùng điều kiện với câu nhận thẻ của portal nên chỉ một bên thắng (khoá dòng InnoDB).
    public static function disable($id)
    {
        $st = self::db()->prepare('UPDATE portal_card SET disabled=1 WHERE id=? AND used_at IS NULL AND disabled=0');
        $st->execute(array((int)$id));
        return $st->rowCount() === 1;
    }

    public static function batches()
    {
        $st = self::db()->query('SELECT batch, MAX(value) AS value, COUNT(*) AS total,
                SUM(used_at IS NOT NULL) AS used, SUM(used_at IS NULL AND disabled <> 0) AS disabled,
                MIN(created_at) AS created_at
            FROM portal_card GROUP BY batch ORDER BY MIN(created_at) DESC, batch DESC LIMIT 500');
        $out = array();
        foreach ($st->fetchAll() as $r) {
            $out[] = array('batch' => $r['batch'], 'value' => (int)$r['value'], 'total' => (int)$r['total'],
                'used' => (int)$r['used'], 'disabled' => (int)$r['disabled'], 'created_at' => (int)$r['created_at']);
        }
        return $out;
    }

    /**
     * Một dòng CSV theo RFC 4180 (kết thúc CRLF). Cột có chỉ số trong $guard (chữ người dùng nhập) được chặn công thức:
     * bắt đầu bằng = + - @ (hoặc tab/CR) thì thêm dấu nháy đơn phía trước.
     */
    public static function csvLine(array $fields, array $guard)
    {
        $out = array();
        foreach (array_values($fields) as $i => $v) {
            $v = (string)$v;
            if (in_array($i, $guard, true) && $v !== '' && strpos("=+-@\t\r", $v[0]) !== false) {
                $v = "'" . $v;
            }
            if (strpbrk($v, ",\"\r\n") !== false) {
                $v = '"' . str_replace('"', '""', $v) . '"';
            }
            $out[] = $v;
        }
        return implode(',', $out) . "\r\n";
    }

    /** CSV (UTF-8 có BOM) của một lô. @return array('csv' => string, 'count' => int) */
    public static function exportCsv($batch)
    {
        $st = self::db()->prepare('SELECT id, code, value, batch, note, created_at, created_by, disabled, used_at, used_by, used_name
            FROM portal_card WHERE batch = ? ORDER BY id');
        $st->execute(array((string)$batch));
        $csv = "\xEF\xBB\xBF" . self::csvLine(array('ma', 'menh_gia', 'trang_thai', 'lo', 'ghi_chu', 'nguoi_dung', 'thoi_gian_dung'), array());
        $n = 0;
        foreach ($st->fetchAll() as $r) {
            $row = self::row($r);
            $csv .= self::csvLine(array(
                $row['code'],
                $row['value'],
                self::statusLabel($row['status']),
                $row['batch'],
                $row['note'],
                $row['used_name'],
                $row['used_at'] === null ? '' : date('Y-m-d H:i:s', $row['used_at']),
            ), array(3, 4, 5));
            $n++;
        }
        return array('csv' => $csv, 'count' => $n);
    }
}
