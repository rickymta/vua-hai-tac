#!/bin/bash
# API thao tác: CSRF, kiểm tra đầu vào, uid lạ, danh sách thao tác.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
PHP=/home/pirate/programs/php/bin/php
INI=/home/pirate/programs/php/lib/php.ini
USER_T=t_test_action
PW=matkhau123

sql() {
  docker exec vht-db /home/pirate/programs/mysql/bin/mysql -uroot -S /home/pirate/programs/mysql/var/mysql.sock -e "$1" vht_admin
}
cleanup() {
  sql "DELETE FROM admin_user WHERE username LIKE 't\\_test\\_%'; DELETE FROM admin_log WHERE admin_username LIKE 't\\_test\\_%';" >/dev/null 2>&1
  if [ -n "$SESSION_LOG" ] && [ -s "$SESSION_LOG" ]; then
    ids="$(sort -u "$SESSION_LOG" | sed "s/.*/'&'/" | paste -sd, -)"
    sql "DELETE FROM admin_session WHERE id IN ($ids)" >/dev/null 2>&1
  fi
  rm -f "$COOKIE_JAR" "$COOKIE_JAR.hdr" "$COOKIE_JAR.body" "$SESSION_LOG"
}
trap cleanup EXIT
cli() {
  printf '%s\n%s\n' "$2" "$2" | docker exec -i -u pirate vht-logic $PHP -c $INI /home/pirate/admin/bin/admin-user.php "$1" "$USER_T" 2>&1 | grep -v "PHP Startup"
}
call() { http "$@" >"$COOKIE_JAR.body"; BODY="$(cat "$COOKIE_JAR.body")"; }
jget() { echo "$2" | sed -n "s/.*\"$1\":\"\\([^\"]*\\)\".*/\\1/p"; }

cleanup >/dev/null 2>&1
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
SESSION_LOG="$COOKIE_JAR.sess"; : >"$SESSION_LOG"
cli add "$PW" >/dev/null

CSRF=""
http GET /api/actions.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "actions khi chưa đăng nhập" || FAIL=1
call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"
CSRF="$(jget csrf "$BODY")"
if [ -z "$CSRF" ]; then echo "FAIL không lấy được csrf"; exit 1; fi

call GET /api/actions.php; body="$BODY"; ACTIONS_BODY="$BODY"
assert_eq 200 "$HTTP_STATUS" "GET actions" || FAIL=1
case "$body" in *'"key":"belly"'*) echo "PASS actions có belly";; *) echo "FAIL actions có belly ($body)"; FAIL=1;; esac

SAVED="$CSRF"; CSRF=""
http POST /api/action.php '{"uid":20400,"action":"belly","value":0}' >/dev/null
assert_eq 403 "$HTTP_STATUS" "action thiếu CSRF" || FAIL=1
CSRF="$SAVED"

call POST /api/action.php '{"uid":20400,"action":"belly","value":"abc"}'; body="$BODY"
assert_eq 422 "$HTTP_STATUS" "value không phải số nguyên" || FAIL=1
case "$body" in *'"code":"unprocessable"'*) echo "PASS message 422";; *) echo "FAIL message 422 ($body)"; FAIL=1;; esac
http POST /api/action.php '{"uid":20400,"action":"belly","value":1.5}' >/dev/null
assert_eq 422 "$HTTP_STATUS" "value số thực" || FAIL=1

http POST /api/action.php '{"uid":20400,"action":"level_astrolabe","level":"abc"}' >/dev/null
assert_eq 422 "$HTTP_STATUS" "cấp không phải số nguyên" || FAIL=1

# Ba thao tác cấp tạm khoá: danh sách có disabled + lý do; gọi thì bị từ chối (200, ok=false, đúng lý do).
case "$(echo "$ACTIONS_BODY" | grep -o '"key":"level_main_hero"[^}]*')" in
  *'"disabled":true'*'"disabled_reason":"T'*) echo "PASS actions: level_main_hero tạm khoá";;
  *) echo "FAIL actions: level_main_hero tạm khoá"; FAIL=1;;
esac
case "$(echo "$ACTIONS_BODY" | grep -o '"key":"level_astrolabe"[^}]*')" in
  *'"disabled":true'*) echo "FAIL actions: level_astrolabe không được khoá"; FAIL=1;;
  *) echo "PASS actions: level_astrolabe không bị khoá";;
esac
for k in level_main_hero level_partner_hero level_ship_tech; do
  call POST /api/action.php "{\"uid\":20400,\"action\":\"$k\",\"level\":50}"; b="$BODY"
  assert_eq 200 "$HTTP_STATUS" "$k tạm khoá: HTTP 200" || FAIL=1
  case "$b" in *'"ok":false'*'"message":"T'*) echo "PASS $k bị từ chối";; *) echo "FAIL $k bị từ chối ($b)"; FAIL=1;; esac
done
http POST /api/action.php '{"uid":20400,"action":"level_partner_hero","level":50,"rebirth":1.5}' >/dev/null
assert_eq 422 "$HTTP_STATUS" "chuyển sinh không phải số nguyên" || FAIL=1
http POST /api/action.php '{"uid":20400,"action":"hero_add","htid":"x"}' >/dev/null
assert_eq 422 "$HTTP_STATUS" "mã tướng không phải số nguyên" || FAIL=1

http POST /api/action.php '{"uid":999999999,"action":"belly","value":1}' >/dev/null
assert_eq 404 "$HTTP_STATUS" "uid không tồn tại" || FAIL=1
http POST /api/action.php '{"uid":20400,"action":"khong_co","value":1}' >/dev/null
assert_eq 400 "$HTTP_STATUS" "action không có" || FAIL=1

call POST /api/action.php '{"uid":20400,"action":"belly","value":0}'; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "value 0 hợp lệ" || FAIL=1
case "$body" in *'"ok":true'*) echo "PASS value 0 ok";; *) echo "FAIL value 0 ($body)"; FAIL=1;; esac
case "$body" in *'"unconfirmed":false'*) echo "PASS kết quả có unconfirmed=false";; *) echo "FAIL kết quả có unconfirmed ($body)"; FAIL=1;; esac

call GET '/api/catalog.php?kind=categories'; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "catalog categories" || FAIL=1
case "$body" in *'"key":"spirit"'*) echo "PASS categories có spirit";; *) echo "FAIL categories ($body)"; FAIL=1;; esac
http GET '/api/catalog.php?kind=items&cat=xyz&q=' >/dev/null
assert_eq 422 "$HTTP_STATUS" "catalog cat sai" || FAIL=1
http GET '/api/catalog.php?kind=items&cat=mount&q=' >/dev/null
assert_eq 200 "$HTTP_STATUS" "catalog cat=mount" || FAIL=1
http GET '/api/catalog.php?kind=grant&type=ride' >/dev/null
assert_eq 200 "$HTTP_STATUS" "catalog grant ride" || FAIL=1
http GET '/api/catalog.php?kind=grant&type=xyz' >/dev/null
assert_eq 422 "$HTTP_STATUS" "catalog grant type sai" || FAIL=1
# Tên theo client (xmls.txt), tìm không dấu và theo id. json_encode của PHP 5.5 thoát Unicode thành \uXXXX.
has() { printf '%s' "$1" | grep -qF -- "$2"; }
U="$(printf '\134')u" # tiền tố thoát Unicode của json_encode
call GET '/api/catalog.php?kind=heroes&q=hoa%20tieu'; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "catalog tìm tướng không dấu" || FAIL=1
if has "$body" "\"htid\":11006,\"name\":\"Hoa ti${U}00eau\""; then echo "PASS Hoa tiêu (11006)"; else echo "FAIL thiếu Hoa tiêu: $body"; FAIL=1; fi
call GET '/api/catalog.php?kind=items&q=T%E1%BA%A5t%20Noel'; body="$BODY"
if has "$body" "{\"id\":50010,\"name\":\"T${U}1ea5t Noel\""; then echo "PASS Tất Noel (50010)"; else echo "FAIL thiếu Tất Noel: $body"; FAIL=1; fi
call GET '/api/catalog.php?kind=items&q=70670'; body="$BODY"
if has "$body" '"id":70670' && has "$body" "\"note\":\"kh${U}00f4ng c${U}00f3 ${U}1edf client\""; then echo "PASS mục không có ở client có note"; else echo "FAIL note: $body"; FAIL=1; fi
call GET '/api/catalog.php?kind=grant&type=ride&q=richie'; body="$BODY"
if has "$body" "\"id\":1,\"name\":\"S${U}01b0 t${U}1eed Richie\""; then echo "PASS thú cưỡi Sư tử Richie"; else echo "FAIL ride: $body"; FAIL=1; fi
call GET '/api/catalog.php?kind=meta'; body="$BODY"
if has "$body" '"client_md5":"' && has "$body" '"stale":false'; then echo "PASS catalog meta"; else echo "FAIL meta: $body"; FAIL=1; fi

exit $FAIL
