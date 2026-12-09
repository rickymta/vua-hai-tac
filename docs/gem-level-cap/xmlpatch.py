import json, re, sys, zipfile
src, tables, ids, outdir = sys.argv[1:5]
z = zipfile.ZipFile(src)
tbl = json.load(open(tables))
gem_ids = set(open(ids).read().strip().split(','))
# level_up_exp
x = z.read('level_up_exp.xml').decode('utf-8')
done = set()
def fix_tbl(m):
    e = m.group(0); i = re.search(r'\bid="(\d+)"', e).group(1)
    if i not in tbl: return e
    vals = tbl[i]
    for lv in range(2, 201):
        e, n = re.subn(r'\blv_%d="[^"]*"' % lv, 'lv_%d="%d"' % (lv, vals[str(lv)]), e)
        assert n == 1, (i, lv, n)
    done.add(i); return e
x2 = re.sub(r'<level_up_exp [^>]*>', fix_tbl, x)
assert done == set(tbl), set(tbl) - done
open(outdir + '/level_up_exp.xml', 'wb').write(x2.encode('utf-8'))
# itemconfig
y = z.read('itemconfig.xml').decode('utf-8')
seen = set()
def fix_item(m):
    e = m.group(0); i = re.search(r'\bid="(\d+)"', e)
    if not i or i.group(1) not in gem_ids or 'maxLevel="' not in e: return e
    seen.add(i.group(1))
    return re.sub(r'\bmaxLevel="\d+"', 'maxLevel="200"', e)
y2 = re.sub(r'<item [^>]*>', fix_item, y)
open(outdir + '/itemconfig.xml', 'wb').write(y2.encode('utf-8'))
print('tables', len(done), 'gems in client', len(seen), 'server-only gems', sorted(gem_ids - seen))
