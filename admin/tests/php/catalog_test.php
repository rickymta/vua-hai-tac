<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Catalog.php';

function test_item_120015_exists()
{
    t_assert_true(Catalog::itemName(120015) !== null, 'vật phẩm 120015 phải có');
}

function test_hero_10001_is_usopp()
{
    t_assert_true(stripos((string)Catalog::heroName(10001), 'Usopp') !== false, 'tướng 10001 là Usopp');
}

function test_unknown_returns_null()
{
    t_assert_eq(null, Catalog::itemName(-5), 'id lạ trả null');
    t_assert_eq(null, Catalog::heroName(-5), 'htid lạ trả null');
}

function test_search_by_name()
{
    $found = false;
    foreach (Catalog::search('heroes', 'usopp') as $r) {
        if ($r['htid'] === 10001) {
            $found = true;
        }
    }
    t_assert_true($found, 'tìm usopp ra htid 10001');
}

function test_search_by_exact_id()
{
    $r = Catalog::search('items', '120015');
    t_assert_true(count($r) >= 1 && $r[0]['id'] === 120015, 'khớp id đúng');
}

function test_search_limit()
{
    t_assert_eq(5, count(Catalog::search('items', 'a', 5)), 'giới hạn 5');
    t_assert_true(count(Catalog::items()) > 1000, 'có nhiều vật phẩm');
    t_assert_true(count(Catalog::heroes()) > 100, 'có nhiều tướng');
}

function test_search_bad_kind()
{
    $ok = false;
    try {
        Catalog::search('xyz', 'a');
    } catch (InvalidArgumentException $e) {
        $ok = true;
    }
    t_assert_true($ok, 'kind sai ném InvalidArgumentException');
}

function test_devil_fruit_not_in_catalog()
{
    t_assert_eq(null, Catalog::itemName(80001), 'id 80001 không có trong ITEMS nên bị loại');
}

function test_categories_table()
{
    $keys = array('equip', 'jewelry', 'fruit', 'dress', 'hero_dress', 'mount', 'pet_egg', 'copet_egg', 'gem', 'boat',
        'element', 'card', 'fragment', 'goodwill', 'fish', 'gift', 'randgift', 'title', 'decoration', 'resource',
        'direct', 'spirit', 'normal', 'mission');
    $cats = Catalog::categories();
    $got = array();
    foreach ($cats as $c) {
        $got[] = $c['key'];
        if ($c['key'] === 'spirit') {
            t_assert_true($c['note'] !== null && $c['note'] !== '', 'spirit có ghi chú');
        }
    }
    t_assert_eq($keys, $got, '24 nhóm đúng thứ tự');
    foreach (Catalog::items() as $r) {
        t_assert_true(in_array($r['cat'], $keys, true), 'cat hợp lệ: ' . $r['id']);
    }
}

function test_search_by_cat()
{
    $rows = Catalog::search('items', '', 30, 'mount');
    t_assert_true(count($rows) > 0, 'nhóm mount không rỗng');
    foreach ($rows as $r) {
        t_assert_eq('mount', $r['cat'], 'mọi dòng thuộc mount');
    }
}

function test_grants()
{
    $ids = array();
    foreach (Catalog::grants('ride') as $r) {
        t_assert_true($r['id'] >= 1 && $r['id'] <= 36, 'ride id 1..36');
        $ids[$r['id']] = true;
    }
    t_assert_eq(count($ids), count(Catalog::grants('ride')), 'ride không trùng');
    $pet = unserialize(file_get_contents('/home/pirate/rpcfw/data/btstore/PET'));
    t_assert_true(count(Catalog::grants('pet')) > 0, 'có pet');
    foreach (Catalog::grants('pet') as $r) {
        t_assert_true(isset($pet[$r['id']]), 'pet có trong PET: ' . $r['id']);
    }
    $first = Catalog::grants('title');
    t_assert_eq($first[0]['name'], Catalog::grantName('title', $first[0]['id']), 'grantName');
    t_assert_eq(null, Catalog::grantName('ride', 9999), 'grantName lạ');
}

function test_types_7_and_19_are_normal()
{
    $items = unserialize(file_get_contents('/home/pirate/rpcfw/data/btstore/ITEMS'));
    $cat = array();
    foreach (Catalog::items() as $r) {
        $cat[$r['id']] = $r['cat'];
    }
    foreach ($items as $id => $r) {
        if (($r['type'] == 7 || $r['type'] == 19) && Catalog::itemName($id) !== null) {
            t_assert_eq('normal', isset($cat[$id]) ? $cat[$id] : null, 'type 7/19 -> normal: ' . $id);
        }
    }
    // Có thể không có vật phẩm nào thuộc 2 loại này: kiểm thẳng hàm phân loại.
    $cmd = 'cd ' . escapeshellarg(dirname(__FILE__) . '/../../tools') . ' && python -c '
        . escapeshellarg("import build_catalog as b; print([b.classify({'t': t, 'e': None, 'u': {}}, set()) for t in (7, 19)])");
    t_assert_eq("['normal', 'normal']", trim((string)shell_exec($cmd)), 'classify type 7 và 19');
}

// Tên chuẩn đọc thẳng từ xmls.txt của client bằng chính bộ đọc của build_catalog.py (python 2.7 trong container).
function client_names()
{
    static $c = null;
    if ($c === null) {
        $cmd = 'cd ' . escapeshellarg(dirname(__FILE__) . '/../../tools') . ' && python -c '
            . escapeshellarg('import json, build_catalog as b; c = b.load_client(b.CLIENT); '
                . 'print(json.dumps(dict((k, dict((str(i), (v[0] if isinstance(v, tuple) else v)) for i, v in c[k].items())) for k in c)))');
        $c = json_decode((string)shell_exec($cmd), true);
        t_assert_true(is_array($c) && count($c['items']) > 1000, 'đọc được xmls.txt của client');
    }
    return $c;
}

function test_names_match_client()
{
    $c = client_names();
    $nc = 0;
    foreach (Catalog::items() as $r) {
        if (!empty($r['nc'])) {
            t_assert_true(!isset($c['items'][(string)$r['id']]), 'nc chỉ khi client không có: ' . $r['id']);
            $nc++;
            continue;
        }
        t_assert_eq($c['items'][(string)$r['id']], $r['name'], 'tên vật phẩm theo client: ' . $r['id']);
    }
    t_assert_true($nc < 200, 'ít mục không có ở client');
    foreach (Catalog::heroes() as $r) {
        if (empty($r['nc'])) {
            t_assert_eq($c['heroes'][(string)$r['htid']], $r['name'], 'tên tướng theo client: ' . $r['htid']);
        }
    }
    $src = array('ride' => 'ride', 'decoration' => 'decoration', 'title' => 'title', 'pet' => 'pet', 'copet' => 'pet');
    foreach ($src as $type => $k) {
        foreach (Catalog::grants($type) as $r) {
            if (empty($r['nc'])) {
                t_assert_eq($c[$k][(string)$r['id']], $r['name'], 'tên ' . $type . ' theo client: ' . $r['id']);
            }
        }
    }
}

function first_hit(array $rows, $key, $id)
{
    foreach ($rows as $r) {
        if ($r[$key] === $id) {
            return true;
        }
    }
    return false;
}

function test_fold()
{
    t_assert_eq('tat noel', Catalog::fold('  Tất  Noel '), 'bỏ dấu, chữ thường, gộp khoảng trắng');
    t_assert_eq('luc ma khi ma cong cap 30', Catalog::fold('Lục_ma khí_ma công_cấp_30_'), '_ thành dấu cách');
    t_assert_eq('duong hoa tieu', Catalog::fold('ĐƯỜNG Hoa Tiêu'), 'chữ hoa và đ');
    t_assert_eq('tat noel', Catalog::fold("Ta\xcc\x82\xcc\x81t Noel"), 'dấu dạng tổ hợp (NFD)');
}

function test_search_game_names()
{
    $r = Catalog::search('heroes', 'Hoa tiêu');
    t_assert_eq(11006, $r[0]['htid'], 'Hoa tiêu là tướng 11006, đứng đầu');
    t_assert_true(first_hit(Catalog::search('heroes', 'hoa tieu'), 'htid', 11006), 'tìm không dấu');
    $r = Catalog::search('heroes', 'sabo');
    t_assert_true(count($r) >= 3, 'có nhiều tướng Sabo');
    foreach (array_slice($r, 0, 3) as $x) {
        t_assert_eq('Sabo', $x['name'], 'tên trùng hẳn xếp trước');
    }
    t_assert_eq('Shura-Sanji', Catalog::heroName(38183), 'tên tướng theo client, không theo trang cũ');
    t_assert_true(first_hit(Catalog::search('heroes', 'Shura-Shangis'), 'htid', 38183), 'tên cũ vẫn tìm được (tên phụ)');
    $r = Catalog::search('items', 'tat noel');
    t_assert_true(first_hit($r, 'id', 50010) && first_hit($r, 'id', 120026), 'Tất Noel (50010, 120026)');
    t_assert_eq('Tất Noel', $r[0]['name'], 'Tất Noel đứng đầu');
    t_assert_true(first_hit(Catalog::search('items', 'tui 2 tram trieu beri'), 'id', 2265005), 'túi Beri không dấu');
    t_assert_true(first_hit(Catalog::search('items', '100 triệu Beri'), 'id', 70308), '100 triệu Beri');
    t_assert_true(first_hit(Catalog::search('items', 'ma cong cap 30 luc'), 'id', 10001), 'đủ mọi từ, thứ tự bất kỳ');
    t_assert_eq('GM vũ khí test cải thiện', Catalog::itemName(39999), 'không còn tên chữ Trung khi client có tên Việt');
}

function test_search_accent_first()
{
    $r = Catalog::search('items', 'tất');
    t_assert_true(count($r) > 0, 'có kết quả');
    t_assert_true(mb_stripos($r[0]['name'], 'tất', 0, 'UTF-8') !== false, 'gõ đúng dấu thì mục đúng dấu lên trước');
}

function test_not_in_client_note()
{
    $nc = null;
    foreach (Catalog::items() as $r) {
        if (!empty($r['nc'])) {
            $nc = $r;
            break;
        }
    }
    t_assert_true($nc !== null, 'có mục máy chủ có mà client không có');
    $r = Catalog::search('items', (string)$nc['id']);
    t_assert_eq($nc['id'], $r[0]['id'], 'tìm theo id');
    t_assert_eq(Catalog::NOT_IN_CLIENT, $r[0]['note'], 'ghi rõ không có ở client');
    $r = Catalog::search('items', '50010');
    t_assert_true(!isset($r[0]['note']), 'mục có ở client không có note');
}

function test_grant_client_names()
{
    t_assert_eq('Sư tử Richie', Catalog::grantName('ride', 1), 'thú cưỡi 1 theo mountsRiding.xml');
    t_assert_eq('Chou Chou', Catalog::grantName('pet', 1), 'pet 1 theo pet.xml');
    t_assert_true(first_hit(Catalog::searchGrants('ride', 'richie'), 'id', 1), 'tìm thú cưỡi theo một từ');
    t_assert_true(first_hit(Catalog::searchGrants('pet', 'Mảnh Hoe'), 'id', 1), 'tên vật phẩm trứng là tên phụ');
    $t = Catalog::searchGrants('title', 'hoa tieu');
    t_assert_true(count($t) > 0 && mb_stripos($t[0]['name'], 'Hoa tiêu', 0, 'UTF-8') !== false, 'danh hiệu Hoa tiêu, không dấu');
    $title = unserialize(file_get_contents('/home/pirate/rpcfw/data/btstore/TITLE'));
    t_assert_eq(count($title), count(Catalog::grants('title')), 'đủ mọi danh hiệu trong btstore');
    $ride = unserialize(file_get_contents('/home/pirate/rpcfw/data/btstore/MOUNTS_RIDING'));
    t_assert_eq(count($ride), count(Catalog::grants('ride')), 'đủ mọi thú cưỡi trong btstore');
}

// Nguồn đổi (giả lập bằng cách sửa dấu mtime trong meta.json) thì lần nạp danh mục kế tiếp tự sinh lại ở nền.
function test_auto_rebuild_when_source_changes()
{
    $dir = dirname(__FILE__) . '/../../data';
    $metaFile = $dir . '/meta.json';
    $orig = file_get_contents($metaFile);
    $m = json_decode($orig, true);
    t_assert_true(is_array($m) && isset($m['deps'][$m['client']]), 'meta.json có dấu xmls.txt');
    t_assert_eq(false, Catalog::meta()['stale'], 'vừa sinh thì chưa cũ');
    t_finally(function () use ($dir, $metaFile, $m) {
        $m['deps'][$m['client']][1] = 1;
        file_put_contents($metaFile, json_encode($m));
        @unlink($dir . '/.rebuild');
        t_assert_eq(true, Catalog::meta()['stale'], 'mtime khác thì cũ');
        // Tiến trình PHP mới (Catalog::$checked còn false) nạp danh mục -> gọi build_catalog.py --if-stale ở nền.
        $php = '/home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini';
        shell_exec($php . ' -r ' . escapeshellarg('require "' . dirname(__FILE__) . '/../../lib/Catalog.php"; Catalog::items();')
            . ' 2>/dev/null');
        $ok = false;
        for ($i = 0; $i < 60 && !$ok; $i++) {
            usleep(500000);
            $ok = Catalog::meta()['stale'] === false;
        }
        t_assert_true($ok, 'danh mục tự cập nhật trong 30 giây');
    }, function () use ($metaFile, $orig, $dir) {
        $cur = json_decode((string)@file_get_contents($metaFile), true);
        if (!is_array($cur) || $cur['deps'][$cur['client']][1] === 1) {
            file_put_contents($metaFile, $orig);
        }
        @unlink($dir . '/.rebuild');
    });
}

t_run(array('test_item_120015_exists', 'test_hero_10001_is_usopp', 'test_unknown_returns_null',
    'test_search_by_name', 'test_search_by_exact_id', 'test_search_limit', 'test_search_bad_kind',
    'test_devil_fruit_not_in_catalog', 'test_categories_table', 'test_search_by_cat', 'test_grants',
    'test_types_7_and_19_are_normal', 'test_names_match_client', 'test_fold', 'test_search_game_names',
    'test_search_accent_first', 'test_not_in_client_note', 'test_grant_client_names', 'test_auto_rebuild_when_source_changes'));
