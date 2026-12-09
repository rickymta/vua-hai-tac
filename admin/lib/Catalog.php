<?php
// Danh mục tên vật phẩm / tướng / cấp thẳng, đọc từ admin/data/*.json (sinh bởi tools/build_catalog.py).
// Tên lấy từ dữ liệu client (xmls.txt); mục có "nc" là mục máy chủ có mà client không có.
class Catalog
{
    const NOT_IN_CLIENT = 'không có ở client';
    const PYTHON = '/usr/bin/python';

    private static $cache = array();
    private static $grants = null;
    private static $checked = false;
    private static $foldMap = null;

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
            self::refreshIfStale();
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

    // Thông tin lần sinh danh mục gần nhất (data/meta.json do tools/build_catalog.py ghi), kèm stale = nguồn đã đổi.
    public static function meta()
    {
        $file = dirname(__FILE__) . '/../data/meta.json';
        $m = is_file($file) ? json_decode(file_get_contents($file), true) : null;
        if (!is_array($m)) {
            return null;
        }
        $m['stale'] = self::changedDeps($m) !== array();
        return $m;
    }

    // Đường dẫn nguồn (xmls.txt của client, btstore) có kích thước/mtime khác lúc sinh danh mục.
    private static function changedDeps(array $meta)
    {
        $out = array();
        $deps = isset($meta['deps']) && is_array($meta['deps']) ? $meta['deps'] : array();
        foreach ($deps as $path => $st) {
            clearstatcache(true, $path);
            $size = @filesize($path);
            $mtime = @filemtime($path);
            if ($size === false || $mtime === false) {
                continue; // nguồn tạm thiếu (vd. đang được chép lại): giữ danh mục cũ
            }
            if ((int)$st[0] !== $size || (int)$st[1] !== $mtime) {
                $out[] = $path;
            }
        }
        return $out;
    }

    // Nguồn đổi (session khác sửa xmls.txt hay btstore) thì sinh lại danh mục ở nền, mỗi phút tối đa một lần.
    // Yêu cầu hiện tại vẫn dùng danh mục cũ; build_catalog.py --if-stale so md5, khoá file nên chạy chồng vô hại.
    private static function refreshIfStale()
    {
        if (self::$checked) {
            return;
        }
        self::$checked = true;
        $dir = dirname(__FILE__) . '/..';
        $file = $dir . '/data/meta.json';
        $m = is_file($file) ? json_decode(file_get_contents($file), true) : null;
        if (!is_array($m) || self::changedDeps($m) === array()) {
            return;
        }
        $mark = $dir . '/data/.rebuild';
        if (is_file($mark) && time() - (int)@filemtime($mark) < 60) {
            return;
        }
        if (!@touch($mark) || !is_file(self::PYTHON) || !function_exists('exec')) {
            return;
        }
        $log = is_dir($dir . '/log') ? $dir . '/log/catalog-build.log' : '/dev/null';
        @exec('nohup ' . self::PYTHON . ' ' . escapeshellarg($dir . '/tools/build_catalog.py') . ' --if-stale >> '
            . escapeshellarg($log) . ' 2>&1 < /dev/null &');
    }

    // Chuỗi để so khớp: chữ thường, bỏ dấu tiếng Việt (cả dạng dựng sẵn lẫn tổ hợp), _ và khoảng trắng liền nhau thành 1 dấu cách.
    public static function fold($s)
    {
        if (self::$foldMap === null) {
            $groups = array(
                'a' => 'àáảãạăằắẳẵặâầấẩẫậ', 'e' => 'èéẻẽẹêềếểễệ', 'i' => 'ìíỉĩị', 'o' => 'òóỏõọôồốổỗộơờớởỡợ',
                'u' => 'ùúủũụưừứửữự', 'y' => 'ỳýỷỹỵ', 'd' => 'đ',
            );
            self::$foldMap = array();
            foreach ($groups as $to => $chars) {
                foreach (preg_split('//u', $chars, -1, PREG_SPLIT_NO_EMPTY) as $ch) {
                    self::$foldMap[$ch] = $to;
                }
            }
        }
        $s = strtr(mb_strtolower((string)$s, 'UTF-8'), self::$foldMap);
        $s = preg_replace('/\p{Mn}+/u', '', $s);
        return trim(preg_replace('/[\s_]+/u', ' ', $s));
    }

    // Điểm khớp của một dòng với câu tìm (nhỏ = khớp tốt hơn), null nếu không khớp. $q đã fold, $raw là chữ thường có dấu.
    // 0 đúng id, 1 trùng tên, 2 đầu tên, 3 đầu một từ, 4 chứa, 5 đủ mọi từ (thứ tự bất kỳ), 6 khớp tên phụ.
    // Cộng 0.5 khi chỉ khớp lúc đã bỏ dấu (gõ đúng dấu thì lên trước).
    private static function score(array $r, $idKey, $q, $raw, $isId)
    {
        if ($isId && (int)$r[$idKey] === (int)$q) {
            return 0;
        }
        $f = self::fold($r['name']);
        $tier = null;
        if ($f === $q) {
            $tier = 1;
        } elseif (strpos($f, $q) === 0) {
            $tier = 2;
        } elseif (strpos(' ' . $f, ' ' . $q) !== false) {
            $tier = 3;
        } elseif (strpos($f, $q) !== false) {
            $tier = 4;
        } else {
            $all = true;
            foreach (explode(' ', $q) as $w) {
                if ($w !== '' && strpos($f, $w) === false) {
                    $all = false;
                    break;
                }
            }
            if ($all && strpos($q, ' ') !== false) {
                $tier = 5;
            }
        }
        if ($tier === null) {
            foreach (isset($r['a']) ? $r['a'] : array() as $alias) {
                if (strpos(self::fold($alias), $q) !== false) {
                    return 6;
                }
            }
            return null;
        }
        $accent = mb_stripos(preg_replace('/[\s_]+/u', ' ', $r['name']), $raw, 0, 'UTF-8') !== false;
        return $tier + ($accent ? 0 : 0.5);
    }

    // Tìm trong một danh sách dòng: q rỗng = mọi dòng theo thứ tự id; có q thì xếp theo điểm khớp rồi id.
    private static function match(array $rows, $idKey, $q, $limit, $filter = null)
    {
        $raw = trim(preg_replace('/[\s_]+/u', ' ', mb_strtolower(trim((string)$q), 'UTF-8')));
        $fq = self::fold($q);
        $limit = max(1, (int)$limit);
        $isId = ctype_digit($fq);
        $hits = array();
        foreach ($rows as $i => $r) {
            if ($filter !== null && !call_user_func($filter, $r)) {
                continue;
            }
            if ($fq === '') {
                $hits[] = array(0, $i, $r);
                if (count($hits) >= $limit) {
                    break;
                }
                continue;
            }
            $s = self::score($r, $idKey, $fq, $raw, $isId);
            if ($s !== null) {
                $hits[] = array($s, $i, $r);
            }
        }
        usort($hits, function ($a, $b) {
            if ($a[0] != $b[0]) {
                return $a[0] < $b[0] ? -1 : 1;
            }
            return $a[1] - $b[1];
        });
        $out = array();
        foreach (array_slice($hits, 0, $limit) as $h) {
            $out[] = $h[2];
        }
        return $out;
    }

    // Dòng trả cho API: thêm note khi mục không có ở dữ liệu client.
    private static function apiRow(array $r, $idKey, array $extra)
    {
        $row = array($idKey => (int)$r[$idKey], 'name' => $r['name']);
        foreach ($extra as $k) {
            if (isset($r[$k])) {
                $row[$k] = is_numeric($r[$k]) ? (int)$r[$k] : $r[$k];
            }
        }
        if (!empty($r['nc'])) {
            $row['note'] = self::NOT_IN_CLIENT;
        }
        return $row;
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
        $filter = null;
        if ($cat !== null && $cat !== '') {
            $filter = function ($r) use ($cat) {
                return isset($r['cat']) && $r['cat'] === $cat;
            };
        }
        $out = array();
        foreach (self::match($c['rows'], $key, $q, $limit, $filter) as $r) {
            $out[] = self::apiRow($r, $key, $kind === 'items' ? array('cat') : array());
        }
        return $out;
    }

    // Tìm trong danh mục cấp thẳng (ride, decoration, pet, copet, title), cùng cách so khớp như search.
    public static function searchGrants($type, $q, $limit = 30)
    {
        $out = array();
        foreach (self::match(self::grants($type), 'id', $q, $limit) as $r) {
            $out[] = self::apiRow($r, 'id', array('item'));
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
            self::refreshIfStale();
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
