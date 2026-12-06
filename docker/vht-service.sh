#!/bin/sh
# Entry point of the 7-service layout (docker/docker-compose.split.yml): runs one part of
# the VHT stack in the foreground. Addresses come from /etc/vht-split.env (patch-for-split.sh).
#   db | cache | dataproxy | battle | logic | web | admin
set -u
P=/home/pirate
. /etc/vht-split.env
SVC=${1:-}
log() { echo "[vht-$SVC $(date '+%H:%M:%S')] $*"; }
asp() { su pirate -s /bin/sh -c "$1"; }

case "$SVC" in
db)
    M=$P/programs/mysql
    rm -f $M/var/mysql.pid $M/var/mysql.sock
    chown -R pirate:pirate $M/var
    log "MySQL 5.1 on $DB:3306"
    asp "cd $M && exec bin/mysqld_safe --datadir=$M/var --pid-file=$M/var/mysql.pid" &
    pid=$!
    # mysqld_safe does not pass SIGTERM on to mysqld: shut the server down cleanly instead.
    trap 'log stopping; $M/bin/mysqladmin -uroot -S $M/var/mysql.sock shutdown' TERM INT
    while kill -0 $pid 2>/dev/null; do wait $pid; done
    log "mysqld_safe exited"
    ;;
cache)
    log "memcached on $CACHE:11211"
    exec su pirate -s /bin/sh -c "cd $P/programs/memcached && exec bin/memcached -l 0.0.0.0 -m 2048"
    ;;
dataproxy|battle)
    log "$SVC"
    if [ "$SVC" = dataproxy ]; then
        # dataproxy's id counters live in this container, the database in a volume: after the
        # container is recreated they are behind and new rows collide ("Duplicate entry").
        # Catch them up first; on failure exit so that Docker restarts us and tries again.
        python /usr/local/bin/vht-sync-ids.py || { log "id counters not checked, exiting"; exit 1; }
    fi
    rm -f $P/$SVC/.run.tmp
    exec su pirate -s /bin/sh -c "cd $P/$SVC && exec bin/$SVC"
    ;;
logic)
    # lcserver, phpproxy and php-fpm share a unix socket, file paths and lcserver's private
    # port (127.0.0.1:8002), so they stay together. The bin/supervisor.* shell loops restart a
    # crashed server; if php-fpm or a loop itself goes away, the container exits and Docker
    # restarts it.
    rm -f $P/phpproxy/var/*.sock $P/lcserver/.run.tmp
    log "php-fpm :5555"
    (cd $P/programs/php && exec sbin/php-fpm -F) &
    fpm=$!
    log "phpproxy"
    asp "cd $P/phpproxy && exec bin/supervisor.phpproxy bin/phpproxy >> log/supervisor.log 2>&1" &
    pp=$!
    for i in $(seq 1 30); do [ -S $P/phpproxy/var/phpproxy.sock ] && break; sleep 1; done
    log "lcserver: players on $LOGIC:8002, private 127.0.0.1:8002"
    asp "cd $P/lcserver && ulimit -n 65535 2>/dev/null; exec bin/supervisor.lcserver bin/lcserver -c conf/game20002.xml >> log/game20002.supervisor.log 2>&1" &
    lc=$!
    stop() {
        log stopping
        kill $pp $lc 2>/dev/null
        pkill -9 -f 'bin/(lcserver|phpproxy) ' 2>/dev/null; pkill -9 -f 'bin/(lcserver|phpproxy)$' 2>/dev/null
        kill $fpm 2>/dev/null; wait $fpm 2>/dev/null
        exit 0
    }
    trap stop TERM INT
    while kill -0 $fpm 2>/dev/null && kill -0 $pp 2>/dev/null && kill -0 $lc 2>/dev/null; do
        sleep 5 & wait $!
    done
    log "a process exited (php-fpm $fpm / phpproxy $pp / lcserver $lc), restarting the container"
    stop_rc=1; kill $fpm $pp $lc 2>/dev/null; exit $stop_rc
    ;;
web)
    log "WebSocket bridge :8003 -> $LOGIC:8002"
    asp "cd $P/ruffle_bridge && while :; do python ws_tcp_bridge.py --listen 0.0.0.0:8003 --target $LOGIC:8002 >> bridge.log 2>&1; sleep 2; done" &
    log "nginx :80 (portal + Ruffle page), :10001 (API); PHP -> $LOGIC:5555"
    exec $P/programs/nginx/sbin/nginx -c $P/programs/nginx/conf/nginx.conf -g 'daemon off;'
    ;;
admin)
    log "nginx :8080 (admin dashboard); PHP -> $LOGIC:5556"
    mkdir -p $P/admin/log
    exec $P/programs/nginx/sbin/nginx -c $P/programs/nginx/conf/admin.conf -g 'daemon off;'
    ;;
*)
    echo "usage: $0 db|cache|dataproxy|battle|logic|web|admin" >&2
    exit 2
    ;;
esac
