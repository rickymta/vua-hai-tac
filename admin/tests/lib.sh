#!/bin/bash
# Hàm dùng chung cho test http.
BASE_URL="http://127.0.0.1:${VHT_ADMIN_PORT:-8080}"
COOKIE_JAR="${COOKIE_JAR:-$(cygpath -m /tmp 2>/dev/null || echo /tmp)/vht-admin-test.cookies}"
HTTP_STATUS=""
HTTP_HEADERS=""
NL=$'\n'

assert_eq() {
  if [ "$1" == "$2" ]; then
    echo "PASS $3"
  else
    echo "FAIL $3 (mong đợi '$1', nhận '$2')"
    return 1
  fi
}

# http GET|POST PATH [JSON]
http() {
  local method="$1" path="$2" body="$3" out
  local args=(-s -m 20 -X "$method" -b "$COOKIE_JAR" -c "$COOKIE_JAR" -D "$COOKIE_JAR.hdr" -w $'\n%{http_code}')
  if [ -n "$CSRF" ]; then args+=(-H "X-CSRF-Token: $CSRF"); fi
  if [ -n "$body" ]; then args+=(-H 'Content-Type: application/json' --data "$body"); fi
  out="$(curl "${args[@]}" "$BASE_URL$path")" || out="${NL}000"
  HTTP_HEADERS="$(cat "$COOKIE_JAR.hdr" 2>/dev/null)"
  if [ -n "$SESSION_LOG" ]; then
    printf '%s\n' "$HTTP_HEADERS" | tr -d '\r' | sed -n 's/^[Ss]et-[Cc]ookie: VHTADMIN=\([A-Za-z0-9,-]*\);.*/\1/p' >>"$SESSION_LOG"
  fi
  HTTP_STATUS="${out##*$'\n'}"
  printf '%s' "${out%$'\n'*}"
}
