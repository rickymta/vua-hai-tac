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
for ref in vendor/tabler/tabler.min.css vendor/tabler/tabler.min.js app.css app.js activities.js; do
  case "$INDEX" in *"$ref"*) echo "PASS index.html có $ref";; *) echo "FAIL index.html thiếu $ref"; FAIL=1;; esac
done

# mọi file trong vendor/ và 3 file của giao diện trả 200
for f in $(cd "$PUB" && find vendor -type f | sort) index.html app.js app.css activities.js; do
  http GET "/$f" >/dev/null; assert_eq 200 "$HTTP_STATUS" "GET /$f" || FAIL=1
done
[ -n "$(cd "$PUB" && find vendor -type f)" ] || { echo "FAIL vendor/ rỗng"; FAIL=1; }

# không có URL ngoài trong code của ta
for f in index.html app.js app.css activities.js; do
  bad="$(grep -nE 'https?://' "$PUB/$f" | grep -v localhost)"
  if [ -z "$bad" ]; then echo "PASS $f không có URL ngoài"; else echo "FAIL $f có URL ngoài: $bad"; FAIL=1; fi
done

# không có innerHTML/inline handler với dữ liệu
if grep -nE 'innerHTML|outerHTML|insertAdjacentHTML|document\.write| on[a-z]+=' "$PUB/app.js" "$PUB/index.html" "$PUB/activities.js" >/dev/null; then
  echo "FAIL app.js/index.html/activities.js dùng innerHTML hoặc inline handler"; FAIL=1
else echo "PASS không dùng innerHTML/inline handler"; fi

# kết quả "chưa xác nhận" hiện màu cảnh báo; ô "Cho phép hạ cấp"; thao tác tạm khoá; "Chưa mở"
for pat in 'res.unconfirmed' 'alert-warning' 'Cho phép hạ cấp' 'disabled_reason' 'Chưa mở' 'Chưa xác nhận'; do
  if grep -qF "$pat" "$PUB/app.js"; then echo "PASS app.js có $pat"; else echo "FAIL app.js thiếu $pat"; FAIL=1; fi
done

# cache: trang và mã nguồn giao diện luôn kiểm lại (no-cache); vendor vẫn được cache; index.html gắn ?v=
for path in / /index.html /app.js /app.css; do
  http GET "$path" >/dev/null
  if printf '%s' "$HTTP_HEADERS" | tr -d '' | grep -qi '^Cache-Control: no-cache$'; then echo "PASS GET $path có Cache-Control: no-cache"; else echo "FAIL GET $path thiếu Cache-Control: no-cache"; FAIL=1; fi
done
http GET /vendor/tabler/tabler.min.css >/dev/null
if printf '%s' "$HTTP_HEADERS" | grep -qi '^Cache-Control: no-cache'; then echo "FAIL vendor không được no-cache"; FAIL=1; else echo "PASS vendor giữ cache mặc định"; fi
case "$INDEX" in *'app.js?v='*) echo "PASS index.html có app.js?v=";; *) echo "FAIL index.html thiếu app.js?v="; FAIL=1;; esac
case "$INDEX" in *'app.css?v='*) echo "PASS index.html có app.css?v=";; *) echo "FAIL index.html thiếu app.css?v="; FAIL=1;; esac
for pat in "'#/cards'" "Thẻ nạp" "Không có tài khoản portal" "Sao chép tất cả" "card_export.php" "card_disable.php" "card_batch.php" "Khoá thẻ"; do
  if grep -qF "$pat" "$PUB/app.js"; then echo "PASS app.js có $pat"; else echo "FAIL app.js thiếu $pat"; FAIL=1; fi
done

# nhóm vật phẩm và tab "Cấp thẳng"
for pat in 'kind=categories' 'grant_ride' 'Cấp thẳng' 'kind=grant' grant_title; do
  if grep -qF "$pat" "$PUB/app.js"; then echo "PASS app.js có $pat"; else echo "FAIL app.js thiếu $pat"; FAIL=1; fi
done
case "$INDEX" in *'app.js?v=20261209a'*) echo "PASS index.html có app.js?v=20261209a";; *) echo "FAIL index.html thiếu app.js?v=20261209a"; FAIL=1;; esac
# trang "Hoạt động" (file riêng activities.js, nối qua window.VHT)
case "$INDEX" in *'activities.js?v=20261207d'*) echo "PASS index.html có activities.js?v=20261207d";; *) echo "FAIL index.html thiếu activities.js?v=20261207d"; FAIL=1;; esac
for pat in "'#/activities'" 'window.VHT = ' 'window.VHT_ACTIVITIES'; do
  if grep -qF "$pat" "$PUB/app.js"; then echo "PASS app.js có $pat"; else echo "FAIL app.js thiếu $pat"; FAIL=1; fi
done
for pat in 'api/activities.php' 'Khôi phục mặc định' 'Chốt kỳ' 'window.VHT_ACTIVITIES'; do
  if grep -qF "$pat" "$PUB/activities.js"; then echo "PASS activities.js có $pat"; else echo "FAIL activities.js thiếu $pat"; FAIL=1; fi
done
case "$INDEX" in *'app.css?v=20261207b'*) echo "PASS index.html có app.css?v=20261207b";; *) echo "FAIL index.html thiếu app.css?v=20261207b"; FAIL=1;; esac

# cú pháp JS
if command -v node >/dev/null 2>&1; then
  if node --check "$(cygpath -m "$PUB/app.js" 2>/dev/null || echo "$PUB/app.js")"; then echo "PASS app.js đúng cú pháp"; else echo "FAIL app.js lỗi cú pháp"; FAIL=1; fi
  if node --check "$(cygpath -m "$PUB/activities.js" 2>/dev/null || echo "$PUB/activities.js")"; then echo "PASS activities.js đúng cú pháp"; else echo "FAIL activities.js lỗi cú pháp"; FAIL=1; fi
else echo "BỎ QUA kiểm cú pháp (không có node)"; fi

exit $FAIL
