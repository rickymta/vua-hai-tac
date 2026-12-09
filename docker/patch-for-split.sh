#!/bin/sh
# Build-time changes for the 7-service layout (docker/docker-compose.split.yml), applied
# on top of "patch-for-docker.sh common". Every edited file keeps a *.orig copy next to it.
#
# The old C++ servers are configured with IP addresses (listen addresses, allowed client
# ranges), so every service has a fixed address on the compose network VHT_NET.0/24:
#   .10 db (MySQL)  .11 cache (memcached)  .12 dataproxy  .13 battle
#   .14 logic (lcserver + php-fpm + phpproxy)  .15 web (nginx + Ruffle + WebSocket bridge)
#   .16 admin (nginx :8080 for the admin dashboard; its PHP runs in logic, php-fpm pool [admin] :5556)
set -eu
N=${VHT_NET:-172.30.0}
DB=$N.10; CACHE=$N.11; DATA=$N.12; BATTLE=$N.13; LOGIC=$N.14; WEB=$N.15; ADMIN=$N.16
P=/home/pirate
cd "$P"

keep() { [ -f "$1.orig" ] || cp -p "$1" "$1.orig"; }

# Addresses for vht-service.sh at run time.
cat > /etc/vht-split.env <<EOF
VHT_NET=$N
DB=$DB
CACHE=$CACHE
DATA=$DATA
BATTLE=$BATTLE
LOGIC=$LOGIC
WEB=$WEB
ADMIN=$ADMIN
EOF

# 1. lcserver (logic): players connect to the logic container. The private listener stays on
#    127.0.0.1 because its only clients, phpproxy and the PHP scripts, run in the same container.
keep lcserver/conf/game20002.xml
sed -i "s#<listen_address>192\.168\.0\.142</listen_address>#<listen_address>$LOGIC</listen_address>#" lcserver/conf/game20002.xml
grep -q "<listen_address>$LOGIC</listen_address>" lcserver/conf/game20002.xml

# 2. dataproxy: MySQL and memcached live in their own containers; accept clients from the
#    compose network (phpproxy in logic), not only 127.0.0.1.
# 3. phpproxy (logic): the stat/data modules are dataproxy, battle is the battle container;
#    lcserver stays on 127.0.0.1:8002 (same container).
keep dataproxy/conf/config.xml
keep phpproxy/conf/module.xml
python - "$DB" "$CACHE" "$DATA" "$BATTLE" "$N" <<'PY'
import re, sys
db, cache, data, battle, net = sys.argv[1:6]

def edit(path, subs):
    s = open(path).read()
    for pat, rep in subs:
        s, n = re.subn(pat, rep, s, count=1, flags=re.S)
        if n != 1:
            sys.exit("patch-for-split: %s: pattern not found: %s" % (path, pat))
    open(path, "w").write(s)

# The dataproxy binary does not read <address>: it reads db.mdb_address/mdb_port (master),
# db.sdb_address/sdb_port (slave) and memcache.lc_address/lc_port, memcache.db_address/db_port,
# all of which default to 127.0.0.1. Declare them explicitly (the <address> lines are kept
# in step for readers of the file).
edit("dataproxy/conf/config.xml", [
    (r"(<db>.*?<address>)127\.0\.0\.1(</address>)", r"\g<1>" + db + r"\2"),
    (r"(<memcache>.*?<address>)127\.0\.0\.1(</address>)", r"\g<1>" + cache + r"\2"),
    (r"(<db>)",
     r"\1\n\t\t\t\t\t<mdb_address>%s</mdb_address>\n\t\t\t\t\t<mdb_port>3306</mdb_port>"
     r"\n\t\t\t\t\t<sdb_address>%s</sdb_address>\n\t\t\t\t\t<sdb_port>3306</sdb_port>" % (db, db)),
    (r"(<memcache>)",
     r"\1\n\t\t\t\t\t<lc_address>%s</lc_address>\n\t\t\t\t\t<lc_port>11211</lc_port>"
     r"\n\t\t\t\t\t<db_address>%s</db_address>\n\t\t\t\t\t<db_port>11211</db_port>" % (cache, cache)),
    (r"(<allowed_hosts>.*?<host>127\.0\.0\.1</host>)",
     r"\1\n\t\t\t<host>%s.1-%s.254</host>" % (net, net)),
])
edit("phpproxy/conf/module.xml", [
    (r"(<name>stat</name>.*?<host>)127\.0\.0\.1(</host>)", r"\g<1>" + data + r"\2"),
    (r"(<name>battle</name>.*?<host>)127\.0\.0\.1(</host>)", r"\g<1>" + battle + r"\2"),
    (r"(<name>data</name>.*?<host>)127\.0\.0\.1(</host>)", r"\g<1>" + data + r"\2"),
])
PY

# 4. PHP (runs in logic): MySQL is the db container; scripts reach lcserver's private port
#    locally and dataproxy on its own address; the recharge API is served by web:10001.
for f in www/core/config.php www/_admincp_v4/app/DbConfig.php \
         rpcfw/lib/api/hzw_addhero.php rpcfw/lib/api/hzw_mail.php rpcfw/lib/api/hzw_recharge.php; do
    keep "$f"
    sed -i "s/192\.168\.0\.142/$DB/g" "$f"
    grep -q "$DB" "$f"
done
f=rpcfw/optool/conf/Server.cfg.php; keep "$f"
sed -i -e "s/\(LCSERVER_PUBLIC_HOST *= *'\)192\.168\.0\.142'/\1$LOGIC'/" \
       -e "s/\(LCSERVER_PRIVATE_HOST *= *'\)192\.168\.0\.142'/\1127.0.0.1'/" \
       -e "s/\(DATAPROXY_LISTEN_HOST *= *'\)192\.168\.0\.142'/\1$DATA'/" "$f"
! grep -q 192.168.0.142 "$f"
f=rpcfw/conf/WhiteList.cfg.php; keep "$f"
sed -i "s/'192\.168\.0\.142'/'$LOGIC','$WEB'/" "$f"
grep -q "'$WEB'" "$f"
# (The portal reaches web:10001 itself: www/portal/lib/bootstrap.php reads WEB from /etc/vht-split.env.)

# 5. nginx (web): PHP is executed by php-fpm in logic (same file paths in both containers).
f=programs/nginx/conf/nginx.conf; keep "$f"
sed -i "s#fastcgi_pass   127\.0\.0\.1:5555;#fastcgi_pass   $LOGIC:5555;#" "$f"
! grep -q 'fastcgi_pass *127\.0\.0\.1' "$f"

# 6. admin dashboard (service "admin"): a second nginx on :8080 serving /home/pirate/admin/public;
#    /api/*.php runs in logic under its own php-fpm pool [admin] (:5556, only $ADMIN may connect).
[ -f admin/conf/fpm-admin.conf ] && [ -f admin/conf/nginx-admin.conf ]
f=programs/php/etc/php-fpm.conf; keep "$f"
grep -q '^\[admin\]' "$f" || sed "s#__ADMIN_IP__#$ADMIN#g" admin/conf/fpm-admin.conf >> "$f"
grep -q "^listen.allowed_clients = $ADMIN\$" "$f"
f=programs/nginx/conf/admin.conf
sed "s#__LOGIC_IP__#$LOGIC#g" admin/conf/nginx-admin.conf > "$f"
grep -q "fastcgi_pass   $LOGIC:5556;" "$f"
# The game portal (port 80) must not serve the old admin panel of the game.
f=programs/nginx/conf/nginx.conf
# The portal pages T9NuoYa*.html are served as static files; never let browsers cache them (sid/session changes).
grep -q '^ *location ~ \^/T9NuoYa/' "$f" || sed -i 's#^\( *\)error_page   500 502 503 504  /50x.html;#\1location ~ ^/T9NuoYa/.*\\.html$ { root /home/pirate/www; add_header Cache-Control no-cache; }\n&#' "$f"
grep -q '^ *location ~ \^/T9NuoYa/\.\*\\\.html\$ { root /home/pirate/www; add_header Cache-Control no-cache; }' "$f"
# Client config (xmls.txt, a zip Ruffle fetches itself): revalidate every load, or a stale cached copy keeps
# old title.xml/itemconfig.xml and the client crashes on ids it does not know (HUD missing).
grep -q 'T9NuoYa/assets/xmls/' "$f" || sed -i 's#^\( *\)error_page   500 502 503 504  /50x.html;#\1location ^~ /T9NuoYa/assets/xmls/ { root /home/pirate/www; add_header Cache-Control no-cache; }\n&#' "$f"
grep -q '^ *location \^~ /T9NuoYa/assets/xmls/ { root /home/pirate/www; add_header Cache-Control no-cache; }' "$f"
# Activity schedule (admin page "Hoạt động", docs/superpowers/specs/2026-12-07-activity-manager-design.md):
# xmls.txt is rewritten by PHP in logic (rpcfw/www/activity_xmls.php) from the static file, which it reads back
# from here as xmls.base.txt (only logic may fetch it). On any error the PHP returns the static file unchanged.
grep -q 'activity_xmls.php' "$f" || sed -i 's#^\( *\)error_page   500 502 503 504  /50x.html;#\1location = /T9NuoYa/assets/xmls/xmls.txt { include fastcgi_params; fastcgi_pass '"$LOGIC"':5555; fastcgi_param SCRIPT_FILENAME /home/pirate/rpcfw/www/activity_xmls.php; fastcgi_param XMLS_BASE http://'"$WEB"'/T9NuoYa/assets/xmls/xmls.base.txt; }\n\1location = /T9NuoYa/assets/xmls/xmls.base.txt { allow '"$LOGIC"'; deny all; alias /home/pirate/www/T9NuoYa/assets/xmls/xmls.txt; }\n&#' "$f"
grep -q "fastcgi_param SCRIPT_FILENAME /home/pirate/rpcfw/www/activity_xmls.php; fastcgi_param XMLS_BASE http://$WEB/" "$f"
# Main.swf and module SWFs are patched in place (ruffle/patches, ruffle/module-patches): revalidate every load,
# or browsers keep the old file for days (the originals carry a 2015 Last-Modified, so heuristic caching is long).
grep -q 'T9NuoYa/(rf/Main' "$f" || sed -i 's#^\( *\)error_page   500 502 503 504  /50x.html;#\1location ~ ^/T9NuoYa/(rf/Main\\.swf|(rf/)?assets/modules/.*\\.swf)$ { root /home/pirate/www; add_header Cache-Control no-cache; }\n&#' "$f"
grep -qF 'location ~ ^/T9NuoYa/(rf/Main\.swf|(rf/)?assets/modules/.*\.swf)$ { root /home/pirate/www; add_header Cache-Control no-cache; }' "$f"
grep -q '_admincp_v4' "$f" || sed -i 's#^\( *\)error_page   500 502 503 504  /50x.html;#\1location ^~ /_admincp_v4 { return 404; }\n&#' "$f"
grep -q '^ *location \^~ /_admincp_v4 { return 404; }' "$f"
# Never reachable from the public web: phpMyAdmin (old copy from the VM) and the old portal endpoints
# (core/Cx_Ajax.php login/register, app/dh/ajax.php exchange) that build SQL from raw request input and
# keep plain-text passwords. The new portal (portal/www) does not use them over HTTP.
for p in /phpMyAdmin /core/ /app/dh/; do
    grep -qF "location ^~ $p { return 404; }" "$f" || sed -i 's#^\( *\)error_page   500 502 503 504  /50x.html;#\1location ^~ '"$p"' { return 404; }\n&#' "$f"
    grep -qF "location ^~ $p { return 404; }" "$f"
done
mkdir -p admin/log
chown -R 500:500 admin programs/nginx/conf/admin.conf

# 7. Module vhtadmin (write route 3 of the admin dashboard): copied into rpcfw/module/vhtadmin/ and
#    declared in def/Classes.def.php and FrameworkConfig::$ARR_PRIVATE_METHOD (keeps *.orig, idempotent).
sh admin/tools/patch-rpcfw.sh

chown 500:500 lcserver/conf/game20002.xml dataproxy/conf/config.xml phpproxy/conf/module.xml \
    www/core/config.php www/_admincp_v4/app/DbConfig.php \
    rpcfw/lib/api/hzw_*.php rpcfw/optool/conf/Server.cfg.php rpcfw/conf/WhiteList.cfg.php
echo "patch-for-split: done ($N.0/24)"
