"""Rename pet 83 and its evolution chain 108301-108360 to "Ong Hồng Đào" in the client's xmls.txt, and give them the
description of the server's own data (PET detail, translated) instead of the panda one of "Pet dự bị 60".

  pet.xml         name, description and petHome ("Đến từ đảo Greenbit") of 83 and 108301-108360.
  itemconfig.xml  egg 110083: name, "Pet dự bị60" and the panda sentence in its info.
The server side (PET t_name/name/detail, "桃红蜂") is rename_pet83.php. Re-runnable.
Usage: py -3 -I rename_pet83.py <xmls.txt in> <xmls.txt out>
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # py -I leaves the script's folder off sys.path
from add_pet_evolution_client import rewrite_zip  # noqa: E402

NAME = 'Ong Hồng Đào'
# Server PET detail: 生活在格林比特的特殊蜂，外形像是蚂蚁却会飞行。同时也是咚塔塔王国的人的交通工具之一。
DESC = ('Loài ong đặc biệt sống ở Greenbit, trông giống kiến nhưng biết bay. '
        'Cũng là một trong những phương tiện đi lại của người dân vương quốc Tontatta.')
HOME = 'Đến từ đảo Greenbit'
PANDA = 'Gấu trúc đến từ Phương Đông, tên Panda, thích ăn cà tím'
IDS = [83] + list(range(108301, 108361))


def edit_pet(xml, log):
    n = 0
    for i in IDS:
        xml, k = re.subn(r'(<pet id="%d" name=")[^"]*"( description=")[^"]*"' % i,
                         lambda m: m.group(1) + NAME + '"' + m.group(2) + '&quot;' + DESC + '&quot;"', xml)
        assert k == 1, (i, k)
        xml, k = re.subn(r'(<pet id="%d" [^>]*?\spetHome=")[^"]*"' % i, lambda m: m.group(1) + HOME + '"', xml)
        assert k == 1, (i, k)
        n += k
    log.append('pet.xml: %d names, descriptions, petHome' % n)
    return xml


def edit_item(xml, log):
    found = list(re.finditer(r'<item [^>]*?\bid="110083"[^>]*/>', xml))
    assert len(found) == 1
    m = found[0]
    el = re.sub(r'(\sname=")[^"]*"', lambda x: x.group(1) + NAME + '"', m.group(0), count=1)
    el = re.sub(r'Pet dự bị ?60', NAME, el)
    el = el.replace(PANDA, DESC.rstrip('.'))
    log.append('itemconfig.xml: 110083 %s' % ('changed' if el != m.group(0) else 'unchanged'))
    return xml[:m.start()] + el + xml[m.end():]


if __name__ == '__main__':
    sys.stdout.reconfigure(encoding='utf-8')
    print('\n'.join(rewrite_zip(sys.argv[1], sys.argv[2], {'pet.xml': edit_pet, 'itemconfig.xml': edit_item})))
