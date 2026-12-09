#!/bin/bash
# Module vhtadmin chỉ gọi được từ cổng private của lcserver: các hàm nằm trong
# FrameworkConfig::$ARR_PRIVATE_METHOD và không nằm trong danh sách nào mà client người chơi gọi được.
export MSYS_NO_PATHCONV=1
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$DIR/../lib.sh"
FAIL=0
PHP=/home/pirate/programs/php/bin/php
INI=/home/pirate/programs/php/lib/php.ini

out="$(docker exec -u pirate vht-logic $PHP -c $INI -r '
require "/home/pirate/admin/lib/Rpcfw.php";
Rpcfw::boot();
$p = isset(FrameworkConfig::$ARR_PRIVATE_METHOD["vhtadmin"]) ? FrameworkConfig::$ARR_PRIVATE_METHOD["vhtadmin"] : array();
$m = array_keys($p);
sort($m);
echo "private=" . implode(",", $m) . "\n";
echo "public=" . (isset(FrameworkConfig::$ARR_PUBLIC_METHOD["vhtadmin"]) ? 1 : 0) . "\n";
echo "exclude_login=" . (isset(FrameworkConfig::$ARR_EXCLUDE_LOGIN_METHOD["vhtadmin"]) ? 1 : 0) . "\n";
echo "exclude_connect=" . (isset(FrameworkConfig::$ARR_EXCLUDE_CONNECT_METHOD["vhtadmin"]) ? 1 : 0) . "\n";
echo "class=" . (class_exists("VhtAdmin") ? 1 : 0) . "\n";
' 2>&1 | grep -v "PHP Startup" | tr -d '\r')"

val() { printf '%s\n' "$out" | sed -n "s/^$1=//p"; }

assert_eq "addHero,addSecondary,addStars,grant,openBagGrids,reset,sendItems,setLevel" "$(val private)" "vhtadmin có đủ 8 hàm private" || FAIL=1
assert_eq 0 "$(val public)" "vhtadmin không có trong ARR_PUBLIC_METHOD" || FAIL=1
assert_eq 0 "$(val exclude_login)" "vhtadmin không có trong ARR_EXCLUDE_LOGIN_METHOD" || FAIL=1
assert_eq 0 "$(val exclude_connect)" "vhtadmin không có trong ARR_EXCLUDE_CONNECT_METHOD" || FAIL=1
assert_eq 1 "$(val class)" "lớp VhtAdmin nạp được qua Classes.def.php" || FAIL=1

# patch-rpcfw.sh chạy lại (như mỗi lần sync) vẫn để đúng một dòng vhtadmin trong mỗi file game đã vá.
for i in 1 2; do
  docker exec vht-logic sh /home/pirate/admin/tools/patch-rpcfw.sh >/dev/null 2>&1 || { echo "FAIL patch-rpcfw.sh lần $i"; FAIL=1; }
done
for f in /home/pirate/rpcfw/def/Classes.def.php /home/pirate/rpcfw/conf/Framework.cfg.php; do
  assert_eq 1 "$(docker exec vht-logic grep -c vhtadmin "$f" | tr -d '\r')" "chạy patch hai lần: một dòng vhtadmin trong $f" || FAIL=1
done

for f in /home/pirate/rpcfw/def/Classes.def.php /home/pirate/rpcfw/conf/Framework.cfg.php; do
  if docker exec -u pirate vht-logic $PHP -c $INI -l "$f" 2>&1 | grep -q '^No syntax errors'; then
    echo "PASS php -l $f"
  else
    echo "FAIL php -l $f"; FAIL=1
  fi
done
exit $FAIL
