#!/usr/bin/env python3
"""Dọn bảng t_hero_formation sau khi giới hạn trận hình về tối đa 5 slot.

Trước đây btstore/FORMATION mở 9 slot ở cấp 10, nên một số trận hình có tướng
đứng ở vị trí giờ đã bị đóng. Phía battle (EnFormation::getFormationInfo) đọc
thẳng cả 9 cột hid1..hid9 mà không kiểm tra vị trí mở, nên phải dọn dữ liệu.

Với mỗi dòng:
  - giữ nguyên tướng đang ở vị trí còn mở;
  - chuyển tướng ở vị trí bị đóng sang vị trí mở còn trống (theo thứ tự mở,
    ưu tiên tướng chính);
  - tướng không còn chỗ thì bỏ khỏi trận hình (tướng vẫn còn, chỉ không ra trận).

Danh sách vị trí mở lấy từ btstore/FORMATION đã sửa trong repo.

Cách dùng (chạy trên máy có docker, container vht-db đang chạy):
  python fix_formation_5slots.py            # chạy thử, chỉ in kế hoạch và SQL
  python fix_formation_5slots.py --apply    # sao lưu bảng rồi cập nhật
Nên chạy khi người chơi đã thoát (phiên đăng nhập giữ bản trận hình cũ).
"""
import os
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
BTSTORE = os.path.join(HERE, '..', '..', 'source', 'home', 'pirate', 'rpcfw', 'data', 'btstore', 'FORMATION')
DB_CONTAINER = 'vht-db'
DB_NAME = 'pirate20002'
CACHE_CONTAINER = 'vht-cache'


def php_unserialize(s, i=0):
    t = s[i]
    if t == 'i':
        j = s.index(';', i)
        return int(s[i + 2:j]), j + 1
    if t == 's':
        j = s.index(':', i + 2)
        n = int(s[i + 2:j])
        return s[j + 2:j + 2 + n], j + 2 + n + 2
    if t == 'a':
        j = s.index(':', i + 2)
        n = int(s[i + 2:j])
        i = j + 2
        d = {}
        for _ in range(n):
            k, i = php_unserialize(s, i)
            v, i = php_unserialize(s, i)
            d[k] = v
        assert s[i] == '}'
        return d, i + 1
    raise ValueError('unsupported type %r at %d' % (t, i))


def load_conf():
    data = open(BTSTORE, 'rb').read().decode('latin-1')
    conf, end = php_unserialize(data)
    assert end == len(data)
    out = {}
    for fid, f in conf.items():
        order = list(f['order'].values())
        need = list(f['needScFmtLevel'].values())
        if len(order) > 5 or len(need) > 5:
            sys.exit('btstore/FORMATION vẫn còn hơn 5 slot cho fid %s: chưa sửa file cấu hình?' % fid)
        out[int(fid)] = (order, need)
    return out


def mysql(sql, capture=True):
    env = dict(os.environ, MSYS_NO_PATHCONV='1')
    cmd = ['docker', 'exec', '-i', DB_CONTAINER, 'sh', '-c',
           'cd /home/pirate/programs/mysql && bin/mysql -uroot -N --batch ' + DB_NAME]
    r = subprocess.run(cmd, input=sql.encode('utf-8'), capture_output=capture, env=env)
    if r.returncode != 0:
        sys.exit('mysql lỗi: %s' % r.stderr.decode('utf-8', 'replace'))
    return r.stdout.decode('utf-8', 'replace') if capture else ''


def plan(conf):
    rows = mysql('SELECT f.uid, f.fid, f.level, f.hid1, f.hid2, f.hid3, f.hid4, f.hid5, f.hid6, f.hid7, f.hid8, f.hid9, '
                 'IFNULL(u.master_hid, 0) FROM t_hero_formation f LEFT JOIN t_user u ON u.uid = f.uid;')
    changes = []
    for line in rows.splitlines():
        if not line.strip():
            continue
        v = [int(x) for x in line.split('\t')]
        uid, fid, level, old, master = v[0], v[1], v[2], v[3:12], v[12]
        if fid not in conf:
            print('Bỏ qua uid=%d fid=%d: fid không có trong cấu hình' % (uid, fid))
            continue
        order, need = conf[fid]
        open_pos = [order[i] for i in range(len(order)) if level >= need[i]]
        if all(old[p] == 0 for p in range(9) if p not in open_pos):
            continue
        new = [old[p] if p in open_pos else 0 for p in range(9)]
        homeless = [old[p] for p in range(9) if p not in open_pos and old[p]]
        homeless.sort(key=lambda h: h != master)  # tướng chính trước
        dropped = []
        for hid in homeless:
            free = [p for p in open_pos if new[p] == 0]
            if free:
                new[free[0]] = hid
            else:
                dropped.append(hid)
        if master and master in old and master not in new:
            sys.exit('uid=%d fid=%d: không giữ được tướng chính %d, cần xử lý tay' % (uid, fid, master))
        changes.append((uid, fid, level, old, new, dropped))
    return changes


MC_DEL = r'''
import socket, sys
s = socket.create_connection(('127.0.0.1', 11211))
for k in sys.argv[1:]:
    s.sendall(('delete %s\r\n' % k).encode())
    print(k + ' ' + s.recv(1024).decode().strip())
'''


def drop_battle_info_cache(uids):
    """Xoá bản đệm thông tin chiến đấu (EnUser::getBattleInfoKey) để battle tính lại từ trận hình mới."""
    keys = ['%s.battle_info#%d' % (DB_NAME, uid) for uid in uids]
    env = dict(os.environ, MSYS_NO_PATHCONV='1')
    r = subprocess.run(['docker', 'exec', '-i', CACHE_CONTAINER, 'python', '-'] + keys,
                       input=MC_DEL.encode(), capture_output=True, env=env)
    print(r.stdout.decode('utf-8', 'replace').strip() or r.stderr.decode('utf-8', 'replace').strip())


def update_sql(uid, fid, old, new):
    sets = ', '.join('hid%d = %d' % (i + 1, new[i]) for i in range(9))
    where = ' AND '.join('hid%d = %d' % (i + 1, old[i]) for i in range(9))
    return 'UPDATE t_hero_formation SET %s WHERE uid = %d AND fid = %d AND %s;' % (sets, uid, fid, where)


def main():
    if hasattr(sys.stdout, 'reconfigure'):
        sys.stdout.reconfigure(encoding='utf-8')
    apply = '--apply' in sys.argv
    conf = load_conf()
    changes = plan(conf)
    if not changes:
        print('Không có trận hình nào có tướng ở vị trí đã đóng. Không cần làm gì.')
        return
    for uid, fid, level, old, new, dropped in changes:
        print('uid=%d fid=%d level=%d\n  cũ: %s\n  mới: %s%s' % (
            uid, fid, level, old, new, ('\n  bỏ khỏi trận hình: %s' % dropped) if dropped else ''))
    sql = '\n'.join(update_sql(uid, fid, old, new) for uid, fid, _, old, new, _ in changes)
    if not apply:
        print('\n-- SQL sẽ chạy (thêm --apply để thực hiện):\n' + sql)
        return
    backup = 't_hero_formation_bak_5slot_%s' % time.strftime('%Y%m%d%H%M%S')
    mysql('CREATE TABLE %s LIKE t_hero_formation; INSERT INTO %s SELECT * FROM t_hero_formation;' % (backup, backup))
    mysql('START TRANSACTION;\n%s\nCOMMIT;' % sql)
    drop_battle_info_cache(sorted(set(c[0] for c in changes)))
    left = plan(conf)
    print('\nĐã sao lưu bảng vào %s và cập nhật %d dòng. Còn lại %d dòng chưa sạch%s.' % (
        backup, len(changes), len(left), ' (dữ liệu vừa đổi, chạy lại script)' if left else ''))


if __name__ == '__main__':
    main()
