#!/bin/bash
# Hạ tầng service admin: cổng 8080, pool php-fpm riêng, cổng game không lộ trang quản trị.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
LOGIC="$(docker exec vht-web sh -c '. /etc/vht-split.env; echo $LOGIC' 2>/dev/null)"

http GET / >/dev/null; assert_eq 200 "$HTTP_STATUS" "GET / qua vht-admin" || FAIL=1
body="$(http GET /api/ping.php)"
assert_eq 200 "$HTTP_STATUS" "GET /api/ping.php trạng thái" || FAIL=1
assert_eq '{"ok":true}' "$body" "GET /api/ping.php nội dung" || FAIL=1

code="$(curl -s -m 20 -o /dev/null -w '%{http_code}' http://127.0.0.1/_admincp_v4/)"
assert_eq 404 "$code" "cổng game chặn /_admincp_v4/" || FAIL=1
code="$(curl -s -m 20 -o /dev/null -w '%{http_code}' http://127.0.0.1/)"
assert_eq 200 "$code" "cổng game vẫn vào được" || FAIL=1

# vht-web (không phải IP admin): kết nối được nhưng php-fpm đóng, không có STDOUT
n="$(docker exec -i vht-web python - "$LOGIC" 5556 /home/pirate/admin/api/ping.php < "$DIR/fcgi_probe.py" | tr -d '' | head -1)"
assert_eq 0 "$n" "pool admin từ chối vht-web (đã kết nối, 0 byte)" || FAIL=1
# đối chứng: từ vht-admin có phản hồi chứa {"ok":true}
res="$(docker exec -i vht-admin python - "$LOGIC" 5556 /home/pirate/admin/api/ping.php < "$DIR/fcgi_probe.py" | tr -d '')"
n="$(echo "$res" | head -1)"
if [[ "$n" =~ ^[0-9]+$ ]] && [ "$n" -gt 0 ] && [[ "$res" == *'{"ok":true}'* ]]; then echo "PASS pool admin nhận vht-admin"; else echo "FAIL pool admin nhận vht-admin (nhận '$res')"; FAIL=1; fi

p="$(docker port vht-admin 8080 2>/dev/null | head -1)"
assert_eq 127.0.0.1:${VHT_ADMIN_PORT:-8080} "$p" "cổng admin chỉ bind 127.0.0.1" || FAIL=1
exit $FAIL
