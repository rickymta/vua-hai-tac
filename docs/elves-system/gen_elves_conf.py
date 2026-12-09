# -*- coding: utf-8 -*-
"""Sinh module/elvessystem/ElvesSystemConf.php từ genius*.xml, level_up_exp.xml và vip.xml
trong xmls.txt (zip) của client, để server và client dùng chung một cấu hình Rừng Tinh Linh.

    py -3 -I docs/elves-system/gen_elves_conf.py assets/T9NuoYa/assets/xmls/xmls.txt \
        source/home/pirate/rpcfw/module/elvessystem/ElvesSystemConf.php
"""
import sys
import zipfile
import xml.etree.ElementTree as ET


def ints(s, sep='|'):
    return [int(x) for x in (s or '').split(sep) if x.strip() != '']


def pairs(s):
    """'a|b,c|d' -> {a: b, c: d} (cộng dồn nếu trùng khoá)."""
    out = {}
    for part in (s or '').split(','):
        part = part.strip()
        if not part:
            continue
        k, v = part.split('|')
        out[int(k)] = out.get(int(k), 0) + int(v)
    return out


def php(v, ind=0):
    p = '\t' * ind
    if isinstance(v, dict):
        if not v:
            return 'array()'
        items = []
        for k, x in v.items():
            key = str(k) if isinstance(k, int) else "'" + k + "'"
            items.append(p + '\t' + key + ' => ' + php(x, ind + 1))
        return 'array(\n' + ',\n'.join(items) + '\n' + p + ')'
    if isinstance(v, list):
        return 'array(' + ', '.join(php(x, ind + 1) for x in v) + ')'
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace('\\', '\\\\').replace("'", "\\'") + "'"


def main(src, dst):
    z = zipfile.ZipFile(src)
    root = lambda name: ET.fromstring(z.read(name))

    elves = {}
    for g in root('genius.xml'):
        a = g.attrib
        base = ints(a['base_property'])
        item_grow = [ints(x) for x in a['item_grow'].split(',')]
        item_exp = ints(a['item_grow_exp'], ',')
        elves[int(a['id'])] = {
            'quality': int(a['quality']),
            'base': {base[0]: base[1]},
            'grow': int(a['grow_property']),
            'extraLv': ints(a['extra_pro_need_level']),
            'extraIds': ints(a['extra_property_num']),
            'skill': int(a.get('natural_skills_id') or 0),
            'collect': pairs(a['get_const_property']),
            'expId': int(a['expUpgradeID']),
            'normalCost': int(a['normal_grow']),
            'normalExp': int(a['normal_grow_exp']),
            'goldCost': int(a['gold_grow']),
            'goldExp': int(a['gold_grow_exp']),
            # vật phẩm bồi dưỡng: tid => array(số lượng mỗi lần, exp mỗi lần)
            'itemGrow': {ig[0]: [ig[1], item_exp[i]] for i, ig in enumerate(item_grow)},
            'release': pairs(a['release_Value']),
            'resetTime': int(a['reset_time']),
            'interval': int(a['searching_interval']),
            'rewardIds': ints(a['searching_reward_id'], ','),
            'rewardNum': pairs(a['searching_reward_num']),
        }

    extra = {}
    for e in root('genius_extra_property.xml'):
        extra[int(e.get('id'))] = [int(e.get('affix_id')), int(e.get('affix_num'))]

    skills = {}
    for s in root('genius_skill.xml'):
        skills[int(s.get('id'))] = pairs(s.get('property'))

    st = root('genius_store.xml')[0].attrib
    store = {
        'forestMax': int(st['max_num']),
        'forestGold': ints(st['open_need_gold']),
        'caveGold': ints(st['cave_open_need_gold']),
        'heritageItem': pairs(st['inheritance_need_goods']),
        'heritageGold': int(st['inheritance_need_gold']),
    }

    rewards = {}
    for r in root('genius_searching_reward.xml'):
        rewards[int(r.get('id'))] = {'item': pairs(r.get('reward_item')), 'weight': int(r.get('weight'))}

    exp_ids = sorted({e['expId'] for e in elves.values()})
    exp = {}
    for l in root('level_up_exp.xml'):
        i = int(l.get('id'))
        if i in exp_ids:
            exp[i] = {int(k[3:]): int(v) for k, v in l.attrib.items() if k.startswith('lv_')}

    vip = {}
    for v in root('vip.xml'):
        vip[int(v.get('level'))] = [int(v.get('genius_exp_time') or 0), int(v.get('genius_gold_time') or 0)]

    conf = {'elves': elves, 'extra': extra, 'skills': skills, 'store': store, 'rewards': rewards,
            'exp': exp, 'vip': vip}
    out = ('<?php\n// Sinh tự động bởi docs/elves-system/gen_elves_conf.py từ genius*.xml, level_up_exp.xml, '
           'vip.xml của client.\n// Đừng sửa tay: sửa xml rồi chạy lại script.\nclass ElvesSystemConfData\n{\n'
           '\tpublic static $CONF = ' + php(conf, 1) + ';\n}\n')
    with open(dst, 'w', encoding='utf-8', newline='\n') as f:
        f.write(out)
    print('elves', len(elves), 'skills', len(skills), 'rewards', len(rewards), 'exp', list(exp), 'vip', len(vip))


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
