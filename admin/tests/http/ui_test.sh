#!/bin/bash
# Giao diện tĩnh: trang chính, file vendor, không có URL ngoài.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
PUB="$DIR/../../public"
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
trap 'rm -f "$COOKIE_JAR" "$COOKIE_JAR.hdr" "$COOKIE_JAR.body"' EXIT

http GET / >"$COOKIE_JAR.body"; assert_eq 200 "$HTTP_STATUS" "GET /" || FAIL=1
INDEX="$(cat "$COOKIE_JAR.body")"
for ref in vendor/tabler/tabler.min.css vendor/tabler/tabler.min.js app.css app.js; do
  case "$INDEX" in *"$ref"*) echo "PASS index.html có $ref";; *) echo "FAIL index.html thiếu $ref"; FAIL=1;; esac
done

# mọi file trong vendor/ và 3 file của giao diện trả 200
for f in $(cd "$PUB" && find vendor -type f | sort) index.html app.js app.css; do
  http GET "/$f" >/dev/null; assert_eq 200 "$HTTP_STATUS" "GET /$f" || FAIL=1
done
[ -n "$(cd "$PUB" && find vendor -type f)" ] || { echo "FAIL vendor/ rỗng"; FAIL=1; }

# không có URL ngoài trong code của ta
for f in index.html app.js app.css; do
  bad="$(grep -nE 'https?://' "$PUB/$f" | grep -v localhost)"
  if [ -z "$bad" ]; then echo "PASS $f không có URL ngoài"; else echo "FAIL $f có URL ngoài: $bad"; FAIL=1; fi
done

# không có innerHTML/inline handler với dữ liệu
if grep -nE 'innerHTML|outerHTML|insertAdjacentHTML|document\.write| on[a-z]+=' "$PUB/app.js" "$PUB/index.html" >/dev/null; then
  echo "FAIL app.js/index.html dùng innerHTML hoặc inline handler"; FAIL=1
else echo "PASS không dùng innerHTML/inline handler"; fi

# kết quả "chưa xác nhận" hiện màu cảnh báo; ô "Cho phép hạ cấp"; thao tác tạm khoá; "Chưa mở"
for pat in 'res.unconfirmed' 'alert-warning' 'Cho phép hạ cấp' 'disabled_reason' 'Chưa mở' 'Chưa xác nhận'; do
  if grep -qF "$pat" "$PUB/app.js"; then echo "PASS app.js có $pat"; else echo "FAIL app.js thiếu $pat"; FAIL=1; fi
done

# cú pháp JS
if command -v node >/dev/null 2>&1; then
  if node --check "$(cygpath -m "$PUB/app.js" 2>/dev/null || echo "$PUB/app.js")"; then echo "PASS app.js đúng cú pháp"; else echo "FAIL app.js lỗi cú pháp"; FAIL=1; fi
else echo "BỎ QUA kiểm cú pháp (không có node)"; fi

exit $FAIL
