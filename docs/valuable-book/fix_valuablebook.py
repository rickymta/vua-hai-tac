# Sắp lại Cẩm nang hải tặc (valuablebook.xml trong xmls.txt) theo thứ tự mở thật của công tắc (SWITCH -> TASKS).
# py -3 -I fix_valuablebook.py <xmls.txt vào> <xmls.txt ra>
import sys, re, zipfile, shutil, os
src, dst = sys.argv[1], sys.argv[2]
ORDER = [54,60,19,1,2,4,6,7,8,9,38,14,15,12,20,22,10,13,16,21,23,40,24,25,26,27,36,29,28,31,32,
         47,45,46,43,44,55,63,50,51,41,48,49,53,56,58,61,62,52]
REMOVE = []
EDITS = {  # nodeId: [(cũ, mới), ...]
  54: [('Lv.101,', 'Lv.1,'), ('[Chính] Bốc phét và tiêu cực', '[Chính]Bắt đầu thám hiểm')],
  60: [('Lv.120, sẽ mở |', 'Lv.1,sẽ mở|'), ('[Chính] Vua hề!', '[Chính]Bắt đầu thám hiểm')],
  19: [('Lv.14,', 'Lv.1,'), ('[Chính]đấu trường', '[Chính]Tàu chiến bốc cháy')],
  63: [('Lv.111,', 'Lv.70,'), ('[Chính]Trí tuệ của gấu!', '[Chính]Thần binh tập kết')],
  52: [('Lv.99,', 'Lv.148,'), ('[chính] Sân Perona', '[Chính]Nghênh đón chính diện 3 Đại tướng')],
}
zin = zipfile.ZipFile(src)
xml = zin.read('valuablebook.xml').decode('utf-8')
PAT = r'  <valuablebook nodeId="(\d+)"[^\n]*/>[ \t]*\n'
els = re.findall(PAT, xml)
blocks = {int(m.group(1)): m.group(0).rstrip() + '\n' for m in re.finditer(PAT, xml)}
assert len(blocks) == len(els) == 49, len(blocks)
assert sorted(ORDER + REMOVE) == sorted(blocks), set(blocks) ^ set(ORDER + REMOVE)
for nid, reps in EDITS.items():
    for a, b in reps:
        assert blocks[nid].count(a) == 1, (nid, a)
        blocks[nid] = blocks[nid].replace(a, b)
body = ''.join(blocks[n] for n in ORDER)
head = xml[:xml.index('  <valuablebook')]
tail = xml[xml.rindex('/>\n') + 3:]
new = head + body + tail
tmp = dst + '.tmp'
with zipfile.ZipFile(tmp, 'w') as zout:
    for info in zin.infolist():
        data = new.encode('utf-8') if info.filename == 'valuablebook.xml' else zin.read(info.filename)
        zout.writestr(info, data, compress_type=info.compress_type)
zin.close()
os.replace(tmp, dst)
print('ok', len(ORDER), 'nodes')
