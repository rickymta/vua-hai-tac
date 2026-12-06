#!/bin/bash
# API thẻ nạp, xuất CSV, số dư xu (portal) trên chi tiết người chơi và thao tác "xu".
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
PHP=/home/pirate/programs/php/bin/php
INI=/home/pirate/programs/php/lib/php.ini
USER_T=t_test_cards
PW=matkhau123
MYSQL="/home/pirate/programs/mysql/bin/mysql -uroot -S /home/pirate/programs/mysql/var/mysql.sock"

sql() {
  docker exec vht-db $MYSQL -e "$1" vht_admin
}
t9() {
  docker exec vht-db $MYSQL -N -B -e "$1" t9-rxhzw-web
}
ACC_ID="$(t9 "SELECT id FROM account WHERE name='tportal1'")"
ACC_DJ="$(t9 "SELECT dj FROM account WHERE name='tportal1'")"
UID_P="$(docker exec vht-db $MYSQL -N -B -e "SELECT uid FROM t_user WHERE pid='$ACC_ID' ORDER BY uid LIMIT 1" pirate20002)"

cleanup() {
  t9 "DELETE FROM portal_card WHERE created_by = '$USER_T'; DELETE FROM portal_ledger WHERE kind = 'admin' AND account_id = '$ACC_ID' AND note LIKE '${USER_T}:%';" >/dev/null 2>&1
  if [ -n "$ACC_ID" ] && [ -n "$ACC_DJ" ]; then
    # Phòng khi test hỏng giữa chừng: trả đúng số dư cũ của tportal1 (cộng rồi trừ nên bình thường không đổi).
    t9 "UPDATE account SET dj = '$ACC_DJ' WHERE id = '$ACC_ID' AND dj <> '$ACC_DJ'" >/dev/null 2>&1
  fi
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
# Số ở lần xuất hiện ĐẦU TIÊN của khoá (total của danh sách, không phải total trong batches).
jnum() { echo "$2" | grep -o "\"$1\":-\{0,1\}[0-9][0-9]*" | head -n 1 | sed 's/.*://'; }

if [ -z "$ACC_ID" ] || [ -z "$UID_P" ]; then echo "FAIL thiếu tài khoản thử tportal1 hoặc nhân vật gắn với nó"; exit 1; fi

cleanup >/dev/null 2>&1
COOKIE_JAR="$(cygpath -m "$(mktemp)" 2>/dev/null || mktemp)"
SESSION_LOG="$COOKIE_JAR.sess"; : >"$SESSION_LOG"
cli add "$PW" >/dev/null

CSRF=""
http GET /api/cards.php >/dev/null; assert_eq 401 "$HTTP_STATUS" "cards khi chưa đăng nhập" || FAIL=1
http GET "/api/card_export.php?batch=x" >/dev/null; assert_eq 401 "$HTTP_STATUS" "card_export khi chưa đăng nhập" || FAIL=1
http POST /api/card_batch.php '{"value":1,"qty":1}' >/dev/null; assert_eq 401 "$HTTP_STATUS" "card_batch khi chưa đăng nhập" || FAIL=1
call POST /api/login.php "{\"username\":\"$USER_T\",\"password\":\"$PW\"}"
CSRF="$(jget csrf "$BODY")"
if [ -z "$CSRF" ]; then echo "FAIL không lấy được csrf"; exit 1; fi

SAVED="$CSRF"; CSRF=""
http POST /api/card_batch.php '{"value":5,"qty":2,"note":"x"}' >/dev/null
assert_eq 403 "$HTTP_STATUS" "card_batch thiếu CSRF" || FAIL=1
http POST /api/card_disable.php '{"id":1}' >/dev/null
assert_eq 403 "$HTTP_STATUS" "card_disable thiếu CSRF" || FAIL=1
CSRF="$SAVED"

for bad in '{"value":5,"qty":0}' '{"value":5,"qty":501}' '{"value":0,"qty":1}' '{"value":"abc","qty":1}' '{"value":5,"qty":1.5}' '{"value":5,"qty":1,"note":["x"]}'; do
  call POST /api/card_batch.php "$bad"
  assert_eq 422 "$HTTP_STATUS" "card_batch từ chối $bad" || FAIL=1
done
case "$BODY" in *'"code":"unprocessable"'*) echo "PASS 422 có mã lỗi";; *) echo "FAIL 422 ($BODY)"; FAIL=1;; esac

# Chữ có dấu trong JSON viết bằng \uXXXX: curl trên Windows làm hỏng chữ UTF-8 trong tham số dòng lệnh.
# Ghi chú bên dưới là: Thử, "API" có dấu
call POST /api/card_batch.php '{"value":5,"qty":3,"note":"Th\u1eed, \"API\" c\u00f3 d\u1ea5u"}'; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "tạo lô qua API" || FAIL=1
assert_eq 3 "$(jnum count "$body")" "count = 3" || FAIL=1
BATCH="$(jget batch "$body")"
CODES="$(echo "$body" | grep -o '"[A-Z2-9]\{4\}-[A-Z2-9]\{4\}-[A-Z2-9]\{4\}-[A-Z2-9]\{4\}"' | tr -d '"')"
assert_eq 3 "$(printf '%s\n' "$CODES" | grep -c .)" "trả về 3 mã đã format" || FAIL=1

# Mã thẻ không bao giờ nằm trong nhật ký admin.
LOGS="$(sql "SELECT action, params, message FROM admin_log WHERE admin_username = '$USER_T'")"
case "$LOGS" in *card_create*"$BATCH"*) echo "PASS nhật ký card_create có lô";; *) echo "FAIL nhật ký card_create ($LOGS)"; FAIL=1;; esac
LEAK=0
for c in $CODES; do
  raw="${c//-/}"
  case "$LOGS" in *"$c"*|*"$raw"*) LEAK=1;; esac
done
assert_eq 0 "$LEAK" "nhật ký không chứa mã thẻ" || FAIL=1

call GET "/api/cards.php?batch=$BATCH"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "danh sách lọc theo lô" || FAIL=1
assert_eq 3 "$(jnum total "$body")" "lô có 3 thẻ" || FAIL=1
for k in rows page per_page batches; do
  case "$body" in *"\"$k\":"*) echo "PASS cards có $k";; *) echo "FAIL cards thiếu $k"; FAIL=1;; esac
done
case "$body" in *"\"batches\":["*"\"batch\":\"$BATCH\""*) echo "PASS batches có lô mới";; *) echo "FAIL batches ($body)"; FAIL=1;; esac
http GET "/api/cards.php?status=abc" >/dev/null; assert_eq 422 "$HTTP_STATUS" "status lạ" || FAIL=1
http GET "/api/cards.php?page=0" >/dev/null; assert_eq 422 "$HTTP_STATUS" "page < 1" || FAIL=1
call GET "/api/cards.php?batch=%27%20OR%201%3D1%20--%20"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "lô chứa dấu nháy" || FAIL=1
assert_eq 0 "$(jnum total "$body")" "chống SQL injection ở bộ lọc lô" || FAIL=1

ID1="$(t9 "SELECT MIN(id) FROM portal_card WHERE batch = '$BATCH'")"
call POST /api/card_disable.php "{\"id\":$ID1}"
assert_eq 200 "$HTTP_STATUS" "khoá thẻ" || FAIL=1
call POST /api/card_disable.php "{\"id\":$ID1}"; body="$BODY"
assert_eq 422 "$HTTP_STATUS" "khoá lần hai" || FAIL=1
case "$body" in *'Th\u1ebb \u0111\u00e3 d\u00f9ng ho\u1eb7c \u0111\u00e3 kho\u00e1'*) echo "PASS thông báo khoá lần hai";; *) echo "FAIL thông báo ($body)"; FAIL=1;; esac
http POST /api/card_disable.php '{"id":"x"}' >/dev/null; assert_eq 422 "$HTTP_STATUS" "id không phải số" || FAIL=1
http POST /api/card_disable.php '{"id":999999999}' >/dev/null; assert_eq 404 "$HTTP_STATUS" "id không tồn tại" || FAIL=1
call GET "/api/cards.php?batch=$BATCH&status=disabled"
assert_eq 1 "$(jnum total "$BODY")" "lọc đã khoá" || FAIL=1
LOGS="$(sql "SELECT action, params, result FROM admin_log WHERE admin_username = '$USER_T' AND action = 'card_disable'")"
case "$LOGS" in *"\"id\":$ID1"*ok*) echo "PASS nhật ký card_disable có id";; *) echo "FAIL nhật ký card_disable ($LOGS)"; FAIL=1;; esac

http GET "/api/card_export.php?batch=$BATCH" >"$COOKIE_JAR.body"
assert_eq 200 "$HTTP_STATUS" "xuất CSV" || FAIL=1
case "$HTTP_HEADERS" in *[Cc]ontent-[Tt]ype:\ text/csv\;\ charset=utf-8*) echo "PASS Content-Type CSV";; *) echo "FAIL Content-Type ($HTTP_HEADERS)"; FAIL=1;; esac
case "$HTTP_HEADERS" in *"filename=\"the-nap-$BATCH.csv\""*) echo "PASS tên file";; *) echo "FAIL tên file ($HTTP_HEADERS)"; FAIL=1;; esac
assert_eq "efbbbf" "$(head -c 3 "$COOKIE_JAR.body" | od -An -tx1 | tr -d ' \n')" "CSV có BOM" || FAIL=1
assert_eq 4 "$(tr -d '\r' <"$COOKIE_JAR.body" | grep -c .)" "CSV có tiêu đề + 3 dòng" || FAIL=1
CSV="$(cat "$COOKIE_JAR.body")"
case "$CSV" in *'"Thử, ""API"" có dấu"'*) echo "PASS ghi chú được quote";; *) echo "FAIL quote ($CSV)"; FAIL=1;; esac
case "$CSV" in *'Đã khoá'*'Chưa dùng'*|*'Chưa dùng'*'Đã khoá'*) echo "PASS trạng thái tiếng Việt";; *) echo "FAIL trạng thái ($CSV)"; FAIL=1;; esac
http GET "/api/card_export.php" >/dev/null; assert_eq 422 "$HTTP_STATUS" "xuất thiếu lô" || FAIL=1
http GET "/api/card_export.php?batch=khong-co-lo-nay" >/dev/null; assert_eq 404 "$HTTP_STATUS" "xuất lô không có" || FAIL=1
LOGS="$(sql "SELECT params FROM admin_log WHERE admin_username = '$USER_T' AND action = 'card_export' AND result = 'ok'")"
case "$LOGS" in *"$BATCH"*'"count":3'*) echo "PASS nhật ký card_export";; *) echo "FAIL nhật ký card_export ($LOGS)"; FAIL=1;; esac

# Chi tiết người chơi có số dư xu; thao tác "xu" cộng rồi trừ (net 0).
call GET "/api/player.php?uid=$UID_P"; body="$BODY"
assert_eq 200 "$HTTP_STATUS" "player.php uid $UID_P" || FAIL=1
case "$body" in *'"portal":{'*'"xu":'*) echo "PASS player có portal.xu";; *) echo "FAIL player portal ($body)"; FAIL=1;; esac
XU0="$(echo "$body" | sed -n 's/.*"portal":{[^}]*"xu":\([0-9]*\).*/\1/p')"
assert_eq "$ACC_DJ" "$XU0" "portal.xu đúng số dư" || FAIL=1

call GET /api/actions.php
case "$BODY" in *'"key":"xu"'*'"min":-2000000000'*) echo "PASS actions có xu";; *) echo "FAIL actions xu"; FAIL=1;; esac
call POST /api/action.php "{\"uid\":$UID_P,\"action\":\"xu\",\"value\":3,\"note\":\"th\u1eed http\"}"; body="$BODY"
case "$body" in *'"ok":true'*) echo "PASS xu +3";; *) echo "FAIL xu +3 ($body)"; FAIL=1;; esac
call POST /api/action.php "{\"uid\":$UID_P,\"action\":\"xu\",\"value\":-3,\"note\":\"ho\u00e0n\"}"; body="$BODY"
case "$body" in *'"ok":true'*) echo "PASS xu -3";; *) echo "FAIL xu -3 ($body)"; FAIL=1;; esac
call POST /api/action.php "{\"uid\":$UID_P,\"action\":\"xu\",\"value\":-2000000000}"; body="$BODY"
case "$body" in *'"ok":false'*'S\u1ed1 d\u01b0 kh\u00f4ng \u0111\u1ee7'*) echo "PASS xu trừ quá số dư bị từ chối";; *) echo "FAIL xu trừ quá ($body)"; FAIL=1;; esac
http POST /api/action.php "{\"uid\":$UID_P,\"action\":\"xu\",\"value\":1,\"note\":5}" >/dev/null
assert_eq 422 "$HTTP_STATUS" "ghi chú xu không phải chuỗi" || FAIL=1
assert_eq "$ACC_DJ" "$(t9 "SELECT dj FROM account WHERE id = '$ACC_ID'")" "số dư tportal1 về như cũ" || FAIL=1
assert_eq 2 "$(t9 "SELECT COUNT(*) FROM portal_ledger WHERE kind='admin' AND account_id='$ACC_ID' AND note LIKE '${USER_T}:%'")" "2 dòng sổ admin" || FAIL=1
LOGS="$(sql "SELECT result, COUNT(*) FROM admin_log WHERE admin_username = '$USER_T' AND action = 'xu' GROUP BY result")"
case "$LOGS" in *ok*2*error*1*) echo "PASS nhật ký xu: 2 ok, 1 error";; *) echo "FAIL nhật ký xu ($LOGS)"; FAIL=1;; esac

exit $FAIL
