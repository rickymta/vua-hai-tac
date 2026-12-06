#!/bin/bash
# Đăng nhập / đăng xuất / CSRF / khoá tài khoản.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
PHP=/home/pirate/programs/php/bin/php
INI=/home/pirate/programs/php/lib/php.ini
USER_T=t_test_admin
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
cli() { # $1 = lệnh, mật khẩu qua stdin
  printf '%s\n%s\n' "$2" "$2" | docker exec -i -u pirate vht-logic $PHP -c $INI /home/pirate/admin/bin/admin-user.php "$1" "$USER_T" 2>&1 | grep -v "PHP Startup"
}
call() { http "$@" >"$COOKIE_JAR.body"; BODY="$(cat "$COOKIE_JAR.body")"; }
jget() { # jget KEY JSON  (giá trị chuỗi đơn giản)
  echo "$2" | sed -n "s/.*\"$1\":\"\\([^\"]*\\)\".*/\\1/p"
}

cleanup >/dev/null 2>&1
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
SESSION_LOG="$COOKIE_JAR.sess"; : >"$SESSION_LOG"
cli add "$PW" >/dev/null

CSRF=""
http GET /api/me.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "me khi chưa đăng nhập" || FAIL=1

call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"sai-mat-khau\"}"; body="$BODY"
assert_eq 401 "$HTTP_STATUS" "login sai mật khẩu" || FAIL=1
http POST /api/login.php '{"username":"t_test_khong_co","password":"x"}' >/dev/null
assert_eq 401 "$HTTP_STATUS" "login tên không tồn tại" || FAIL=1
n="$(sql "SELECT COUNT(*) FROM admin_user WHERE username='t_test_khong_co'" | tail -1)"
assert_eq 0 "$n" "tên không tồn tại không tạo dòng" || FAIL=1

call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "login đúng" || FAIL=1
CSRF="$(jget csrf "$body")"
if [ -n "$CSRF" ]; then echo "PASS login trả csrf"; else echo "FAIL login trả csrf ($body)"; FAIL=1; fi
sc="$(echo "$HTTP_HEADERS" | grep -i '^Set-Cookie:' | grep VHTADMIN)"
case "$sc" in *HttpOnly*SameSite=Strict*|*SameSite=Strict*HttpOnly*) echo "PASS Set-Cookie có HttpOnly + SameSite=Strict";; *) echo "FAIL Set-Cookie ($sc)"; FAIL=1;; esac

call GET /api/me.php; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "me sau khi login" || FAIL=1
case "$body" in *"\"user\":\"$USER_T\""*) echo "PASS me trả user";; *) echo "FAIL me trả user ($body)"; FAIL=1;; esac

# POST thiếu CSRF -> 403, có CSRF -> 200
SAVED="$CSRF"; CSRF=""
call POST /api/logout.php; body="$BODY"
assert_eq 403 "$HTTP_STATUS" "logout thiếu CSRF" || FAIL=1
case "$body" in *'"code":"csrf"'*) echo "PASS mã lỗi csrf";; *) echo "FAIL mã lỗi csrf ($body)"; FAIL=1;; esac
CSRF="x$SAVED"; http POST /api/logout.php >/dev/null
assert_eq 403 "$HTTP_STATUS" "logout CSRF sai" || FAIL=1
CSRF="$SAVED"; http POST /api/logout.php >/dev/null
assert_eq 200 "$HTTP_STATUS" "logout có CSRF" || FAIL=1
http GET /api/me.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "me sau logout" || FAIL=1

# đổi mật khẩu
CSRF=""
call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"; CSRF="$(jget csrf "$BODY")"
http POST /api/password.php '{"old":"sai-sai-sai","new":"matkhaumoi99"}' >/dev/null
assert_eq 400 "$HTTP_STATUS" "đổi mật khẩu: mật khẩu cũ sai" || FAIL=1
http POST /api/password.php "{\"old\":\"$PW\",\"new\":\"ngan\"}" >/dev/null
assert_eq 400 "$HTTP_STATUS" "đổi mật khẩu: mật khẩu mới quá ngắn" || FAIL=1
http POST /api/password.php "{\"old\":\"$PW\",\"new\":\"matkhaumoi99\"}" >/dev/null
assert_eq 200 "$HTTP_STATUS" "đổi mật khẩu thành công" || FAIL=1
http POST /api/logout.php >/dev/null; CSRF=""
http POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}" >/dev/null
assert_eq 401 "$HTTP_STATUS" "mật khẩu cũ không còn dùng được" || FAIL=1
PW=matkhaumoi99
call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"  # đăng nhập đúng đặt lại failed_count
assert_eq 200 "$HTTP_STATUS" "login bằng mật khẩu mới" || FAIL=1

# khoá: sai 5 lần -> lần 5 là 423, lần 6 đúng mật khẩu vẫn 423
for i in 1 2 3 4; do
  http POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"sai$i\"}" >/dev/null
  assert_eq 401 "$HTTP_STATUS" "sai lần $i" || FAIL=1
done
call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"sai5\"}"; body="$BODY"
assert_eq 423 "$HTTP_STATUS" "sai lần 5 bị khoá" || FAIL=1
case "$body" in *'"code":"locked"'*'"until":'*|*'"until":'*'"code":"locked"'*) echo "PASS 423 có code locked + until";; *) echo "FAIL 423 body ($body)"; FAIL=1;; esac
http POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}" >/dev/null
assert_eq 423 "$HTTP_STATUS" "đang khoá, mật khẩu đúng vẫn 423" || FAIL=1

# CLI passwd mở khoá
cli passwd "matkhau456xyz" >/dev/null
PW=matkhau456xyz
call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "passwd qua CLI mở khoá" || FAIL=1

# Content-Type khác application/json bị từ chối (chống POST chéo nguồn), failed_count không đổi
fc0="$(sql "SELECT failed_count FROM admin_user WHERE username='$USER_T'" | tail -1)"
code="$(curl -s -m 20 -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: text/plain' --data "{\"username\":\"$USER_T\",\"password\":\"sai-hoan-toan\"}" "$BASE_URL/api/login.php")"
assert_eq 415 "$code" "login với text/plain bị 415" || FAIL=1
fc1="$(sql "SELECT failed_count FROM admin_user WHERE username='$USER_T'" | tail -1)"
assert_eq "$fc0" "$fc1" "failed_count không đổi sau 415" || FAIL=1
code="$(curl -s -m 20 -o /dev/null -D "$COOKIE_JAR.d" -w '%{http_code}' -X POST -H 'Content-Type: application/json; charset=utf-8' --data "{\"username\":\"$USER_T\",\"password\":\"$PW\"}" "$BASE_URL/api/login.php")"
assert_eq 200 "$code" "application/json; charset=utf-8 được chấp nhận" || FAIL=1
tr -d '\r' <"$COOKIE_JAR.d" | sed -n 's/^[Ss]et-[Cc]ookie: VHTADMIN=\([A-Za-z0-9,-]*\);.*/\1/p' >>"$SESSION_LOG"; rm -f "$COOKIE_JAR.d"

# hết hạn do không dùng quá 28800 s (chỉ phiên của test)
SID="$(awk '$6=="VHTADMIN"{print $7}' "$COOKIE_JAR" | tail -1)"
if [ -z "$SID" ]; then echo "FAIL không đọc được id phiên từ cookie jar"; FAIL=1; fi
sql "UPDATE admin_session SET updated_at = updated_at - 30000 WHERE id = '$SID'" >/dev/null
http GET /api/me.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "phiên không dùng 8 giờ thì hết hạn" || FAIL=1

# nhật ký đăng nhập
n="$(sql "SELECT COUNT(*) FROM admin_log WHERE admin_username='$USER_T' AND action='login'" | tail -1)"
if [ "$n" -ge 8 ]; then echo "PASS nhật ký login ($n dòng)"; else echo "FAIL nhật ký login ($n dòng)"; FAIL=1; fi

exit $FAIL
