"""Read the client's pet data out of xmls.txt for sync_pets_with_client.php.

Writes a JSON spec with:
  pets    every client pet that should be on the server as the client has it:
          all quality-8 pets (8 sao) that the server already has, plus Onimaru Vệ Hồ (72, 120001-120060)
          which the server lacks. Each entry holds the client attributes of pet.xml.
  growup  pet_growup.xml rows for the Onimaru chain (server PET_EVOLUTION).
  skills  pet_skill.xml (changePropertyID, increasePerLv) of every innate/learnable skill of those pets.
  items   itemconfig.xml entry of the Onimaru egg 1300005.

Usage: py -3 -I pets_from_client.py <xmls.txt> <server pet ids json> <spec.json out>
  <server pet ids json>: JSON list of the PET ids the server has (only quality-8 pets on it are synced).
"""
import json
import re
import sys
import zipfile
import xml.etree.ElementTree as ET

ONIMARU = ['72'] + [str(i) for i in range(120001, 120061)]
EGGS = ['1300005']


def main():
    z = zipfile.ZipFile(sys.argv[1])
    server_ids = set(str(i) for i in json.load(open(sys.argv[2], encoding='utf-8')))
    pets = {e.get('id'): dict(e.attrib) for e in ET.fromstring(z.read('pet.xml'))}
    growup = {e.get('id'): dict(e.attrib) for e in ET.fromstring(z.read('pet_growup.xml'))}
    skills = {e.get('id'): dict(e.attrib) for e in ET.fromstring(z.read('pet_skill.xml'))}
    # itemconfig.xml is not well-formed XML everywhere: take single elements with a regex.
    itemxml = z.read('itemconfig.xml').decode('utf-8')

    out = {'pets': {}, 'growup': {}, 'skills': {}, 'items': {}}
    for pid, p in pets.items():
        if (p.get('quality') == '8' and pid in server_ids) or pid in ONIMARU:
            out['pets'][pid] = p
    for pid in ONIMARU:
        row = growup.get(pets[pid]['petUpID'])
        assert row, 'no pet_growup row for %s' % pid
        out['growup'][row['id']] = row
    used = set()
    for p in out['pets'].values():
        used.add(p.get('natural_skills', ''))
        used.update(p.get('canLearnSkills', '').split(','))
    for s in sorted(x for x in used if x and x != '0'):
        assert s in skills, 'client has no pet_skill %s' % s
        out['skills'][s] = {k: skills[s][k] for k in ('id', 'name', 'changePropertyID', 'increasePerLv')}
    for iid in EGGS:
        m = re.search(r'<item [^>]*?\bid="%s"[^>]*/>' % iid, itemxml)
        assert m, 'no item %s' % iid
        out['items'][iid] = dict(re.findall(r'(\w+)="([^"]*)"', m.group(0)))
    json.dump(out, open(sys.argv[3], 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print('pets %d (Onimaru %d), growup %d, skills %d, items %d' % (
        len(out['pets']), len([p for p in out['pets'] if p in ONIMARU]), len(out['growup']),
        len(out['skills']), len(out['items'])))


if __name__ == '__main__':
    main()
