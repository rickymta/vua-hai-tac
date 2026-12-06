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

t_run(array('test_item_120015_exists', 'test_hero_10001_is_usopp', 'test_unknown_returns_null',
    'test_search_by_name', 'test_search_by_exact_id', 'test_search_limit', 'test_search_bad_kind'));
