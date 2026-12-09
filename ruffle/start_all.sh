#!/bin/sh
# Start the whole VHT game stack in the order used by the original operators.
# Run as root. Game processes run as user "pirate".
P=/home/pirate
asp() { su - pirate -s /bin/sh -c "$1"; }

echo "[1] mysql";      asp "cd $P/programs/mysql && sh mysql.server start"
echo "[2] memcached";  asp "cd $P/programs/memcached && sh run.sh"
echo "[3] php-fpm";    (cd $P/programs/php && sh run.sh)
echo "[4] dataproxy";  asp "cd $P/dataproxy && sh run.sh start"
echo "[5] phpproxy";   asp "cd $P/phpproxy && sh run.sh start"
echo "[6] battle";     asp "cd $P/battle && sh run.sh start"
echo "[7] lcserver";   asp "cd $P/lcserver && sh run.sh start game20002"
echo "[8] nginx";      pgrep -f "nginx: master" >/dev/null || (cd $P/programs/nginx && sh run.sh)
# Ruffle WebSocket bridge -> lcserver PUBLIC address (127.0.0.1:8002 is lcserver's private admin port)
PUB=$(grep -A3 "<public>" $P/lcserver/conf/game20002.xml | grep -o "<listen_address>[^<]*" | cut -d">" -f2)
echo "[9] ruffle bridge -> $PUB:8002"
if ! netstat -tln | grep -q ":8003 "; then
  asp "cd $P/ruffle_bridge && nohup python ws_tcp_bridge.py --listen 0.0.0.0:8003 --target $PUB:8002 >> bridge.log 2>&1 < /dev/null &"
fi
sleep 3
netstat -tlnp | grep LISTEN
