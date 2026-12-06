<?php
// Danh mục tên vật phẩm / tướng, đọc từ admin/data/*.json (sinh bởi tools/build_catalog.py).
class Catalog
{
    private static $cache = array();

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

    public static function search($kind, $q, $limit = 30)
    {
        if ($kind !== 'items' && $kind !== 'heroes') {
            throw new InvalidArgumentException('kind phải là items hoặc heroes');
        }
        $c = self::load($kind);
        $key = $kind === 'items' ? 'id' : 'htid';
        $q = trim((string)$q);
        $limit = max(1, (int)$limit);
        $out = array();
        $isId = ctype_digit($q);
        foreach ($c['rows'] as $r) {
            $hit = ($q === '') ||
                ($isId && (int)$r[$key] === (int)$q) ||
                mb_stripos($r['name'], $q, 0, 'UTF-8') !== false;
            if ($hit) {
                $out[] = array($key => (int)$r[$key], 'name' => $r['name']);
                if (count($out) >= $limit) {
                    break;
                }
            }
        }
        return $out;
    }
}
