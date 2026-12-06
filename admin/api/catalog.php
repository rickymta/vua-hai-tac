<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Catalog.php';
Api::boot();
Api::method('GET');
Auth::requireUser();
$kind = isset($_GET['kind']) ? (string)$_GET['kind'] : '';
$q = isset($_GET['q']) ? (string)$_GET['q'] : '';
if ($kind !== 'items' && $kind !== 'heroes') {
    Api::error('bad_kind', 'Loại danh mục không hợp lệ (items hoặc heroes)', 422);
}
Api::json(array('rows' => Catalog::search($kind, $q, 30)));
