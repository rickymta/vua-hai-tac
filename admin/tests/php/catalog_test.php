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

t_run(array('test_item_120015_exists', 'test_hero_10001_is_usopp', 'test_unknown_returns_null',
    'test_search_by_name', 'test_search_by_exact_id', 'test_search_limit', 'test_search_bad_kind',
    'test_devil_fruit_not_in_catalog', 'test_categories_table', 'test_search_by_cat', 'test_grants',
    'test_types_7_and_19_are_normal'));
