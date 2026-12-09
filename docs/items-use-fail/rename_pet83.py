"""Rename pet 83 and its evolution chain 108301-108360 to "Ong Hồng Đào" in the client's xmls.txt.

  pet.xml         name of 83 and 108301-108360 ("Pet dự bị 60").
  itemconfig.xml  egg 110083: name, and "Pet dự bị60" in its info.
The server side (PET t_name/name, "桃红蜂") is rename_pet83.php. Re-runnable.
Usage: py -3 -I rename_pet83.py <xmls.txt in> <xmls.txt out>
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # py -I leaves the script's folder off sys.path
from add_pet_evolution_client import rewrite_zip  # noqa: E402

NAME = 'Ong Hồng Đào'
IDS = [83] + list(range(108301, 108361))


def edit_pet(xml, log):
    n = 0
    for i in IDS:
        xml, k = re.subn(r'(<pet id="%d" name=")[^"]*"' % i, lambda m: m.group(1) + NAME + '"', xml)
        assert k == 1, (i, k)
        n += k
    log.append('pet.xml: %d names' % n)
    return xml


def edit_item(xml, log):
    found = list(re.finditer(r'<item [^>]*?\bid="110083"[^>]*/>', xml))
    assert len(found) == 1
    m = found[0]
    el = re.sub(r'(\sname=")[^"]*"', lambda x: x.group(1) + NAME + '"', m.group(0), count=1)
    el = re.sub(r'Pet dự bị ?60', NAME, el)
    log.append('itemconfig.xml: 110083 %s' % ('changed' if el != m.group(0) else 'unchanged'))
    return xml[:m.start()] + el + xml[m.end():]


if __name__ == '__main__':
    sys.stdout.reconfigure(encoding='utf-8')
    print('\n'.join(rewrite_zip(sys.argv[1], sys.argv[2], {'pet.xml': edit_pet, 'itemconfig.xml': edit_item})))
