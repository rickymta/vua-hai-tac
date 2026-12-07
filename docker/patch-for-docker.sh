#!/bin/sh
# Build-time changes that adapt the VM's game files to a container.
#   patch-for-docker.sh common   changes shared by both layouts (run first)
#   patch-for-docker.sh single   one container with the whole stack (docker-compose.yml)
# The 6-service layout uses patch-for-split.sh instead of "single".
# Every edited file keeps a *.orig copy next to it.
set -eu
P=/home/pirate
cd "$P"

keep() { [ -f "$1.orig" ] || cp -p "$1" "$1.orig"; }

MODE=${1:-}
case "$MODE" in common|single) ;; *) echo "usage: $0 common|single" >&2; exit 2;; esac


if [ "$MODE" = single ]; then
# 2. lcserver public listen address is decided at start-up (container IP), see entrypoint.sh.
#    127.0.0.1:8002 stays the private/admin listener.
sed 's#<listen_address>192\.168\.0\.142</listen_address>#<listen_address>__LCSERVER_PUBLIC_IP__</listen_address>#' \
    lcserver/conf/game20002.xml > lcserver/conf/game20002.xml.tpl
grep -q __LCSERVER_PUBLIC_IP__ lcserver/conf/game20002.xml.tpl
grep -q '<max_request_per_second>200<' lcserver/conf/game20002.xml.tpl

# 3. Everything else that pointed at the VM's own IP now points at localhost inside the container.
for f in www/core/config.php www/_admincp_v4/app/DbConfig.php \
         rpcfw/lib/api/hzw_addhero.php rpcfw/lib/api/hzw_mail.php rpcfw/lib/api/hzw_recharge.php \
         rpcfw/optool/conf/Server.cfg.php rpcfw/conf/WhiteList.cfg.php; do
    keep "$f"
    sed -i 's/192\.168\.0\.142/127.0.0.1/g' "$f"
done

chown 500:500 lcserver/conf/game20002.xml.tpl www/core/config.php www/_admincp_v4/app/DbConfig.php \
    rpcfw/lib/api/hzw_*.php rpcfw/optool/conf/Server.cfg.php rpcfw/conf/WhiteList.cfg.php
echo "patch-for-docker: single done"
exit 0
fi

# ---- common ----
# 1. The new portal (portal/www, copied over www/ by the Dockerfile; see
#    docs/superpowers/specs/2026-12-06-portal-design.md) replaces the old one. Remove the old
#    pages it no longer uses: SQL injection everywhere, plaintext passwords, phpinfo(), a public
#    database dump. app/Game/game.php and index.php are now redirects to /play.php.
[ -f www/portal/api.php ] && [ -f www/play.php ] && grep -q play.php www/app/Game/game.php
rm -rf www/app/sys www/app/dh www/WebRes/mail
rm -f www/core/Cx_Ajax.php www/l.php www/phpinfo.php www/top.php www/f12.js www/t9-rxsg-web.sql \
      www/*.bak www/app/Game/*.bak

# 2. lcserver: request limit (the listen address is set by "single" or patch-for-split.sh).
#    The per-connection limit of 40 requests/s is raised to 200: Ruffle holds back what the game
#    sends while the page is busy and flushes it in one burst, and lcserver then closed the
#    connection right after login ("Connection send 41 requests per second, close now").
keep lcserver/conf/game20002.xml
sed -i 's#<max_request_per_second>40</max_request_per_second>#<max_request_per_second>200</max_request_per_second>#' lcserver/conf/game20002.xml
grep -q '<max_request_per_second>200<' lcserver/conf/game20002.xml

# 4. nginx must serve Ruffle's .wasm with the right MIME type.
M=programs/nginx/conf/mime.types
grep -q 'application/wasm' "$M" || { keep "$M"; sed -i 's#^}#    application/wasm                      wasm;\n}#' "$M"; }

# 5. rf/ holds the Ruffle build of Main.swf; everything else it loads relatively points back to T9NuoYa/.
cd www/T9NuoYa/rf
for f in ../*; do b=${f#../}; [ "$b" = rf ] || [ "$b" = Main.swf ] || ln -sfn "../$b" "$b"; done
cd "$P"

# 6. Refuse to build if any of the PHP webshells found on the VM came back.
if grep -rlE 'web-shell\.com|\$shellname=' --include='*.php' www rpcfw 2>/dev/null; then
    echo "patch-for-docker: webshell signature found (see above), aborting" >&2; exit 1
fi

# 7. The bin/supervisor.<module> wrappers are statically linked against an old glibc that
#    calls the vsyscall page. Docker Desktop / WSL2 and most current kernels do not map it,
#    so they segfault at once and the game servers never start. Replace them with a shell
#    loop that does the same job (restart the server when it crashes); originals kept as *.orig.
#    A server killed with SIGKILL is taken as a deliberate stop (run.sh stop uses kill -9).
for m in battle dataproxy lcserver phpproxy; do
    s=$m/bin/supervisor.$m
    [ -f "$s.orig" ] || mv "$s" "$s.orig"
    cat > "$s" <<'SUP'
#!/bin/sh
# Docker replacement for the original static supervisor (see supervisor.*.orig).
while :; do
    "$@"
    rc=$?
    echo "$(date '+%F %T') supervisor: $1 exited with status $rc"
    [ $rc -eq 137 ] && exit 0
    sleep 3
done
SUP
    chmod 755 "$s"; chown 500:500 "$s" "$s.orig"
done

# 8. Runtime dirs, no stale state from the VM.
for d in battle/log dataproxy/log lcserver/log lcserver/status phpproxy/log phpproxy/var rpcfw/log programs/nginx/logs; do
    mkdir -p "$d"
done
rm -f programs/mysql/var/mysql.pid programs/mysql/var/*.sock phpproxy/var/*.sock lcserver/.run.tmp
: > programs/nginx/logs/access.log
: > programs/nginx/logs/error.log
chown -h 500:500 www/T9NuoYa/rf/*
chown -R 500:500 battle/log dataproxy/log lcserver phpproxy rpcfw/log programs/nginx/logs ruffle_bridge \
                 www/app/Game www/core www/_admincp_v4/app www/portal rpcfw/lib/api rpcfw/optool/conf rpcfw/conf
echo "patch-for-docker: common done"
