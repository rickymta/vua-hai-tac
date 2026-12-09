#!/bin/bash
# API trang "Hoạt động": đăng nhập, CSRF, kiểm dữ liệu, lưu/khôi phục lịch (festivalmall), nhật ký admin.
# Không thử "Chốt kỳ" thành công vì thao tác đó gửi thưởng thật.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
PHP=/home/pirate/programs/php/bin/php
INI=/home/pirate/programs/php/lib/php.ini
USER_T=t_test_act
PW=matkhau123
MYSQL="/home/pirate/programs/mysql/bin/mysql -uroot -S /home/pirate/programs/mysql/var/mysql.sock"
KEY=festivalmall

sql() {
  docker exec vht-db $MYSQL -N -B -e "$1" vht_admin
}
cli() {
  printf '%s\n%s\n' "$2" "$2" | docker exec -i -u pirate vht-logic $PHP -c $INI /home/pirate/admin/bin/admin-user.php "$1" "$USER_T" 2>&1 | grep -v "PHP Startup"
}
cleanup() {
  # Trả lịch về mặc định phòng khi test hỏng giữa chừng.
  if [ -n "$CSRF" ]; then http POST /api/activities.php "{\"action\":\"reset\",\"key\":\"$KEY\"}" >/dev/null 2>&1; fi
  sql "DELETE FROM admin_user WHERE username LIKE 't\\_test\\_%'; DELETE FROM admin_log WHERE admin_username LIKE 't\\_test\\_%';" >/dev/null 2>&1
  if [ -n "$SESSION_LOG" ] && [ -s "$SESSION_LOG" ]; then
    ids="$(sort -u "$SESSION_LOG" | sed "s/.*/'&'/" | paste -sd, -)"
    sql "DELETE FROM admin_session WHERE id IN ($ids)" >/dev/null 2>&1
  fi
  rm -f "$COOKIE_JAR" "$COOKIE_JAR.hdr" "$COOKIE_JAR.body" "$SESSION_LOG"
}
call() { http "$@" >"$COOKIE_JAR.body"; BODY="$(cat "$COOKIE_JAR.body")"; }
jget() { echo "$2" | sed -n "s/.*\"$1\":\"\\([^\"]*\\)\".*/\\1/p"; }
has() { case "$2" in *"$1"*) echo "PASS $3";; *) echo "FAIL $3 (${2:0:300})"; FAIL=1;; esac; }

CSRF=""
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
SESSION_LOG="$COOKIE_JAR.sess"; : >"$SESSION_LOG"
trap cleanup EXIT
sql "DELETE FROM admin_user WHERE username = '$USER_T'; DELETE FROM admin_log WHERE admin_username = '$USER_T';" >/dev/null 2>&1
cli add "$PW" >/dev/null

http GET /api/activities.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "activities khi chưa đăng nhập" || FAIL=1
http POST /api/activities.php '{"action":"reset","key":"festivalmall"}' >/dev/null
assert_eq 401 "$HTTP_STATUS" "POST khi chưa đăng nhập" || FAIL=1

call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"
CSRF="$(jget csrf "$BODY")"
if [ -z "$CSRF" ]; then echo "FAIL không lấy được csrf"; exit 1; fi

call GET /api/activities.php; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "GET danh mục" || FAIL=1
for k in '"rows":[' '"now":' '"server_open":' '"key":"bounty"' '"key":"weekcard"' '"key":"festivalmall"' '"state":"fixed"' '"state":"unmanaged"'; do
  has "$k" "$body" "danh mục có $k"
done

SAVED="$CSRF"; CSRF=""
http POST /api/activities.php '{"action":"reset","key":"festivalmall"}' >/dev/null
assert_eq 403 "$HTTP_STATUS" "POST thiếu CSRF" || FAIL=1
CSRF="$SAVED"

http POST /api/activities.php '{"action":"save","key":"BAD KEY"}' >/dev/null; assert_eq 422 "$HTTP_STATUS" "mã hoạt động sai dạng" || FAIL=1
http POST /api/activities.php '{"action":"drop","key":"festivalmall"}' >/dev/null; assert_eq 422 "$HTTP_STATUS" "thao tác lạ" || FAIL=1
http POST /api/activities.php '{"action":"save","key":"khong_co"}' >/dev/null; assert_eq 404 "$HTTP_STATUS" "hoạt động không có" || FAIL=1
call POST /api/activities.php '{"action":"save","key":"secondpay","cfg":{"enabled":1,"start":"20261201000000","end":"20261231000000"}}'
assert_eq 422 "$HTTP_STATUS" "chưa nối lịch thì chỉ xem" || FAIL=1
call POST /api/activities.php '{"action":"settle","key":"festivalmall"}'
assert_eq 422 "$HTTP_STATUS" "chốt kỳ hoạt động không xếp hạng" || FAIL=1

for bad in \
  '{"enabled":1,"start":"20261231000000","end":"20261201000000"}' \
  '{"enabled":1,"start":"2026-12-01","end":"20261231000000"}' \
  '{"enabled":1,"start":"20261201000000","end":""}' \
  '{"enabled":1,"start":"20261201000000","cycle":"daily"}' \
  '{"enabled":1,"start":"20261201000000","cycle":"weekly","duration":60}' \
  '{"enabled":1,"start":"20261201000000","cycle":"weekly","duration":900000}'; do
  call POST /api/activities.php "{\"action\":\"save\",\"key\":\"$KEY\",\"cfg\":$bad}"
  assert_eq 422 "$HTTP_STATUS" "từ chối $bad" || FAIL=1
done
has '"code":"unprocessable"' "$BODY" "422 có mã lỗi"
call POST /api/activities.php '{"action":"save","key":"weekcard","cfg":{"enabled":1,"start":"20261201000000","end":"20261231000000","day_reward":{"999999999":1}}}'
assert_eq 422 "$HTTP_STATUS" "vật phẩm không có trong danh mục" || FAIL=1

# Tắt Thương thành lễ hội -> trạng thái off; bật lại theo tuần -> open/scheduled; khôi phục mặc định.
call POST /api/activities.php "{\"action\":\"save\",\"key\":\"$KEY\",\"cfg\":{\"enabled\":0,\"start\":\"20160207100000\",\"end\":\"20990214235959\"}}"
assert_eq 200 "$HTTP_STATUS" "lưu: tắt" || FAIL=1
has '"state":"off"' "$BODY" "trạng thái off sau khi tắt"
has '"overridden":true' "$BODY" "đánh dấu đã ghi đè"
V1="$(echo "$BODY" | grep -o '"version":[0-9]*' | head -n 1 | sed 's/.*://')"

call POST /api/activities.php "{\"action\":\"save\",\"key\":\"$KEY\",\"cfg\":{\"enabled\":1,\"start\":\"20261130100000\",\"cycle\":\"weekly\",\"duration\":432000}}"
assert_eq 200 "$HTTP_STATUS" "lưu: lặp theo tuần" || FAIL=1
has '"cycle":"weekly"' "$BODY" "cfg có chu kỳ tuần"
case "$BODY" in *'"state":"open"'*|*'"state":"scheduled"'*) echo "PASS trạng thái open/scheduled";; *) echo "FAIL trạng thái tuần (${BODY:0:300})"; FAIL=1;; esac
V2="$(echo "$BODY" | grep -o '"version":[0-9]*' | head -n 1 | sed 's/.*://')"
assert_eq "$((V1 + 1))" "$V2" "version tăng 1 mỗi lần lưu" || FAIL=1

call POST /api/activities.php "{\"action\":\"reset\",\"key\":\"$KEY\"}"
assert_eq 200 "$HTTP_STATUS" "khôi phục mặc định" || FAIL=1
has '"overridden":false' "$BODY" "hết ghi đè sau khi khôi phục"
has '"state":"open"' "$BODY" "mặc định đang mở"

LOGS="$(sql "SELECT action, result FROM admin_log WHERE admin_username = '$USER_T' ORDER BY id")"
assert_eq 2 "$(printf '%s\n' "$LOGS" | grep -c 'activity_save.ok')" "2 dòng nhật ký lưu thành công" || FAIL=1
assert_eq 1 "$(printf '%s\n' "$LOGS" | grep -c 'activity_reset.ok')" "1 dòng nhật ký khôi phục" || FAIL=1
assert_eq 1 "$(printf '%s\n' "$LOGS" | grep -c 'activity_settle.error')" "chốt kỳ bị từ chối có nhật ký lỗi" || FAIL=1
AFTER="$(sql "SELECT after_value FROM admin_log WHERE admin_username = '$USER_T' AND action = 'activity_save' ORDER BY id DESC LIMIT 1")"
has 'weekly' "$AFTER" "nhật ký lưu có cấu hình sau"

exit $FAIL
