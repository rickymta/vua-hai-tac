# syntax=docker/dockerfile:1
#
# VHT (Vua Hải Tặc web, BabelTime 2013–2015) – original server stack + Ruffle client
# in one container (target "single") or as 6 services (target "split").
# Build from the project root:
#     docker compose -f docker/docker-compose.yml build         one container
#     docker compose -f docker/docker-compose.split.yml build   6 services
#
# The game binaries (lcserver, battle, dataproxy, phpproxy) and the bundled
# MySQL 5.1 / PHP 5.5 / nginx / memcached were built on CentOS 6 x86_64.
# CentOS 6's own glibc (2.12) crashes under the WSL2/Docker Desktop kernel
# (no vsyscall), so the image uses CentOS 7: glibc is backward compatible and
# the CentOS 6 binaries run unchanged. The two libraries CentOS 7 no longer
# ships (libevent 1.4 for memcached, pcre 7 for nginx) are taken from the
# official CentOS 6 RPMs after a GPG check. Nothing is copied from the old,
# previously infected VM except the game's own files.
FROM centos:7.9.2009 AS base

COPY docker/epel7-archive.repo /etc/yum.repos.d/epel7-archive.repo
RUN sed -i -e 's/^mirrorlist=/#mirrorlist=/' \
           -e 's|^#baseurl=http://mirror.centos.org/centos/\$releasever|baseurl=https://vault.centos.org/7.9.2009|' \
           /etc/yum.repos.d/CentOS-Base.repo \
 && yum -y --disablerepo='*' --enablerepo=base,updates,epel7-archive install \
        glibc libstdc++ libgcc openssl-libs zlib readline ncurses-libs libcurl \
        bzip2-libs libxml2 libmcrypt \
        psmisc net-tools procps-ng which python \
 && yum clean all && rm -rf /var/cache/yum

# CentOS 6 compat libraries: libevent-1.4.so.2 (memcached), libpcre.so.0 (nginx).
RUN set -e; cd /tmp \
 && rpm --import https://vault.centos.org/6.10/os/x86_64/RPM-GPG-KEY-CentOS-6 \
 && for p in libevent-1.4.13-4.el6.x86_64.rpm pcre-7.8-7.el6.x86_64.rpm; do \
        curl -fsSLO https://vault.centos.org/6.10/os/x86_64/Packages/$p; \
        rpm -K $p | grep -q 'pgp' && rpm -K $p | grep -qv 'NOT OK'; \
        mkdir -p x && (cd x && rpm2cpio ../$p | cpio -idm --quiet); \
    done \
 && mkdir -p /opt/c6compat/lib64 \
 && cp -a x/usr/lib64/libevent-1.4.so.2* x/lib64/libpcre.so.0* /opt/c6compat/lib64/ \
 && echo /opt/c6compat/lib64 > /etc/ld.so.conf.d/c6compat.conf && ldconfig \
 && rm -rf /tmp/x /tmp/*.rpm

RUN groupadd -g 500 pirate && useradd -u 500 -g 500 -d /home/pirate -M -s /bin/bash pirate

# Game server, web portal, bundled runtimes and MySQL data (source/home/pirate mirrors the VM).
COPY --chown=500:500 source/home/pirate/ /home/pirate/
# Flash client (Main.swf, modules, assets) and portal resources.
COPY --chown=500:500 assets/T9NuoYa/ /home/pirate/www/T9NuoYa/
COPY --chown=500:500 assets/WebRes/ /home/pirate/www/WebRes/
# New portal (home, login/register, card top-up, gold transfer, /play.php); overwrites the old
# index.php/member.php/app/Game pages. patch-for-docker.sh common deletes the rest of the old portal.
COPY --chown=500:500 portal/www/ /home/pirate/www/
# Ruffle (Flash emulator), the Ruffle page and the WebSocket->TCP bridge.
COPY --chown=500:500 Tool/ruffle/ruffle.js Tool/ruffle/LICENSE_APACHE Tool/ruffle/LICENSE_MIT /home/pirate/www/ruffle/
COPY --chown=500:500 Tool/ruffle/*.wasm /home/pirate/www/ruffle/
COPY --chown=500:500 ruffle/T9NuoYa_ruffle.html /home/pirate/www/T9NuoYa/
# IBM Plex Sans (SIL OFL 1.1, @ibm/plex-sans 2.0.0): the Ruffle page draws the game's device fonts with it.
COPY --chown=500:500 ruffle/fonts/ /home/pirate/www/T9NuoYa/fonts/
# Main.swf rebuilt for Ruffle (load-time fixes, see ruffle/patches). Served as rf/Main.swf:
# loading.swf only accepts a file named Main.swf, and Main loads its assets relative to itself.
COPY --chown=500:500 ruffle/patched/rf/Main.swf /home/pirate/www/T9NuoYa/rf/Main.swf
# Module SWFs with int->Number fixes for resources above 2^31 (see ruffle/module-patches, ruffle/build_modules.sh).
COPY --chown=500:500 ruffle/patched/modules/ /home/pirate/www/T9NuoYa/assets/modules/
# UI SWFs with Chinese text images redrawn in Vietnamese (docs/red-paper): moduleUi/swfs/redPaperModule.swf, ui/UIAsset.swf.
COPY --chown=500:500 ruffle/patched/moduleUi/ /home/pirate/www/T9NuoYa/assets/moduleUi/
COPY --chown=500:500 ruffle/patched/ui/ /home/pirate/www/T9NuoYa/assets/ui/
COPY --chown=500:500 ruffle/ws_tcp_bridge.py /home/pirate/ruffle_bridge/

# Admin dashboard (nginx/php-fpm config templates, PHP code, static UI).
COPY --chown=500:500 admin/ /home/pirate/admin/

COPY docker/patch-for-docker.sh docker/patch-for-split.sh docker/entrypoint.sh docker/vht-service.sh \
     docker/vht-sync-ids.py /usr/local/bin/
RUN chmod 755 /usr/local/bin/patch-for-docker.sh /usr/local/bin/patch-for-split.sh \
              /usr/local/bin/entrypoint.sh /usr/local/bin/vht-service.sh /usr/local/bin/vht-sync-ids.py \
 && /usr/local/bin/patch-for-docker.sh common

# ---- 6 services (docker-compose.split.yml): same image, one command per service ----
FROM base AS split
ARG VHT_NET=172.30.0
RUN VHT_NET=$VHT_NET /usr/local/bin/patch-for-split.sh
# Danh mục vật phẩm/tướng của admin: tên từ xmls.txt của client (đã chép ở trên), id từ btstore; không commit vào git.
RUN python /home/pirate/admin/tools/build_catalog.py && chown -R 500:500 /home/pirate/admin/data
STOPSIGNAL SIGTERM
ENTRYPOINT ["/usr/local/bin/vht-service.sh"]

# ---- one container with the whole stack (docker-compose.yml); default target ----
FROM base AS single
RUN /usr/local/bin/patch-for-docker.sh single

# 80: portal + Ruffle page, 8003: WebSocket bridge used by Ruffle, 8002: raw lcserver (old Flash Player only)
EXPOSE 80 8003 8002
# Game database. A new named volume is seeded from the image the first time.
VOLUME /home/pirate/programs/mysql/var

STOPSIGNAL SIGTERM
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
