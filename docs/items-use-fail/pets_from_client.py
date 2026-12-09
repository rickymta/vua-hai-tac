"""Read the client's pet data out of xmls.txt for sync_pets_with_client.php.

Writes a JSON spec with:
  pets    every client pet that should be on the server as the client has it: the quality-8 pets (8 sao)
          the server already had, and every pet the server lacked (_new: 1; Onimaru Vệ Hồ, Dực Long Ancalagon,
          the "Pet dự bị" placeholders, Đại Địa Thiểm Trư, Carrot Nguyệt Sư).
          Each entry holds the client attributes of pet.xml.
  growup  pet_growup.xml rows the new pets evolve through (server PET_EVOLUTION).
  skills  pet_skill.xml (changePropertyID, increasePerLv) of every innate/learnable skill of those pets.
  items   itemconfig.xml entries of the new pets' eggs the server lacked.

Usage: py -3 -I pets_from_client.py <xmls.txt> <server_ids_before_sync.json> <spec.json out>
  server_ids_before_sync.json: {"pet": [...], "items": [...], "pet_evolution": [...]} ids the server had before
  these syncs (kept in this folder), so the spec stays the same when the script is run again later.
"""
import json
import re
import sys
import zipfile
import xml.etree.ElementTree as ET



def main():
    z = zipfile.ZipFile(sys.argv[1])
    before = json.load(open(sys.argv[2], encoding='utf-8'))
    server_ids = set(str(i) for i in before['pet'])
    server_items = set(str(i) for i in before['items'])
    pets = {e.get('id'): dict(e.attrib) for e in ET.fromstring(z.read('pet.xml'))}
    growup = {e.get('id'): dict(e.attrib) for e in ET.fromstring(z.read('pet_growup.xml'))}
    skills = {e.get('id'): dict(e.attrib) for e in ET.fromstring(z.read('pet_skill.xml'))}
    # itemconfig.xml is not well-formed XML everywhere: take single elements with a regex.
    itemxml = z.read('itemconfig.xml').decode('utf-8')

    out = {'pets': {}, 'growup': {}, 'skills': {}, 'items': {}}
    new = [pid for pid in pets if pid not in server_ids]
    for pid, p in pets.items():
        if p.get('quality') == '8' and pid in server_ids:
            out['pets'][pid] = p
    for pid in new:
        out['pets'][pid] = dict(pets[pid], _new=1)
        # Like the server's own pets that cannot evolve, a petUpID with no pet_growup row stays as it is.
        row = growup.get(pets[pid]['petUpID'])
        if row:
            out['growup'][row['id']] = row
    for row in out['growup'].values():
        assert row['upedPetID'] in ('', '0') or row['upedPetID'] in pets, 'growup %s -> unknown pet' % row['id']
    used = set()
    for p in out['pets'].values():
        used.add(p.get('natural_skills', ''))
        used.update(p.get('canLearnSkills', '').split(','))
    for s in sorted(x for x in used if x and x != '0'):
        assert s in skills, 'client has no pet_skill %s' % s
        out['skills'][s] = {k: skills[s][k] for k in ('id', 'name', 'changePropertyID', 'increasePerLv')}
    for m in re.finditer(r'<item [^>]*?\buse_getItem="\d+"[^>]*/>', itemxml):
        a = dict(re.findall(r'(\w+)="([^"]*)"', m.group(0)))
        if a['use_getItem'] in new and a['id'] not in server_items and a.get('itemClass') == '9':
            out['items'][a['id']] = a
    json.dump(out, open(sys.argv[3], 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print('pets %d (new %d), growup %d, skills %d, items %s' % (
        len(out['pets']), len(new), len(out['growup']), len(out['skills']), sorted(out['items'])))


if __name__ == '__main__':
    main()
