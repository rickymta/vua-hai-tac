# -*- coding: utf-8 -*-
"""Sinh module/blood/BloodConfData.php từ blood.xml, blood_ponits.xml, blood_properties.xml
trong xmls.txt (zip) của client, để server và client dùng chung một cấu hình.

    py -3 docs/blood-battle/gen_blood_conf.py assets/T9NuoYa/assets/xmls/xmls.txt \
        source/home/pirate/rpcfw/module/blood/BloodConfData.php
"""
import sys
import zipfile
import xml.etree.ElementTree as ET


def ints(s, sep='|'):
    return [int(x) for x in s.split(sep) if x.strip() != '']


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
    blood = ET.fromstring(z.read('blood.xml')).find('blood').attrib
    points = ET.fromstring(z.read('blood_ponits.xml')).findall('blood_ponits')
    props = ET.fromstring(z.read('blood_properties.xml')).findall('blood_properties')

    conf = {
        'teamId': int(blood['teamId']),
        'needLevel': int(blood['needLevel']),
        'failTimes': int(blood['failTimes']),
        'buyFailPrice': ints(blood['buyFailPrice']),
        'receiveTimes': int(blood['receiveTimes']),
        'maxReceive': int(blood['maxReceive']),
        'buyReceiveTimes': int(blood['buyReceiveTimes'] or 0),
        'buyReceivePrices': ints(blood['buyReceivePrices']),
        'teamNum': ints(blood['teamNum']),
        'maxProperties': ints(blood['maxProperties']),
        'levelStars': {int(a): int(b) for a, b in (x.split('|') for x in blood['levelStars'].split(','))},
        'judgeStars': {a.upper(): int(b) for a, b in (x.split('|') for x in blood['judgeStars'].split(','))},
    }

    pts = {}
    for p in points:
        a = p.attrib
        pid = int(a['id'])
        pts[pid] = {
            'army': {1: ints(a['armyId_easy']), 2: ints(a['armyId_normal']), 3: ints(a['armyId_hard'])},
            'properties': [ints(g) for g in a['properties'].split(',')] if a['properties'] else [],
            'addStars': int(a['addStars'] or 0),
            'fastId': int(a['fastId'] or 0),
        }
    conf['points'] = pts
    conf['lastLevel'] = max(pts)

    pr = {}
    for p in props:
        a = p.attrib
        pr[int(a['id'])] = {
            'type': ints(a['type']),
            'num': int(a['num']),
            'needStars': int(a['needStars']),
            'weight': int(a['weight']),
            'viewType': int(a['viewTpye']),
        }
    conf['properties'] = pr

    with open(dst, 'w', encoding='utf-8', newline='\n') as f:
        f.write('<?php\n// Sinh tự động bởi docs/blood-battle/gen_blood_conf.py từ blood*.xml của client. Đừng sửa tay.\n')
        f.write('return ' + php(conf) + ';\n')
    print('levels', len(pts), 'properties', len(pr))


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
