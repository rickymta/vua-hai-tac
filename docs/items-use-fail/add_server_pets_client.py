"""Put the server-only pets into the client's xmls.txt: the evolution chain of pet 83 (108301-108360).

The server has pet 83 (桃红蜂) evolving 108300 -> 108301 ... -> 108360; the client has pet 83 as "Pet dự bị 60" with
petUpID 108300 and maxId 108335, but neither the stage pets nor any pet_growup rows, so its evolve window is empty.

  pet.xml         pet 83: the stat fields take the server's values (name, picture, description and the other
                  client-only fields stay), maxId = 108360. After it, one <pet> per stage 108301-108360: a copy of 83
                  with id and the server's values of that stage. The last stage (server evolution_id 108360, which has
                  no PET_EVOLUTION row, so the server refuses to evolve it) gets petUpID 0, so the client says it
                  cannot evolve instead of opening an empty window.
  pet_growup.xml  rows 108300-108359 from the server's PET_EVOLUTION.

Input: server_pet83_chain.json ({"pet": {id: PET row}, "ev": {id: PET_EVOLUTION row}}, dumped from btstore).
Old copies of the stage elements and rows are removed first, so this can be re-run.
Usage: py -3 -I add_server_pets_client.py server_pet83_chain.json <xmls.txt in> <xmls.txt out>
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # py -I leaves the script's folder off sys.path
from add_pet_evolution_client import rewrite_zip  # noqa: E402

BASE = 83


def client_attrs(p):
    """Server PET row -> client pet.xml attributes (inverse of module/pet/scripts/Pet.scirpt.php)."""
    j = lambda a: ','.join(str(x) for x in a)
    return {
        'base_sellValue': p['sell_belly'], 'reset_needID': p['reset_t_id'], 'quality': p['quality'],
        'base_comprehend': p['understand_init'], 'grow_comprehend': p['understand_grow'], 'maxSkillLv': p['limit_lv'],
        'natural_skills': p['innate_skill_id'], 'initSkills': j(p['init_skill_ids']), 'initSkillLv': j(p['init_skill_lvs']),
        'canLearnSkills': j(p['can_acquire_skills']), 'maxSkillSlot': p['skill_limit'], 'initSkillSlot': p['init_skill_num'],
        'petUpID': p['evolution_id'], 'pet_quality_baseValue': p['qualifications_base'],
        'pet_quality_upValue': p['qualifications_up'], 'str_qualityRate': p['pow_attr'], 'agi_qualityRate': p['sen_attr'],
        'int_qualityRate': p['int_attr'], 'body_qualityRate': p['phy_attr'],
        'strenFoods': ','.join('%s|%s' % (v, k) for k, v in p['need_fishes'].items()),
        'att_rate': p['atk'], 'def_rate': p['def'], 'life_rate': p['hp'], 'followMinLen': p['center'],
        'expUpgradeID': p['lv_up_exp_id'],
    }


def set_attrs(el, attrs):
    for k, v in attrs.items():
        el, n = re.subn(r'(\s)%s="[^"]*"' % k, lambda m: '%s%s="%s"' % (m.group(1), k, v), el)
        assert n == 1, (k, n)
    return el


def edit_pet(xml, srv, log):
    ids = sorted(int(i) for i in srv['pet'] if int(i) != BASE)
    last = ids[-1]
    for i in ids:
        xml = re.sub(r'\n[ \t]*<pet id="%d"[^>]*/>' % i, '', xml)
    found = list(re.finditer(r'<pet id="%d"[^>]*/>' % BASE, xml))
    assert len(found) == 1
    m = found[0]
    el = set_attrs(m.group(0), dict(client_attrs(srv['pet'][str(BASE)]), maxId=last))
    indent = xml[xml.rfind('\n', 0, m.start()) + 1:m.start()]
    clones = []
    for i in ids:
        a = client_attrs(srv['pet'][str(i)])
        if str(a['petUpID']) not in srv['ev']:
            a['petUpID'] = 0
        c = el.replace('<pet id="%d"' % BASE, '<pet id="%d"' % i, 1)
        clones.append(indent + set_attrs(c, a))
    xml = xml[:m.start()] + el + '\n' + '\n'.join(clones) + xml[m.end():]
    log.append('pet.xml: %d synced, maxId=%d, +%d stages' % (BASE, last, len(clones)))
    return xml


def edit_growup(xml, srv, log):
    ids = sorted(int(i) for i in srv['ev'])
    for i in ids:
        xml = re.sub(r'\n[ \t]*<pet_growup id="%d"[^>]*/>' % i, '', xml)
    rows = []
    for i in ids:
        e = srv['ev'][str(i)]
        rows.append('  <pet_growup id="%d" upNeedValue="%d" upNeedLv="%d" upedPetID="%s" grow_allExp="%d"/>'
                    % (i, e['grow_up_need_exp'], e['grow_up_need_lv'], e['after_evolution_id'] or '',
                       e['total_evolution_exp']))
    end = xml.rfind('</root>')
    assert end > 0
    nl = '\r\n' if '\r\n' in xml[:2000] else '\n'
    xml = xml[:end].rstrip('\r\n \t') + nl + nl.join(rows) + nl + xml[end:]
    log.append('pet_growup.xml: %d rows' % len(rows))
    return xml


if __name__ == '__main__':
    sys.stdout.reconfigure(encoding='utf-8')
    srv = json.load(open(sys.argv[1], encoding='utf-8'))
    print('\n'.join(rewrite_zip(sys.argv[2], sys.argv[3],
                                {'pet.xml': lambda x, log: edit_pet(x, srv, log),
                                 'pet_growup.xml': lambda x, log: edit_growup(x, srv, log)})))
