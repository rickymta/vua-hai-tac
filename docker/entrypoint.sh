#!/bin/sh
# Start the whole VHT stack (order taken from the original operators' shell history),
# then keep running until the container is stopped; stop MySQL cleanly on SIGTERM.
set -u
P=/home/pirate
asp() { su - pirate -s /bin/sh -c "$1"; }
log() { echo "[vht $(date '+%H:%M:%S')] $*"; }

# lcserver listens for players on this address (127.0.0.1:8002 is its private admin port,
# so the public one must be a different address on the same port).
PUB="${LCSERVER_PUBLIC_IP:-$(hostname -i | awk '{print $1}')}"
sed "s#__LCSERVER_PUBLIC_IP__#$PUB#" $P/lcserver/conf/game20002.xml.tpl > $P/lcserver/conf/game20002.xml
chown pirate:pirate $P/lcserver/conf/game20002.xml
log "lcserver public address: $PUB:8002"

# Clean state left by an unclean stop.
rm -f $P/programs/mysql/var/mysql.pid $P/programs/mysql/var/mysql.sock $P/phpproxy/var/*.sock
chown -R pirate:pirate $P/programs/mysql/var

stop_all() {
    log "stopping..."
    asp "cd $P/lcserver && sh run.sh stop game20002" >/dev/null 2>&1
    for m in battle phpproxy dataproxy; do asp "cd $P/$m && sh run.sh stop" >/dev/null 2>&1; done
    pkill -f ws_tcp_bridge >/dev/null 2>&1
    pkill -f "bin/supervisor\." >/dev/null 2>&1
    $P/programs/nginx/sbin/nginx -s quit -c $P/programs/nginx/conf/nginx.conf >/dev/null 2>&1
    killall php-fpm memcached >/dev/null 2>&1
    $P/programs/mysql/bin/mysqladmin -uroot -S $P/programs/mysql/var/mysql.sock shutdown && log "mysql stopped"
    exit 0
}
trap stop_all TERM INT

log "[1] mysql";     asp "cd $P/programs/mysql && sh mysql.server start"
for i in $(seq 1 60); do [ -S $P/programs/mysql/var/mysql.sock ] && break; sleep 1; done
log "[2] memcached"; asp "cd $P/programs/memcached && sh run.sh" 2>/dev/null
log "[3] php-fpm";   (cd $P/programs/php && sh run.sh) 2>/dev/null
# dataproxy's id counters are in the container, the database in a volume: raise the counters
# above the ids already stored, or a recreated container hands out duplicates.
log "[4] dataproxy"; python /usr/local/bin/vht-sync-ids.py --wait 60 || log "WARNING: dataproxy id counters not checked"
asp "cd $P/dataproxy && sh run.sh start"
log "[5] phpproxy";  asp "cd $P/phpproxy && sh run.sh start"
log "[6] battle";    asp "cd $P/battle && sh run.sh start"
sleep 2
log "[7] lcserver";  asp "cd $P/lcserver && sh run.sh start game20002"
log "[8] nginx";     $P/programs/nginx/sbin/nginx -c $P/programs/nginx/conf/nginx.conf
log "[9] ruffle bridge :8003 -> $PUB:8002"
asp "cd $P/ruffle_bridge && exec python ws_tcp_bridge.py --listen 0.0.0.0:8003 --target $PUB:8002 >> bridge.log 2>&1" &

sleep 3
netstat -tlnp | grep LISTEN
log "ready: open http://<host>/ (portal) — game page uses ws://<host>:8003"

# Stay in the foreground; 'wait' returns when a signal arrives so the trap can run.
while true; do sleep 3600 & wait $!; done
