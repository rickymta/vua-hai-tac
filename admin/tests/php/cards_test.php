<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Db.php';
require_once dirname(__FILE__) . '/../../lib/Cards.php';
require_once dirname(__FILE__) . '/../../lib/Wallet.php';

// Tài khoản admin giả dùng làm created_by / tên trong sổ: chỉ dọn những gì mang tên này.
define('T_CARDS_ADMIN', 't_test_cardsphp');
define('T_PORTAL_ACCOUNT', 'tportal1');

function t_cards_cleanup()
{
    $st = Db::t9()->prepare('DELETE FROM portal_card WHERE created_by = ?');
    $st->execute(array(T_CARDS_ADMIN));
    $st = Db::t9()->prepare("DELETE FROM portal_ledger WHERE kind = 'admin' AND note LIKE ?");
    $st->execute(array(T_CARDS_ADMIN . ':%'));
}

function t_account($name)
{
    $st = Db::t9()->prepare('SELECT id, dj FROM account WHERE name = ?');
    $st->execute(array($name));
    $r = $st->fetch();
    t_assert_true($r !== false, 'có tài khoản thử ' . $name);
    return $r;
}

function t_ledger_count($accountId)
{
    $st = Db::t9()->prepare("SELECT COUNT(*) FROM portal_ledger WHERE account_id = ? AND kind = 'admin' AND note LIKE ?");
    $st->execute(array($accountId, T_CARDS_ADMIN . ':%'));
    return (int)$st->fetchColumn();
}

function t_rejects($fn, $msg)
{
    try {
        call_user_func($fn);
    } catch (CardsInvalid $e) {
        return $e->getMessage();
    }
    throw new Exception($msg . ': không bị từ chối');
}

function test_new_code_alphabet_and_unique()
{
    $seen = array();
    for ($i = 0; $i < 1000; $i++) {
        $c = Cards::newCode();
        t_assert_eq(16, strlen($c), 'mã dài 16');
        t_assert_eq(16, strspn($c, Cards::ALPHABET), 'mã chỉ gồm chữ trong bảng: ' . $c);
        $seen[$c] = true;
    }
    t_assert_eq(1000, count($seen), '1000 mã không trùng');
    t_assert_eq(32, strlen(Cards::ALPHABET), 'bảng 32 chữ');
    t_assert_eq('ABCD-EFGH-JKLM-NPQR', Cards::format('ABCDEFGHJKLMNPQR'), 'format');
}

function test_create_batch()
{
    t_cards_cleanup();
    t_finally(function () {
        $r = Cards::createBatch(1, 3, 'Ghi chú, "thử"', T_CARDS_ADMIN);
        t_assert_eq(3, count($r['ids']), '3 id');
        t_assert_eq(3, count($r['codes']), '3 mã');
        t_assert_true((bool)preg_match('/^\d{8}-\d{6}-[0-9a-z]{4}$/', $r['batch']), 'dạng lô: ' . $r['batch']);
        foreach ($r['codes'] as $c) {
            t_assert_true((bool)preg_match('/^[A-Z2-9]{4}(-[A-Z2-9]{4}){3}$/', $c), 'mã trả về đã format: ' . $c);
        }
        $st = Db::t9()->prepare('SELECT COUNT(*) c, COUNT(DISTINCT code) d, MIN(value) v, MAX(value) w, MIN(created_by) a, MIN(note) n
            FROM portal_card WHERE batch = ?');
        $st->execute(array($r['batch']));
        $row = $st->fetch();
        t_assert_eq(3, (int)$row['c'], '3 dòng cùng lô');
        t_assert_eq(3, (int)$row['d'], '3 mã khác nhau');
        t_assert_eq(1, (int)$row['v'], 'mệnh giá');
        t_assert_eq(1, (int)$row['w'], 'mệnh giá (max)');
        t_assert_eq(T_CARDS_ADMIN, $row['a'], 'created_by');
        t_assert_eq('Ghi chú, "thử"', $row['n'], 'ghi chú');

        $s = Cards::search(array('batch' => $r['batch']), 1, 50);
        t_assert_eq(3, $s['total'], 'search theo lô');
        t_assert_eq('unused', $s['rows'][0]['status'], 'trạng thái chưa dùng');
        foreach (array('id', 'code', 'value', 'batch', 'note', 'created_at', 'created_by', 'disabled', 'used_at', 'used_by', 'used_name') as $k) {
            t_assert_true(array_key_exists($k, $s['rows'][0]), 'thiếu cột ' . $k);
        }
        t_assert_true(in_array($s['rows'][0]['code'], $r['codes'], true), 'search trả mã đã format');
        $found = false;
        foreach (Cards::batches() as $b) {
            if ($b['batch'] === $r['batch']) {
                $found = true;
                t_assert_eq(3, $b['total'], 'batches: tổng');
                t_assert_eq(0, $b['used'], 'batches: đã dùng');
                t_assert_eq(1, $b['value'], 'batches: mệnh giá');
            }
        }
        t_assert_true($found, 'batches có lô vừa tạo');
    }, 't_cards_cleanup');
}

function test_create_batch_rejects_bad_input()
{
    t_cards_cleanup();
    t_finally(function () {
        t_rejects(function () { Cards::createBatch(1, 0, '', T_CARDS_ADMIN); }, 'qty 0');
        t_rejects(function () { Cards::createBatch(1, 501, '', T_CARDS_ADMIN); }, 'qty 501');
        t_rejects(function () { Cards::createBatch(0, 1, '', T_CARDS_ADMIN); }, 'value 0');
        t_rejects(function () { Cards::createBatch(2000000001, 1, '', T_CARDS_ADMIN); }, 'value quá lớn');
        t_rejects(function () { Cards::createBatch(1, 1, str_repeat('ă', 256), T_CARDS_ADMIN); }, 'ghi chú 256 ký tự');
        $st = Db::t9()->prepare('SELECT COUNT(*) FROM portal_card WHERE created_by = ?');
        $st->execute(array(T_CARDS_ADMIN));
        t_assert_eq(0, (int)$st->fetchColumn(), 'không tạo dòng nào');
        // 255 ký tự có dấu vẫn được.
        $r = Cards::createBatch(1, 1, str_repeat('ă', 255), T_CARDS_ADMIN);
        t_assert_eq(1, count($r['ids']), 'ghi chú 255 ký tự');
    }, 't_cards_cleanup');
}

function test_create_batch_500()
{
    t_cards_cleanup();
    t_finally(function () {
        $t = microtime(true);
        $r = Cards::createBatch(1, 500, 'lô 500', T_CARDS_ADMIN);
        $sec = microtime(true) - $t;
        t_assert_eq(500, count(array_unique($r['codes'])), '500 mã khác nhau');
        t_assert_eq(500, count(array_unique($r['ids'])), '500 id');
        t_assert_true($sec < 10, '500 thẻ trong dưới 10 giây (mất ' . round($sec, 2) . ' giây)');
        echo '  (500 thẻ: ' . round($sec, 2) . " giây)\n";
    }, 't_cards_cleanup');
}

function test_create_batch_retries_duplicate()
{
    t_cards_cleanup();
    t_finally(function () {
        $first = Cards::createBatch(1, 1, '', T_CARDS_ADMIN);
        $dup = str_replace('-', '', $first['codes'][0]);
        // Bộ sinh mã giả: lần đầu trả mã đã có, sau đó mã thật.
        $n = 0;
        Cards::$codeSource = function () use (&$n, $dup) {
            $n++;
            return $n === 1 ? $dup : null;
        };
        try {
            $r = Cards::createBatch(1, 2, '', T_CARDS_ADMIN);
        } catch (Exception $e) {
            Cards::$codeSource = null;
            throw $e;
        }
        Cards::$codeSource = null;
        t_assert_eq(2, count($r['codes']), 'vẫn đủ 2 thẻ khi trùng một mã');
        t_assert_true(!in_array($first['codes'][0], $r['codes'], true), 'mã trùng đã được sinh lại');
    }, 't_cards_cleanup');
}

function test_disable()
{
    t_cards_cleanup();
    t_finally(function () {
        $r = Cards::createBatch(1, 2, '', T_CARDS_ADMIN);
        t_assert_eq(true, Cards::disable($r['ids'][0]), 'khoá thẻ chưa dùng');
        t_assert_eq(false, Cards::disable($r['ids'][0]), 'khoá lần hai');
        $s = Cards::search(array('batch' => $r['batch'], 'status' => 'disabled'), 1, 50);
        t_assert_eq(1, $s['total'], 'lọc đã khoá');
        // Thẻ đã khoá: câu nhận thẻ của portal không nhận được.
        $code = str_replace('-', '', $r['codes'][0]);
        t_assert_eq(0, t_portal_claim($code), 'portal không nhận được thẻ đã khoá');

        // Thẻ đã dùng (giả lập portal nhận thẻ bằng đúng câu UPDATE của portal) thì không khoá được.
        $code2 = str_replace('-', '', $r['codes'][1]);
        t_assert_eq(1, t_portal_claim($code2), 'portal nhận thẻ');
        t_assert_eq(false, Cards::disable($r['ids'][1]), 'khoá thẻ đã dùng');
        $st = Db::t9()->prepare('SELECT disabled, used_at FROM portal_card WHERE id = ?');
        $st->execute(array($r['ids'][1]));
        $row = $st->fetch();
        t_assert_eq(0, (int)$row['disabled'], 'thẻ đã dùng không bị đánh dấu khoá');
        t_assert_true($row['used_at'] !== null, 'thẻ đã dùng');
        $s = Cards::search(array('batch' => $r['batch'], 'status' => 'used'), 1, 50);
        t_assert_eq(1, $s['total'], 'lọc đã dùng');
        t_assert_eq('used', $s['rows'][0]['status'], 'status used');
        $s = Cards::search(array('batch' => $r['batch'], 'status' => 'unused'), 1, 50);
        t_assert_eq(0, $s['total'], 'lọc chưa dùng');
        t_assert_eq(false, Cards::disable(999999999), 'id không tồn tại');
    }, 't_cards_cleanup');
}

// Đúng câu nhận thẻ của portal (portal/www/portal/lib/wallet.php PortalCards::redeem); không cộng xu.
function t_portal_claim($code)
{
    $acc = t_account('tportal2');
    $st = Db::t9()->prepare('UPDATE portal_card SET used_at = ?, used_by = ?, used_name = ?
            WHERE code = ? AND used_at IS NULL AND disabled = 0');
    $st->execute(array(time(), $acc['id'], 'tportal2', $code));
    return $st->rowCount();
}

function test_search_filter_bound()
{
    $s = Cards::search(array('batch' => "' OR 1=1 -- "), 1, 50);
    t_assert_eq(0, $s['total'], 'lô chứa dấu nháy không khớp gì');
    t_rejects(function () { Cards::search(array('status' => 'abc'), 1, 50); }, 'status lạ');
}

function test_csv()
{
    t_assert_eq("a,\"b,c\",\"d \"\"e\"\"\",\"x\ny\",'=1+1,'@x,'-2,'+3,Đã dùng\r\n",
        Cards::csvLine(array('a', 'b,c', 'd "e"', "x\ny", '=1+1', '@x', '-2', '+3', 'Đã dùng'), array(4, 5, 6, 7)),
        'csvLine: quote RFC 4180 + chặn công thức');
    t_assert_eq("-2,=x\r\n", Cards::csvLine(array('-2', '=x'), array()), 'chỉ cột được chọn mới chặn công thức');
    t_cards_cleanup();
    t_finally(function () {
        $r = Cards::createBatch(7, 2, 'lô, "có" dấu', T_CARDS_ADMIN);
        Cards::disable($r['ids'][1]);
        $x = Cards::exportCsv($r['batch']);
        t_assert_eq(2, $x['count'], 'số dòng xuất');
        t_assert_eq("\xEF\xBB\xBF", substr($x['csv'], 0, 3), 'có BOM');
        $lines = explode("\r\n", rtrim(substr($x['csv'], 3), "\r\n"));
        t_assert_eq('ma,menh_gia,trang_thai,lo,ghi_chu,nguoi_dung,thoi_gian_dung', $lines[0], 'tiêu đề');
        t_assert_eq(3, count($lines), 'tiêu đề + 2 dòng');
        $all = implode("\n", $lines);
        t_assert_true(strpos($all, 'Chưa dùng') !== false && strpos($all, 'Đã khoá') !== false, 'trạng thái tiếng Việt');
        t_assert_true(strpos($all, '"lô, ""có"" dấu"') !== false, 'ghi chú được quote');
        t_assert_true(strpos($all, $r['codes'][0]) !== false, 'có mã đã format');
    }, 't_cards_cleanup');
}

function test_wallet_add_and_subtract()
{
    t_cards_cleanup();
    $acc = t_account(T_PORTAL_ACCOUNT);
    $id = (int)$acc['id'];
    $orig = $acc['dj'];
    t_finally(function () use ($id, $orig) {
        $start = (int)$orig;
        $a = Wallet::add($id, 5, T_CARDS_ADMIN, 'thử cộng');
        t_assert_eq(true, $a['ok'], 'cộng 5: ' . $a['message']);
        t_assert_eq($start, $a['before'], 'before');
        t_assert_eq($start + 5, $a['after'], 'after');
        $b = Wallet::add($id, -5, T_CARDS_ADMIN, 'thử trừ');
        t_assert_eq(true, $b['ok'], 'trừ 5: ' . $b['message']);
        t_assert_eq($start, $b['after'], 'về như cũ');
        $now = t_account(T_PORTAL_ACCOUNT);
        t_assert_eq($start, (int)$now['dj'], 'số dư trong DB về như cũ');
        t_assert_eq(2, t_ledger_count($id), '2 dòng sổ kind admin');
        $st = Db::t9()->prepare("SELECT amount, balance_after, note FROM portal_ledger WHERE account_id = ? AND kind = 'admin' AND note LIKE ? ORDER BY id");
        $st->execute(array($id, T_CARDS_ADMIN . ':%'));
        $rows = $st->fetchAll();
        t_assert_eq(5, (int)$rows[0]['amount'], 'sổ: +5');
        t_assert_eq($start + 5, (int)$rows[0]['balance_after'], 'sổ: số dư sau');
        t_assert_eq(T_CARDS_ADMIN . ': thử cộng', $rows[0]['note'], 'sổ: ghi chú');
        t_assert_eq(-5, (int)$rows[1]['amount'], 'sổ: -5');
        t_assert_eq($start, (int)$rows[1]['balance_after'], 'sổ: số dư sau khi trừ');

        $c = Wallet::add($id, -($start + 1), T_CARDS_ADMIN, 'trừ quá');
        t_assert_eq(false, $c['ok'], 'trừ quá số dư bị từ chối');
        t_assert_eq('Số dư không đủ', $c['message'], 'thông báo thiếu tiền');
        t_assert_eq(2, t_ledger_count($id), 'không ghi sổ khi thiếu tiền');
        $now = t_account(T_PORTAL_ACCOUNT);
        t_assert_eq($start, (int)$now['dj'], 'số dư không đổi khi thiếu tiền');

        $d = Wallet::add(999999999, 5, T_CARDS_ADMIN, '');
        t_assert_eq(false, $d['ok'], 'tài khoản không tồn tại');
        t_assert_eq('Không có tài khoản portal', $d['message'], 'thông báo không có tài khoản');
        $e = Wallet::add($id, 0, T_CARDS_ADMIN, '');
        t_assert_eq(false, $e['ok'], 'số 0 bị từ chối');
        $f = Wallet::add($id, 2000000001, T_CARDS_ADMIN, '');
        t_assert_eq(false, $f['ok'], 'quá 2.000.000.000 mỗi lần bị từ chối');
        t_assert_eq(2, t_ledger_count($id), 'vẫn 2 dòng sổ');

        $long = Wallet::add($id, 1, T_CARDS_ADMIN, str_repeat('ư', 300));
        t_assert_eq(true, $long['ok'], 'ghi chú dài vẫn cộng');
        Wallet::add($id, -1, T_CARDS_ADMIN, 'hoàn');
        $st = Db::t9()->prepare("SELECT note FROM portal_ledger WHERE account_id = ? AND kind = 'admin' AND note LIKE ? ORDER BY id DESC LIMIT 1 OFFSET 1");
        $st->execute(array($id, T_CARDS_ADMIN . ':%'));
        t_assert_eq(255, mb_strlen($st->fetchColumn(), 'UTF-8'), 'ghi chú cắt còn 255 ký tự');
    }, function () use ($id, $orig) {
        t_cards_cleanup();
        // Phòng khi test hỏng giữa chừng: trả đúng giá trị cũ.
        $now = t_account(T_PORTAL_ACCOUNT);
        if ($now['dj'] !== $orig) {
            $st = Db::t9()->prepare('UPDATE account SET dj = ? WHERE id = ?');
            $st->execute(array($orig, $id));
        }
    });
    $now = t_account(T_PORTAL_ACCOUNT);
    t_assert_eq($orig, $now['dj'], 'số dư tportal1 giữ nguyên sau test');
}

function test_wallet_for_uid()
{
    $acc = t_account(T_PORTAL_ACCOUNT);
    $st = Db::game()->prepare('SELECT uid FROM t_user WHERE pid = ? ORDER BY uid LIMIT 1');
    $st->execute(array($acc['id']));
    $uid = $st->fetchColumn();
    t_assert_true($uid !== false, 'có nhân vật gắn với tportal1');
    $w = Wallet::forUid((int)$uid);
    t_assert_true(is_array($w), 'forUid trả mảng');
    t_assert_eq((int)$acc['id'], $w['account_id'], 'account_id');
    t_assert_eq(T_PORTAL_ACCOUNT, $w['account_name'], 'account_name');
    t_assert_eq((int)$acc['dj'], $w['xu'], 'xu');
    t_assert_true(is_array($w['ledger']) && count($w['ledger']) <= 20, 'ledger tối đa 20 dòng');
    t_assert_true(count($w['ledger']) >= 1, 'tportal1 có sổ');
    t_assert_eq(null, Wallet::forUid(999999999), 'uid không tồn tại');
}

t_run(array(
    'test_new_code_alphabet_and_unique',
    'test_create_batch',
    'test_create_batch_rejects_bad_input',
    'test_create_batch_500',
    'test_create_batch_retries_duplicate',
    'test_disable',
    'test_search_filter_bound',
    'test_csv',
    'test_wallet_add_and_subtract',
    'test_wallet_for_uid',
));
