<?php
// Danh mục tên vật phẩm / tướng, đọc từ admin/data/*.json (sinh bởi tools/build_catalog.py).
class Catalog
{
    private static $cache = array();
    private static $grants = null;

    // Thứ tự và nhãn nhóm vật phẩm (khớp tools/build_catalog.py).
    private static $categories = array(
        array('equip', 'Trang bị', null),
        array('jewelry', 'Báu vật', null),
        array('fruit', 'Trái ác quỷ', null),
        array('dress', 'Thời trang', null),
        array('hero_dress', 'Thời trang tướng', null),
        array('mount', 'Thú cưỡi', null),
        array('pet_egg', 'Trứng pet chính', null),
        array('copet_egg', 'Trứng pet phụ', null),
        array('gem', 'Đá quý', null),
        array('boat', 'Đồ tàu', null),
        array('element', 'Nguyên tố', null),
        array('card', 'Thẻ bài', null),
        array('fragment', 'Mảnh', null),
        array('goodwill', 'Quà tướng', null),
        array('fish', 'Cá', null),
        array('gift', 'Túi quà', null),
        array('randgift', 'Túi ngẫu nhiên', null),
        array('title', 'Danh hiệu', null),
        array('decoration', 'Trang trí thú cưỡi', null),
        array('resource', 'Tài nguyên', null),
        array('direct', 'Vật phẩm dùng khác', null),
        array('spirit', 'Tinh linh', 'Chưa có tác dụng trong game'),
        array('normal', 'Nguyên liệu, khác', null),
        array('mission', 'Nhiệm vụ', null),
    );

    private static function load($kind)
    {
        if (!isset(self::$cache[$kind])) {
            $file = dirname(__FILE__) . '/../data/' . $kind . '.json';
            $rows = is_file($file) ? json_decode(file_get_contents($file), true) : null;
            if (!is_array($rows)) {
                throw new Exception('Chưa có danh mục ' . $kind . ' (chạy tools/build_catalog.py)');
            }
            $key = $kind === 'items' ? 'id' : 'htid';
            $map = array();
            foreach ($rows as $r) {
                $map[(int)$r[$key]] = $r['name'];
            }
            self::$cache[$kind] = array('rows' => $rows, 'map' => $map);
        }
        return self::$cache[$kind];
    }

    public static function items()
    {
        $c = self::load('items');
        return $c['rows'];
    }

    public static function heroes()
    {
        $c = self::load('heroes');
        return $c['rows'];
    }

    public static function itemName($id)
    {
        $c = self::load('items');
        $id = (int)$id;
        return isset($c['map'][$id]) ? $c['map'][$id] : null;
    }

    public static function heroName($htid)
    {
        $c = self::load('heroes');
        $htid = (int)$htid;
        return isset($c['map'][$htid]) ? $c['map'][$htid] : null;
    }

    public static function search($kind, $q, $limit = 30, $cat = null)
    {
        if ($kind !== 'items' && $kind !== 'heroes') {
            throw new InvalidArgumentException('kind phải là items hoặc heroes');
        }
        if ($cat !== null && $cat !== '' && ($kind !== 'items' || !self::isCategory($cat))) {
            throw new InvalidArgumentException('Nhóm vật phẩm không hợp lệ');
        }
        $c = self::load($kind);
        $key = $kind === 'items' ? 'id' : 'htid';
        $q = trim((string)$q);
        $limit = max(1, (int)$limit);
        $out = array();
        $isId = ctype_digit($q);
        foreach ($c['rows'] as $r) {
            if ($cat !== null && $cat !== '' && (!isset($r['cat']) || $r['cat'] !== $cat)) {
                continue;
            }
            $hit = ($q === '') ||
                ($isId && (int)$r[$key] === (int)$q) ||
                mb_stripos($r['name'], $q, 0, 'UTF-8') !== false;
            if ($hit) {
                $row = array($key => (int)$r[$key], 'name' => $r['name']);
                if ($kind === 'items' && isset($r['cat'])) {
                    $row['cat'] = $r['cat'];
                }
                $out[] = $row;
                if (count($out) >= $limit) {
                    break;
                }
            }
        }
        return $out;
    }

    public static function isCategory($cat)
    {
        foreach (self::$categories as $c) {
            if ($c[0] === $cat) {
                return true;
            }
        }
        return false;
    }

    public static function categories()
    {
        $count = array();
        foreach (self::items() as $r) {
            $k = isset($r['cat']) ? $r['cat'] : '';
            $count[$k] = isset($count[$k]) ? $count[$k] + 1 : 1;
        }
        $out = array();
        foreach (self::$categories as $c) {
            $out[] = array('key' => $c[0], 'label' => $c[1], 'note' => $c[2],
                'count' => isset($count[$c[0]]) ? $count[$c[0]] : 0);
        }
        return $out;
    }

    private static function loadGrants()
    {
        if (self::$grants === null) {
            $file = dirname(__FILE__) . '/../data/grants.json';
            $g = is_file($file) ? json_decode(file_get_contents($file), true) : null;
            if (!is_array($g)) {
                throw new Exception('Chưa có danh mục grants (chạy tools/build_catalog.py)');
            }
            self::$grants = $g;
        }
        return self::$grants;
    }

    public static function grants($type)
    {
        $g = self::loadGrants();
        if (!in_array($type, array('ride', 'decoration', 'pet', 'copet', 'title'), true)) {
            throw new InvalidArgumentException('type phải là ride, decoration, pet, copet hoặc title');
        }
        return isset($g[$type]) ? $g[$type] : array();
    }

    public static function grantName($type, $id)
    {
        $id = (int)$id;
        foreach (self::grants($type) as $r) {
            if ((int)$r['id'] === $id) {
                return $r['name'];
            }
        }
        return null;
    }
}
