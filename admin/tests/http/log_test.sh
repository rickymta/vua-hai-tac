#!/bin/bash
# API nhật ký và tổng quan.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
PHP=/home/pirate/programs/php/bin/php
INI=/home/pirate/programs/php/lib/php.ini
USER_T=t_test_log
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
http GET /api/log.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "log khi chưa đăng nhập" || FAIL=1
http GET /api/overview.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "overview khi chưa đăng nhập" || FAIL=1
call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"
CSRF="$(jget csrf "$BODY")"
if [ -z "$CSRF" ]; then echo "FAIL không lấy được csrf"; exit 1; fi

call POST /api/action.php '{"uid":20400,"action":"belly","value":0}'
assert_eq 200 "$HTTP_STATUS" "belly +0" || FAIL=1
call GET "/api/log.php?uid=20400"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "GET log" || FAIL=1
case "$body" in '{"rows":[{'*'"admin_username":"'$USER_T'"'*'"action":"belly"'*) echo "PASS dòng mới nhất là belly của $USER_T";; *) echo "FAIL dòng mới nhất ($body)"; FAIL=1;; esac
for k in total page per_page; do
  case "$body" in *"\"$k\":"*) echo "PASS log có $k";; *) echo "FAIL log thiếu $k"; FAIL=1;; esac
done

call GET "/api/log.php?admin=$USER_T&action=belly&per_page=1"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "log lọc admin+action" || FAIL=1
case "$body" in *'"per_page":1'*) echo "PASS per_page=1";; *) echo "FAIL per_page ($body)"; FAIL=1;; esac
today="$(date +%Y-%m-%d)"
call GET "/api/log.php?admin=$USER_T&from=$today&to=$today"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "log from=to=hôm nay" || FAIL=1
case "$body" in *'"action":"belly"'*) echo "PASS to gồm cả ngày";; *) echo "FAIL to gồm cả ngày ($body)"; FAIL=1;; esac
call GET "/api/log.php?admin=$USER_T&from=2000-01-01&to=2000-01-02"; body="$BODY"
case "$body" in *'"total":0'*) echo "PASS khoảng cũ rỗng";; *) echo "FAIL khoảng cũ ($body)"; FAIL=1;; esac
http GET "/api/log.php?from=abc" >/dev/null; assert_eq 422 "$HTTP_STATUS" "from sai định dạng" || FAIL=1
http GET "/api/log.php?to=2026-13-45" >/dev/null; assert_eq 422 "$HTTP_STATUS" "to không phải ngày" || FAIL=1
http GET "/api/log.php?page=0" >/dev/null; assert_eq 422 "$HTTP_STATUS" "page < 1" || FAIL=1
http GET "/api/log.php?page=abc" >/dev/null; assert_eq 422 "$HTTP_STATUS" "page không phải số" || FAIL=1
call GET "/api/log.php?admin=%27%20OR%201%3D1%20--%20"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "admin chứa dấu nháy" || FAIL=1
case "$body" in *'"total":0'*) echo "PASS chống SQL injection";; *) echo "FAIL injection ($body)"; FAIL=1;; esac

call GET /api/overview.php; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "GET overview" || FAIL=1
for k in online characters recent; do
  case "$body" in *"\"$k\":"*) echo "PASS overview có $k";; *) echo "FAIL overview thiếu $k ($body)"; FAIL=1;; esac
done
case "$body" in *'"characters":'[1-9]*) echo "PASS characters > 0";; *) echo "FAIL characters > 0 ($body)"; FAIL=1;; esac

exit $FAIL
