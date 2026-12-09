<?php
// Xuất JSON gọn từ btstore (PHP-serialize) cho build_catalog.py: kiểu vật phẩm + khoá use_info liên quan
// và danh sách khoá của PET / MOUNTS_RIDING / HORSE_DECORATION_ITEM / TITLE / CREATURES. Chỉ đọc.
$dir = getenv('VHT_BTSTORE');
if ($dir === false || $dir === '') {
    $dir = '/home/pirate/rpcfw/data/btstore';
}

function dump_load($dir, $name)
{
    $raw = @file_get_contents($dir . '/' . $name);
    $v = $raw === false ? false : @unserialize($raw);
    if (!is_array($v)) {
        fwrite(STDERR, "Không đọc được btstore $name trong $dir\n");
        exit(1);
    }
    return $v;
}

$want = array('use_title', 'use_decoration', 'use_pet_template_id', 'use_mount_template_id', 'use_gold', 'use_belly',
    'use_energy', 'use_execution', 'use_domineer', 'use_star_stone', 'use_sea_soul', 'use_element');
$items = array();
foreach (dump_load($dir, 'ITEMS') as $id => $r) {
    $use = array();
    if (isset($r['use_info']) && is_array($r['use_info'])) {
        foreach ($r['use_info'] as $k => $v) {
            if (in_array($k, $want, true)) {
                $use[$k] = $v;
            }
        }
    }
    $items[(string)$id] = array(
        't' => isset($r['type']) ? (int)$r['type'] : 0,
        'e' => isset($r['petEggType']) ? (int)$r['petEggType'] : null,
        'u' => (object)$use,
    );
}
echo json_encode(array(
    'items' => (object)$items,
    'pet' => array_keys(dump_load($dir, 'PET')),
    'ride' => array_keys(dump_load($dir, 'MOUNTS_RIDING')),
    'deco' => array_keys(dump_load($dir, 'HORSE_DECORATION_ITEM')),
    'title' => array_keys(dump_load($dir, 'TITLE')),
    'creatures' => array_keys(dump_load($dir, 'CREATURES')),
)), "\n";
