# -*- coding: utf-8 -*-
"""Sinh module/boatbattle/BoatBattleConfData.php từ boatBattle.xml, boatBattle_customs.xml,
boatBattle_army.xml, boatBattle_recruit.xml, boatBattle_heroesId.xml trong xmls.txt (zip) của client, để server và
client dùng chung một cấu hình.

    py -3 -I docs/boat-battle/gen_boat_conf.py assets/T9NuoYa/assets/xmls/xmls.txt \
        source/home/pirate/rpcfw/module/boatbattle/BoatBattleConfData.php
"""
import sys
import zipfile
import xml.etree.ElementTree as ET


def ints(s, sep='|'):
    return [int(x) for x in (s or '').split(sep) if x.strip() != '']


def num(s, default=0):
    s = (s or '').strip()
    if s == '':
        return default
    f = float(s)
    return int(f) if f == int(f) else f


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
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, (int, float)):
        return repr(v)
    return "'" + str(v).replace('\\', '\\\\').replace("'", "\\'") + "'"


def main(src, dst):
    z = zipfile.ZipFile(src)
    b = ET.fromstring(z.read('boatBattle.xml')).find('boatBattle').attrib
    customs = ET.fromstring(z.read('boatBattle_customs.xml')).findall('boatBattle_customs')
    armies = ET.fromstring(z.read('boatBattle_army.xml')).findall('boatBattle_army')
    recruits = ET.fromstring(z.read('boatBattle_recruit.xml')).findall('boatBattle_recruit')
    heroes = ET.fromstring(z.read('boatBattle_heroesId.xml')).findall('boatBattle_heroesId')

    conf = {
        'teamId': int(b['teamId']),
        'teamNum': ints(b['teamNum']),
        'unitNumber': int(b['unitNumber']),            # số tiểu đội khi đánh một mình
        'teamUnitNumber': int(b['zuduiunitNumber']),   # số tiểu đội mỗi người khi đi đội
        'group': int(b['Group']),                      # 2 = chỉ người cùng phe
        'readyTime': int(b['readyTime']),
        'blood': int(b['blood']),                      # máu căn cứ người chơi
        'cutblood': int(b['cutblood']),
        'integral': int(b['integral']),                # điểm khi tàu mình chạm bờ
        'unitSpeed': int(b['unitSpeed']),
        'distance': int(b['distance']),
        'crashDistance': int(b['crashDistance']),
        'interval': int(b['interval']),
        'cdTime': int(b['CDTime']),
        'participateTimes': int(b['participateTimes']),
        'receiveTimes': int(b['receiveTimes']),        # số lượt mỗi tuần
        'maxReceive': int(b['maxReceive']),
        'buyReceiveTimes': int(b['buyReceiveTimes'] or 0),
        'buyReceivePrices': ints(b['buyReceivePrices']),
        'buyFailPrice': num(b['buyFailPrice']),
        'formationCd': int(b['formationCd']),
        'endcount': int(b['endcount']),
        'entranceMax': int(b['entranceMax']),
    }

    st = {}
    for c in customs:
        a = c.attrib
        sid = int(a['id'])
        st[sid] = {
            'next': int(a['next'] or 0),
            'passTime': int(a['passTime'] or 0),
            'finalTime': int(a['finalTime'] or 0),
            'min': int(a['min']),
            'max': int(a['max']),
            'army': ints(a['monstersquadID']),
            'weight': ints(a['monster']),
            'eliteTime': int(a['eliteTime'] or 0),
            'eliteNum': int(a['eliteUmber'] or 0),
            'lineNumber': int(a['lineNumber']),
            'battleBG': int(a['battleBG'] or 0),
            'extraIntegral': int(a['extraintegral'] or 0),
            'phyAtt': int(a['phyAtt']), 'phyDef': int(a['phyDef']),
            'kilAtt': int(a['kilAtt']), 'kilDef': int(a['kiDef']),
            'migAtt': int(a['migAtt']), 'migDef': int(a['migDef']),
            'life': int(a['life']),
        }
    conf['stages'] = st
    conf['firstStage'] = min(st)
    conf['lastStage'] = max(st)

    ar = {}
    for x in armies:
        a = x.attrib
        ar[int(a['id'])] = {
            'teamId': int(a['monstersquadID']),
            'speed': int(a['Speed']),
            'killIntegral': int(a['killIntegral'] or 0),
            'cutblood': int(a['cutblood'] or 0),
            'level': int(a['level'] or 0),
            'name': a['name'],
        }
    conf['army'] = ar

    conf['recruit'] = {int(x.attrib['htid']): int(x.attrib['needScore']) for x in recruits}
    # tướng được xếp vào Biên đội (client: AttackTeamFormationWindow.canHeroFormat lọc theo id1)
    conf['heroes'] = sorted({int(x.attrib['id1']) for x in heroes})

    with open(dst, 'w', encoding='utf-8', newline='\n') as f:
        f.write('<?php\n// Sinh tự động bởi docs/boat-battle/gen_boat_conf.py từ boatBattle*.xml của client. Đừng sửa tay.\n')
        f.write('return ' + php(conf) + ';\n')
    print('stages', len(st), 'army', len(ar), 'recruit', len(conf['recruit']), 'heroes', len(conf['heroes']))


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
