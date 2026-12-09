#!/bin/bash
# Chép admin/ vào các container đang chạy (vht-logic, vht-admin) theo kiểu nguyên tử:
# chép vào admin.new, sinh danh mục trên bản mới, rồi mới đổi tên thay bản đang chạy.
# Lỗi trước bước đổi tên: xoá admin.new, bản đang chạy giữ nguyên, thoát khác 0.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && { pwd -W 2>/dev/null || pwd; })"
LIVE=/home/pirate/admin
NEW=/home/pirate/admin.new
OLD=/home/pirate/admin.old

fail() {
  docker exec "$1" rm -rf "$NEW" >/dev/null 2>&1
  echo "LỖI đồng bộ $1: $2 (bản đang chạy giữ nguyên)" >&2
  exit 1
}

# Danh mục admin lấy tên từ xmls.txt của client trong vht-logic. Người chơi tải bản ở vht-web: hai bản lệch nhau
# thì danh mục sẽ khác tên trong game, nên cảnh báo (không tự chép, để session đang sửa xmls.txt quyết định).
XMLS=/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt
md5_of() { docker exec "$1" md5sum "$XMLS" 2>/dev/null | cut -d' ' -f1; }
if [ "$(docker inspect -f '{{.State.Running}}' vht-web 2>/dev/null)" = "true" ]; then
  W=$(md5_of vht-web); L=$(md5_of vht-logic)
  if [ -n "$W" ] && [ -n "$L" ] && [ "$W" != "$L" ]; then
    echo "CẢNH BÁO: xmls.txt ở vht-web ($W) khác vht-logic ($L); danh mục admin sinh từ bản của vht-logic." >&2
    echo "  Chép bản đúng vào cả hai: docker cp assets/T9NuoYa/assets/xmls/xmls.txt <container>:$XMLS" >&2
  fi
fi

for c in vht-logic vht-admin; do
  if [ "$(docker inspect -f '{{.State.Running}}' "$c" 2>/dev/null)" != "true" ]; then
    echo "bỏ qua $c (không chạy)"
    continue
  fi
  docker exec "$c" rm -rf "$NEW" "$OLD" || fail "$c" "không dọn được thư mục tạm"
  docker cp "$DIR" "$c:$NEW" || fail "$c" "docker cp thất bại"
  # Giữ dữ liệu sinh ra và log của bản đang chạy (data/*.json bị gitignore, log do server ghi).
  docker exec "$c" sh -c "mkdir -p $NEW/data $NEW/log && { ls $LIVE/data/*.json >/dev/null 2>&1 && cp -a $LIVE/data/*.json $NEW/data/ || true; } && { [ -d $LIVE/log ] && cp -a $LIVE/log/. $NEW/log/ || true; }" \
    || fail "$c" "không mang được data/log sang bản mới"
  docker exec "$c" chown -R 500:500 "$NEW" || fail "$c" "chown thất bại"
  if [ "$c" = vht-logic ]; then
    # Sinh lại danh mục ngay trên bản mới (script tự suy ra thư mục data từ vị trí của nó). Tên lấy từ xmls.txt
    # của client; về sau Catalog.php tự sinh lại ở nền khi xmls.txt hoặc btstore đổi (so với data/meta.json).
    docker exec -u pirate "$c" python "$NEW/tools/build_catalog.py" || fail "$c" "build_catalog thất bại"
    docker exec "$c" sh -c "ls $NEW/data/items.json $NEW/data/heroes.json $NEW/data/grants.json $NEW/data/meta.json >/dev/null" \
      || fail "$c" "thiếu data/*.json sau build_catalog"
  fi
  # Đổi tên: cửa sổ ngắn nhất có thể.
  docker exec "$c" sh -c "mv $LIVE $OLD && mv $NEW $LIVE; r=\$?; rm -rf $OLD; exit \$r" \
    || { docker exec "$c" sh -c "[ -d $LIVE ] || mv $OLD $LIVE"; fail "$c" "đổi tên thư mục thất bại"; }
  if [ "$c" = vht-logic ]; then
    # Module vhtadmin vào rpcfw của game (chạy nhiều lần được, giữ *.orig).
    docker exec "$c" sh /home/pirate/admin/tools/patch-rpcfw.sh || exit 1
  fi
done
