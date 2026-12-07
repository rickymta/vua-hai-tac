<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Db.php';
require_once dirname(__FILE__) . '/../../lib/Rpcfw.php';
require_once dirname(__FILE__) . '/../../lib/Players.php';

function test_search_by_uid_exact()
{
    $r = Players::search('20400', 1, 20, 'uid');
    t_assert_true(count($r['rows']) >= 1, 'có kết quả');
    t_assert_eq(20400, $r['rows'][0]['uid'], 'uid 20400 đứng đầu');
    foreach (array('uid', 'uname', 'account', 'level', 'vip', 'belly_num', 'gold_num', 'last_login_time') as $k) {
        t_assert_true(array_key_exists($k, $r['rows'][0]), 'thiếu cột ' . $k);
    }
    t_assert_true($r['rows'][0]['level'] > 0, 'level lấy từ tướng chính');
}

function test_search_all_and_paging()
{
    $r = Players::search('', 1, 1000, 'uid');
    t_assert_true($r['total'] > 100, 'tổng > 100, nhận ' . $r['total']);
    t_assert_eq(100, count($r['rows']), 'per_page tối đa 100');
    $r2 = Players::search('', 2, 10, '-uid');
    t_assert_eq(10, count($r2['rows']), 'trang 2 đủ 10 dòng');
    $r1 = Players::search('', 1, 10, '-uid');
    t_assert_true($r1['rows'][0]['uid'] > $r1['rows'][1]['uid'], 'sắp giảm dần');
    t_assert_true($r1['rows'][9]['uid'] > $r2['rows'][0]['uid'], 'trang 2 nối tiếp trang 1');
}

function test_search_percent_is_literal()
{
    t_assert_eq(0, Players::search('%', 1, 10, 'uid')['total'], '% là ký tự thường');
}

function test_search_underscore_and_backslash_literal()
{
    t_assert_eq(0, Players::search('_', 1, 10, 'uid')['total'], '_ là ký tự thường');
    t_assert_eq(0, Players::search('\\', 1, 10, 'uid')['total'], '\\ là ký tự thường');
    t_assert_eq(0, Players::search('%%', 1, 10, 'uid')['total'], '%% là ký tự thường');
}

function test_search_quote_safe()
{
    $r = Players::search("a'b\"c", 1, 10, 'uid');
    t_assert_eq(0, $r['total'], 'không khớp và không lỗi');
}

function test_search_by_account_name()
{
    $row = Db::t9()->query('SELECT a.id, a.name FROM account a WHERE a.id = 202621117')->fetch();
    t_assert_true($row && $row['name'] !== '', 'có account thử');
    $r = Players::search($row['name'], 1, 10, 'uid');
    $found = false;
    foreach ($r['rows'] as $x) {
        if ($x['uid'] == 20400) {
            $found = true;
            t_assert_eq($row['name'], $x['account'], 'tên tài khoản ghép đúng');
        }
    }
    t_assert_true($found, 'tìm theo tên tài khoản thấy uid 20400');
}

function test_search_vietnamese()
{
    $rows = Db::game()->query('SELECT uname FROM t_user WHERE uname REGEXP \'[^ -~]\' AND CHAR_LENGTH(uname) >= 2 LIMIT 1')->fetchAll();
    if (!$rows) {
        echo "SKIP test_search_vietnamese: không có uname nào chứa ký tự ngoài ASCII trong DB\n";
        return;
    }
    $name = $rows[0]['uname'];
    $sub = mb_substr($name, 1, 1, 'UTF-8');
    $r = Players::search($sub, 1, 100, 'uid');
    $found = false;
    foreach ($r['rows'] as $x) {
        if ($x['uname'] === $name) {
            $found = true;
        }
    }
    t_assert_true($found, 'tìm bằng chuỗi con không-ASCII thấy "' . $name . '"');
    echo "NOTE test_search_vietnamese: DB chỉ có tên CJK (utf8 chuẩn), không có tiếng Việt; thử bằng ký tự không-ASCII\n";
}

function test_sort_whitelist()
{
    $r = Players::search('', 1, 10, 'uid; DROP');
    t_assert_eq(10, count($r['rows']), 'sort lạ vẫn chạy');
    foreach (array('uname', '-level', 'vip', '-belly_num', 'gold_num', '-last_login_time', 'level') as $s) {
        $x = Players::search('', 1, 5, $s);
        t_assert_eq(5, count($x['rows']), 'sort ' . $s);
    }
    $a = Players::search('', 1, 5, '-level');
    t_assert_true($a['rows'][0]['level'] >= $a['rows'][4]['level'], 'sort level giảm dần');
}

function test_detail_unknown_uid_null()
{
    t_assert_eq(null, Players::detail(999999999), 'uid lạ trả null');
}

function test_detail_known()
{
    $d = Players::detail(20400);
    t_assert_eq(20400, $d['uid'], 'uid');
    t_assert_true(is_bool($d['online']), 'online là bool');
    t_assert_true(count($d['heroes']) >= 1, 'có tướng');
    t_assert_true(isset($d['heroes'][0]['htid']) && isset($d['heroes'][0]['level']), 'tướng có htid, level');
    t_assert_true(array_key_exists('name', $d['heroes'][0]), 'tướng có tên');
}

function t_pdo_int($sql, $args)
{
    $st = Db::game()->prepare($sql);
    $st->execute($args);
    $v = $st->fetchColumn();
    return $v === false ? null : (int)$v;
}

// §6.4: chi tiết có mọi chỉ số mà thao tác động tới: kinh nghiệm, danh vọng, sao, cấp (tướng chính, tinh bàn, tóm tắt
// đồng đội và phòng thuyền/nghiên cứu). Giá trị khớp MySQL.
function test_detail_extra_values()
{
    $d = Players::detail(20400);
    t_assert_eq(t_pdo_int('SELECT experience_num FROM t_user WHERE uid = ?', array(20400)), $d['experience_num'], 'experience_num');
    t_assert_eq(t_pdo_int('SELECT prestige_num FROM t_user WHERE uid = ?', array(20400)), $d['prestige_num'], 'prestige_num');
    t_assert_true(is_int($d['cur_execution']), 'cur_execution là số nguyên');
    t_assert_eq(t_pdo_int('SELECT cur_execution FROM t_user WHERE uid = ?', array(20400)), $d['cur_execution'], 'cur_execution khớp PDO');
    foreach (array('treasure', 'smelting') as $k) {
        t_assert_true(array_key_exists($k, $d['stars']), 'stars.' . $k);
        t_assert_true(is_array($d['stars'][$k]) && is_int($d['stars'][$k]['red']) && is_int($d['stars'][$k]['purple']),
            'stars.' . $k . ' có red/purple: ' . json_encode($d['stars'][$k]));
    }
    $lv = $d['levels'];
    t_assert_eq($d['level'], $lv['main_hero'], 'levels.main_hero = cấp tướng chính');
    t_assert_eq(t_pdo_int('SELECT ast_lev FROM t_astrolabe_info WHERE uid = ? AND ast_type = 0', array(20400)), $lv['astrolabe'], 'levels.astrolabe');
    $p = $lv['partner_hero'];
    $n = t_pdo_int('SELECT COUNT(*) FROM t_hero WHERE uid = ? AND htid NOT IN (11001,11002,11003,11004,11005,11006)', array(20400));
    t_assert_eq($n, $p['count'], 'partner_hero.count');
    t_assert_eq(t_pdo_int('SELECT MIN(level) FROM t_hero WHERE uid = ? AND htid NOT IN (11001,11002,11003,11004,11005,11006)', array(20400)), $p['min_level'], 'partner_hero.min_level');
    t_assert_eq(t_pdo_int('SELECT MAX(level) FROM t_hero WHERE uid = ? AND htid NOT IN (11001,11002,11003,11004,11005,11006)', array(20400)), $p['max_level'], 'partner_hero.max_level');
    t_assert_eq(t_pdo_int('SELECT MIN(rebirthNum) FROM t_hero WHERE uid = ? AND htid NOT IN (11001,11002,11003,11004,11005,11006)', array(20400)), $p['min_rebirth'], 'partner_hero.min_rebirth');
    t_assert_eq(t_pdo_int('SELECT MAX(rebirthNum) FROM t_hero WHERE uid = ? AND htid NOT IN (11001,11002,11003,11004,11005,11006)', array(20400)), $p['max_rebirth'], 'partner_hero.max_rebirth');
    $s = $lv['ship_tech'];
    foreach (array('cabins', 'cabin_min', 'cabin_max', 'sci', 'sci_min', 'sci_max') as $k) {
        t_assert_true(array_key_exists($k, $s), 'ship_tech.' . $k);
    }
    t_assert_true($s['cabins'] > 0 && $s['cabin_min'] <= $s['cabin_max'], 'ship_tech có phòng: ' . json_encode($s));
}

// Người chơi chưa mở tinh bàn: levels.astrolabe = null (giao diện hiện "Chưa mở").
function test_detail_not_open_astrolabe_null()
{
    $uid = (int)Db::game()->query('SELECT uid FROM t_user WHERE dtime = ' . Players::DTIME_NOT_DEL
        . ' AND uid NOT IN (SELECT uid FROM t_astrolabe_info) LIMIT 1')->fetchColumn();
    if ($uid <= 0) {
        echo "SKIP test_detail_not_open_astrolabe_null: mọi người chơi đã có tinh bàn\n";
        return;
    }
    $d = Players::detail($uid);
    t_assert_eq(null, $d['levels']['astrolabe'], 'astrolabe null khi chưa mở (uid ' . $uid . ')');
}

function test_online_returns_bool()
{
    $r = Players::online(array(20400, 10001));
    t_assert_eq(2, count($r), 'đủ 2 uid');
    t_assert_true(is_bool($r[20400]) && is_bool($r[10001]), 'giá trị là bool');
    $uids = range(1, 150);
    t_assert_eq(100, count(Players::online($uids)), 'tối đa 100 uid');
}

t_run(array('test_search_by_uid_exact', 'test_search_all_and_paging', 'test_search_underscore_and_backslash_literal',
    'test_search_percent_is_literal', 'test_search_quote_safe', 'test_search_by_account_name',
    'test_search_vietnamese', 'test_sort_whitelist', 'test_detail_unknown_uid_null', 'test_detail_known',
    'test_detail_extra_values', 'test_detail_not_open_astrolabe_null',
    'test_online_returns_bool'));
