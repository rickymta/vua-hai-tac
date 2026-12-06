#!/bin/bash
# Chạy toàn bộ test. NO_SYNC=1 để bỏ bước chép code vào container.
export MSYS_NO_PATHCONV=1
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FAIL=0

if [ "$NO_SYNC" != "1" ]; then
  bash "$ROOT/tools/sync.sh" || { echo "FAIL sync"; exit 1; }
fi

# Sinh danh mục vật phẩm/tướng (admin/data/*.json) trong vht-logic, sau khi sync.
docker exec -u pirate vht-logic python /home/pirate/admin/tools/build_catalog.py || { echo "FAIL build_catalog"; exit 1; }

PHP=/home/pirate/programs/php/bin/php
INI=/home/pirate/programs/php/lib/php.ini
for f in "$ROOT"/tests/php/*_test.php; do
  [ -e "$f" ] || continue
  echo "== $(basename "$f")"
  docker exec -u pirate vht-logic $PHP -c $INI "/home/pirate/admin/tests/php/$(basename "$f")" 2>&1 \
    | grep -v "PHP Startup"
  if [ "${PIPESTATUS[0]}" -ne 0 ]; then FAIL=1; fi
done

for f in "$ROOT"/tests/http/*_test.sh; do
  [ -e "$f" ] || continue
  echo "== $(basename "$f")"
  bash "$f" || FAIL=1
done

if [ "$FAIL" -ne 0 ]; then echo "CÓ TEST HỎNG"; exit 1; fi
echo "TẤT CẢ ĐỀU PASS"
