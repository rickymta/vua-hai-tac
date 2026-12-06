#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""Raise dataproxy's id counters above the largest ids already stored in MySQL.

dataproxy hands out new ids (uid, hid, item_id, brid, mid, ...) from counter files
dataproxy/data/<database>/<name>: 4 bytes, little-endian, the next id to hand out
(an empty file means "start at <default> from conf/id.xml"). It reserves ids in blocks of
max_buffer_num and writes the file again each time.

In Docker those files live in the container's writable layer, while the database lives in
a volume. Recreating the container (for example after a rebuild) brings back the counters
baked into the image, which are far behind the database, and the game then fails with
"Duplicate entry ... for key 'PRIMARY'" (battle records, heroes, items, mails...).

Run this before dataproxy starts. For every id named in conf/id.xml it takes the largest
value of every integer column with that name in the game database, and if the counter
would hand out a value at or below it, sets the counter to that value + 1. A counter is
never lowered. Connection settings come from dataproxy's own conf/config.xml.

Exit status 0 when every counter is in order, 1 when the database could not be read
within --wait seconds or a counter could not be written.
Works with Python 2.7 (CentOS 7 image) and Python 3.
"""
from __future__ import print_function

import argparse
import os
import re
import struct
import subprocess
import sys
import time

INT_TYPES = ("tinyint", "smallint", "mediumint", "int", "bigint")


def log(msg):
    print("[vht-sync-ids %s] %s" % (time.strftime("%H:%M:%S"), msg))
    sys.stdout.flush()


def xml_tag(block, name):
    m = re.search(r"<%s>\s*([^<]*?)\s*</%s>" % (name, name), block)
    return m.group(1) if m else None


def db_settings(config_path):
    conf = open(config_path).read()
    m = re.search(r"<db>(.*?)</db>", conf, re.S)
    if not m:
        raise SystemExit("vht-sync-ids: no <db> section in %s" % config_path)
    db = m.group(1)
    # The binary reads mdb_address/mdb_port (master) and falls back to 127.0.0.1;
    # <address>/<port> are only documentation in the shipped file.
    return {
        "host": xml_tag(db, "mdb_address") or "127.0.0.1",
        "port": xml_tag(db, "mdb_port") or "3306",
        "user": xml_tag(db, "user"),
        "passwd": xml_tag(db, "passwd") or "",
        "name": xml_tag(db, "name"),
    }


def id_definitions(id_xml_path):
    """[(name, default)] in file order."""
    text = open(id_xml_path).read()
    text = re.sub(r"<!--.*?-->", "", text, flags=re.S)
    out = []
    for block in re.findall(r"<id>(.*?)</id>", text, re.S):
        name = xml_tag(block, "name")
        if name:
            out.append((name, int(xml_tag(block, "default") or "1")))
    return out


class MySQL(object):
    def __init__(self, mysql_bin, s):
        self.cmd = [mysql_bin, "-h", s["host"], "-P", s["port"], "-u", s["user"],
                    "-N", "-B", s["name"]]
        # Keep the password out of the process list.
        self.env = dict(os.environ, MYSQL_PWD=s["passwd"])

    def query(self, sql):
        p = subprocess.Popen(self.cmd + ["-e", sql], stdout=subprocess.PIPE,
                             stderr=subprocess.PIPE, env=self.env)
        out, err = p.communicate()
        if p.returncode != 0:
            raise RuntimeError(err.decode("utf-8", "replace").strip())
        return [line.split("\t") for line in out.decode("utf-8", "replace").splitlines() if line]


def quote_ident(name):
    return "`" + name.replace("`", "``") + "`"


def db_maxima(db, names):
    """{id name: largest value in any integer column of that name}."""
    in_list = ",".join("'%s'" % n.replace("'", "''") for n in names)
    rows = db.query(
        "SELECT column_name, table_name, data_type FROM information_schema.columns "
        "WHERE table_schema = DATABASE() AND column_name IN (%s)" % in_list)
    tables = {}
    for col, table, dtype in rows:
        if dtype.lower() in INT_TYPES:
            tables.setdefault(col, []).append(table)
    maxima = {}
    for name, tabs in tables.items():
        parts = ["IFNULL((SELECT MAX(%s) FROM %s), 0)" % (quote_ident(name), quote_ident(t))
                 for t in tabs]
        expr = parts[0] if len(parts) == 1 else "GREATEST(%s)" % ", ".join(parts)
        maxima[name] = int(db.query("SELECT " + expr)[0][0])
    return maxima


def read_counter(path):
    """Next id the file would hand out, or None when the file is missing or empty."""
    try:
        data = open(path, "rb").read()
    except IOError:
        return None
    if len(data) < 4:
        return None
    return struct.unpack("<I", data[:4])[0]


def write_counter(path, value, owner_of):
    st = os.stat(owner_of)
    tmp = path + ".vht-tmp"
    f = open(tmp, "wb")
    f.write(struct.pack("<I", value))
    f.close()
    os.chown(tmp, st.st_uid, st.st_gid)
    os.chmod(tmp, 0o755 if not os.path.exists(path) else os.stat(path).st_mode & 0o7777)
    os.rename(tmp, path)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--dataproxy", default="/home/pirate/dataproxy")
    ap.add_argument("--mysql", default="/home/pirate/programs/mysql/bin/mysql")
    ap.add_argument("--wait", type=int, default=120,
                    help="seconds to keep retrying while the database is not reachable")
    ap.add_argument("--dry-run", action="store_true", help="only report")
    args = ap.parse_args()

    settings = db_settings(os.path.join(args.dataproxy, "conf", "config.xml"))
    ids = id_definitions(os.path.join(args.dataproxy, "conf", "id.xml"))
    store = os.path.join(args.dataproxy, "data", settings["name"])
    db = MySQL(args.mysql, settings)

    deadline = time.time() + args.wait
    while True:
        try:
            maxima = db_maxima(db, [n for n, _ in ids])
            break
        except Exception as e:  # MySQL not up yet, or briefly unreachable
            if time.time() >= deadline:
                log("cannot read database %s on %s:%s: %s"
                    % (settings["name"], settings["host"], settings["port"], e))
                return 1
            time.sleep(2)

    rc = 0
    changed = 0
    for name, default in ids:
        top = maxima.get(name, 0)
        path = os.path.join(store, name)
        cur = read_counter(path)
        next_id = default if cur is None else cur
        if top < next_id:
            continue
        want = top + 1
        if want > 0xFFFFFFFF:
            log("%s: largest id in the database (%d) does not fit the 32-bit counter" % (name, top))
            rc = 1
            continue
        log("%s: counter %s -> %d (largest in database: %d)"
            % (name, "empty" if cur is None else cur, want, top))
        if not args.dry_run:
            try:
                write_counter(path, want, store)
                changed += 1
            except (IOError, OSError) as e:
                log("%s: cannot write %s: %s" % (name, path, e))
                rc = 1
    if rc == 0:
        log("%d id counter(s) raised, all ahead of database %s" % (changed, settings["name"]))
    return rc


if __name__ == "__main__":
    sys.exit(main())
