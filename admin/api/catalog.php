<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Catalog.php';
Api::boot();
Api::method('GET');
Auth::requireUser();
$kind = isset($_GET['kind']) ? (string)$_GET['kind'] : '';
$q = isset($_GET['q']) ? (string)$_GET['q'] : '';
if ($kind === 'categories') {
    Api::json(array('rows' => Catalog::categories()));
}
if ($kind === 'grant') {
    $type = isset($_GET['type']) ? (string)$_GET['type'] : '';
    if (!in_array($type, array('ride', 'decoration', 'pet', 'copet', 'title'), true)) {
        Api::error('bad_type', 'Loại cấp phát không hợp lệ (ride, decoration, pet, copet, title)', 422);
    }
    $qq = trim($q);
    $rows = array();
    foreach (Catalog::grants($type) as $r) {
        if ($qq === '' || (ctype_digit($qq) && (int)$r['id'] === (int)$qq) ||
            mb_stripos($r['name'], $qq, 0, 'UTF-8') !== false) {
            $rows[] = array('id' => (int)$r['id'], 'name' => $r['name'], 'item' => (int)$r['item']);
            if (count($rows) >= 30) {
                break;
            }
        }
    }
    Api::json(array('rows' => $rows));
}
if ($kind !== 'items' && $kind !== 'heroes') {
    Api::error('bad_kind', 'Loại danh mục không hợp lệ (items, heroes, categories hoặc grant)', 422);
}
$cat = isset($_GET['cat']) ? (string)$_GET['cat'] : '';
if ($cat !== '' && ($kind !== 'items' || !Catalog::isCategory($cat))) {
    Api::error('bad_cat', 'Nhóm vật phẩm không hợp lệ', 422);
}
Api::json(array('rows' => Catalog::search($kind, $q, 30, $cat === '' ? null : $cat)));
