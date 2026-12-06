#!/bin/sh
# Đưa module vhtadmin (đường ghi 3 của trang quản trị) vào rpcfw của game:
#   - chép admin/rpcfw/module/vhtadmin/ vào rpcfw/module/vhtadmin/;
#   - khai báo lớp trong def/Classes.def.php (một dòng sau dòng 'user');
#   - khai báo các hàm là private trong conf/Framework.cfg.php (mục đầu của $ARR_PRIVATE_METHOD),
#     để chỉ lệnh từ cổng private của lcserver mới gọi được.
# Chạy nhiều lần được (kiểm bằng grep); bản *.orig là bản trước lần vá đầu tiên.
# Dùng lúc build (docker/patch-for-split.sh) và sau khi chép code vào vht-logic (admin/tools/sync.sh).
set -eu
P=${VHT_HOME:-/home/pirate}
SRC=$P/admin/rpcfw/module/vhtadmin
R=$P/rpcfw
PHP=$P/programs/php/bin/php
INI=$P/programs/php/lib/php.ini

keep() { [ -f "$1.orig" ] || cp -p "$1" "$1.orig"; }

# Hai file gốc của game dùng CRLF: dòng chèn thêm dùng cùng kiểu xuống dòng với file.
CR=$(printf '\r')
eol() { if grep -q "$CR\$" "$1"; then printf '%s' "$CR"; fi; }

[ -f "$SRC/VhtAdmin.class.php" ]
mkdir -p "$R/module/vhtadmin"
cp "$SRC"/*.php "$R/module/vhtadmin/"

f=$R/def/Classes.def.php
if ! grep -q "'vhtadmin'" "$f"; then
  E=$(eol "$f")
  [ "$(grep -c "^  'user' => 'module/user/User\.class\.php',$E\$" "$f")" = 1 ]
  keep "$f"
  sed -i "/^  'user' => 'module\/user\/User\.class\.php',$E\$/a\\
  'vhtadmin' => 'module/vhtadmin/VhtAdmin.class.php',$E" "$f"
fi
[ "$(grep -c "vhtadmin" "$f")" = 1 ]

f=$R/conf/Framework.cfg.php
E=$(eol "$f")
PRIV="'vhtadmin' => array('addSecondary' => true, 'addStars' => true, 'addHero' => true, 'reset' => true, 'setLevel' => true, 'sendItems' => true),"
if ! grep -q "'vhtadmin'" "$f"; then
  [ "$(grep -c "^	static \\\$ARR_PRIVATE_METHOD = array ($E\$" "$f")" = 1 ]
  keep "$f"
  sed -i "/^	static \\\$ARR_PRIVATE_METHOD = array ($E\$/a\
\			$PRIV$E" "$f"
elif ! grep -q "'sendItems'" "$f"; then
  # Dòng cũ (thiếu hàm mới) đã có: thay cả dòng bằng danh sách mới.
  [ "$(grep -c "'vhtadmin' =>" "$f")" = 1 ]
  keep "$f"
  sed -i "/'vhtadmin' =>/c\
\			$PRIV$E" "$f"
fi
[ "$(grep -c "vhtadmin" "$f")" = 1 ]

for f in "$R/def/Classes.def.php" "$R/conf/Framework.cfg.php" "$R/module/vhtadmin/VhtAdmin.class.php"; do
  "$PHP" -c "$INI" -l "$f" 2>/dev/null | grep -q '^No syntax errors' || { echo "patch-rpcfw: php -l lỗi: $f" >&2; exit 1; }
done

if [ "$(id -u)" = 0 ]; then
  chown -R 500:500 "$R/module/vhtadmin" "$R/def/Classes.def.php" "$R/conf/Framework.cfg.php"
fi
echo "patch-rpcfw: done"
