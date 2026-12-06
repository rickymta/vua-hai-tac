#!/bin/bash
# Chép admin/ vào các container đang chạy (vht-logic, vht-admin).
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && { pwd -W 2>/dev/null || pwd; })"
for c in vht-logic vht-admin; do
  if [ "$(docker inspect -f '{{.State.Running}}' "$c" 2>/dev/null)" != "true" ]; then
    echo "bỏ qua $c (không chạy)"
    continue
  fi
  docker exec "$c" rm -rf /home/pirate/admin || exit 1
  docker cp "$DIR" "$c:/home/pirate/admin" || exit 1
  docker exec "$c" mkdir -p /home/pirate/admin/log || exit 1
  docker exec "$c" chown -R 500:500 /home/pirate/admin || exit 1
  if [ "$c" = vht-logic ]; then
    # Module vhtadmin vào rpcfw của game (chạy nhiều lần được, giữ *.orig).
    docker exec "$c" sh /home/pirate/admin/tools/patch-rpcfw.sh || exit 1
    # admin/data/*.json bị gitignore nên bản chép từ máy có thể thiếu: sinh lại danh mục để trang chi tiết không hỏng.
    docker exec -u pirate "$c" python /home/pirate/admin/tools/build_catalog.py || exit 1
  fi
done
