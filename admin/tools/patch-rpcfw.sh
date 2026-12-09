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

# Mỗi file game được vá trên một bản sao tạm cùng thư mục (cùng chủ/quyền), kiểm bằng grep và php -l trên bản tạm,
# rồi mới mv đè (đổi tên nguyên tử). Có lỗi thì xoá bản tạm, file thật giữ nguyên, thoát mã khác 0.
TMP=
cleanup() { [ -z "$TMP" ] || rm -f "$TMP"; }
die() { cleanup; echo "patch-rpcfw: $1" >&2; exit 1; }

# lint FILE: php -l báo "No syntax errors". php CLI trong vht-logic dùng gần 1 GB bộ nhớ lúc khởi động và thỉnh thoảng
# thoát mã 254 mà không in gì (khoảng 1/40 lần): thử lại tối đa 3 lần. Lỗi cú pháp thật thì cả 3 lần đều hỏng.
lint() {
  for _ in 1 2 3; do
    if "$PHP" -c "$INI" -l "$1" 2>/dev/null | grep -q '^No syntax errors'; then
      return 0
    fi
  done
  return 1
}

# publish FILE: kiểm bản tạm $TMP rồi thay file thật.
publish() {
  [ "$(grep -c "vhtadmin" "$TMP")" = 1 ] || die "bản vá không có đúng một dòng vhtadmin: $1 (file thật giữ nguyên)"
  lint "$TMP" || die "php -l lỗi trên bản vá: $1 (file thật giữ nguyên)"
  keep "$1"
  mv "$TMP" "$1" || die "không thay được file: $1"
  TMP=
}

[ -f "$SRC/VhtAdmin.class.php" ] || die "thiếu $SRC/VhtAdmin.class.php"
mkdir -p "$R/module/vhtadmin"
cp "$SRC"/*.php "$R/module/vhtadmin/"

f=$R/def/Classes.def.php
if ! grep -q "'vhtadmin'" "$f"; then
  E=$(eol "$f")
  [ "$(grep -c "^  'user' => 'module/user/User\.class\.php',$E\$" "$f")" = 1 ] || die "không tìm thấy đúng một dòng 'user' trong $f"
  TMP=$f.vhttmp.$$
  cp -p "$f" "$TMP"
  sed -i "/^  'user' => 'module\/user\/User\.class\.php',$E\$/a\
\  'vhtadmin' => 'module/vhtadmin/VhtAdmin.class.php',$E" "$TMP"
  publish "$f"
fi
[ "$(grep -c "vhtadmin" "$f")" = 1 ] || die "$f không có đúng một dòng vhtadmin"

f=$R/conf/Framework.cfg.php
E=$(eol "$f")
PRIV="'vhtadmin' => array('addSecondary' => true, 'addStars' => true, 'addHero' => true, 'reset' => true, 'setLevel' => true, 'sendItems' => true, 'grant' => true, 'openBagGrids' => true),"
if ! grep -q "'vhtadmin'" "$f"; then
  [ "$(grep -c "^	static \\\$ARR_PRIVATE_METHOD = array ($E\$" "$f")" = 1 ] || die "không tìm thấy đúng một dòng ARR_PRIVATE_METHOD trong $f"
  TMP=$f.vhttmp.$$
  cp -p "$f" "$TMP"
  sed -i "/^	static \\\$ARR_PRIVATE_METHOD = array ($E\$/a\
\			$PRIV$E" "$TMP"
  publish "$f"
elif ! grep -qF "$PRIV" "$f"; then
  # Dòng cũ (danh sách hàm khác danh sách mới) đã có: thay cả dòng bằng danh sách mới.
  [ "$(grep -c "'vhtadmin' =>" "$f")" = 1 ] || die "không có đúng một dòng 'vhtadmin' => trong $f"
  TMP=$f.vhttmp.$$
  cp -p "$f" "$TMP"
  sed -i "/'vhtadmin' =>/c\
\			$PRIV$E" "$TMP"
  publish "$f"
fi
[ "$(grep -c "vhtadmin" "$f")" = 1 ] || die "$f không có đúng một dòng vhtadmin"

for f in "$R/def/Classes.def.php" "$R/conf/Framework.cfg.php" "$R/module/vhtadmin/VhtAdmin.class.php"; do
  lint "$f" || die "php -l lỗi: $f"
done

if [ "$(id -u)" = 0 ]; then
  chown -R 500:500 "$R/module/vhtadmin" "$R/def/Classes.def.php" "$R/conf/Framework.cfg.php"
fi
echo "patch-rpcfw: done"
