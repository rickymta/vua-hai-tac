# -*- coding: utf-8 -*-
"""Sinh rpcfw/module/twelvemountain/TwelveMountainConfData.php từ xml client (xmls.txt là file zip).

Dùng: py -3 -I gen_twelvemountain_conf.py <xmls.txt> <ra TwelveMountainConfData.php>

Nguồn: mountain_challenge.xml (thông số chung, thưởng), mountain_team.xml (đội quái + điều kiện thắng mỗi ải),
mountain_battle_condition.xml (điều kiện thắng), mountain_shop.xml (cửa hàng "mountainshop").

normalReword/starRewardId của xml (800010…800061) là bảng rơi chỉ có ở server gốc và đã mất, nên:
- thưởng ải lấy đúng danh sách xem trước rewardReview (client hiện y như vậy);
- thưởng rương sao tự đặt ở STAR_BOX bên dưới (vật phẩm cùng loại với thưởng ải).
"""
import re
import sys
import zipfile

# Rương sao (thứ tự rương 1..4 theo starReward="4|15|30|45"): [(item_template_id, số lượng)]
STAR_BOX = {
    1: [(76104, 4), (120031, 5), (120032, 5), (120033, 5)],
    2: [(76104, 10), (73011, 10), (70804, 5)],
    3: [(76104, 20), (120013, 8), (50040, 2)],
    4: [(76104, 40), (121451, 4), (71017, 5), (71006, 5)],
}


def attrs(tag):
    return dict(re.findall(r'(\w+)="([^"]*)"', tag))


def rows(xml, name):
    return [attrs(m) for m in re.findall(r'<%s\s[^>]*?/?>' % name, xml)]


def pairs(s, conv=float):
    """"1|10,2|20" -> {1: 10.0, 2: 20.0}; bỏ phần tử rỗng."""
    out = {}
    for part in s.split(','):
        p = [x for x in part.split('|') if x != '']
        if len(p) >= 2:
            out[int(p[0])] = conv(p[1])
    return out


def php(v, ind=0):
    pad = '\t' * ind
    if isinstance(v, dict):
        if not v:
            return 'array()'
        items = ['%s\t%s => %s,' % (pad, php(k), php(x, ind + 1)) for k, x in v.items()]
        return 'array(\n' + '\n'.join(items) + '\n' + pad + ')'
    if isinstance(v, (list, tuple)):
        return php({i: x for i, x in enumerate(v)}, ind)
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, int):
        return str(v)
    if isinstance(v, float):
        return repr(v)
    return "'" + str(v).replace('\\', '\\\\').replace("'", "\\'") + "'"


def main(src, dst):
    z = zipfile.ZipFile(src)
    rd = lambda n: z.read(n).decode('utf-8')
    ch = rows(rd('mountain_challenge.xml'), 'mountain_challenge')[0]
    teams = rows(rd('mountain_team.xml'), 'mountain_team')
    conds = {int(c['id']): c for c in rows(rd('mountain_battle_condition.xml'), 'mountain_battle_condition')}
    shop = rows(rd('mountain_shop.xml'), 'mountain_shop')

    total = int(ch['totalNum'])
    review = ch['rewardReview'].replace('&amp;', '&').split(',')
    gold_cost = ch['goldlRewordCost'].split(',')
    assert len(review) == total and len(gold_cost) == total, 'rewardReview/goldlRewordCost != totalNum'

    levels = {}
    for t in teams:
        lv = int(t['id'])
        c = conds[int(t['winType'])]
        end = {}
        if c.get('totalRound'):
            end['attackRound'] = int(c['totalRound'])
        if c.get('holdRound'):
            end['defendRound'] = int(c['holdRound'])
        if c.get('killMonsterId'):
            end['killMonster'] = int(c['killMonsterId'])
        rewards, gold = {}, {}
        for d, grp in enumerate(review[lv - 1].split('|'), 1):
            rewards[d] = [[int(a), int(b)] for a, b in (x.split('#') for x in grp.split('&') if x)]
        for d, g in enumerate(gold_cost[lv - 1].split('|'), 1):
            gold[d] = int(g)
        levels[lv] = {'teamId': int(t['teamId']), 'winType': int(t['winType']), 'end': end,
                      'reward': rewards, 'goldCost': gold}
    assert sorted(levels) == list(range(1, total + 1)), 'mountain_team thiếu ải'

    star_need = [int(x) for x in ch['starReward'].split('|')]
    conf = {
        'levelLimit': int(ch['levelLimit']),
        'totalNum': total,
        'freeChallengeNum': int(ch['freeChallengeNum']),
        'challengeNumCost': [int(v) for k, v in sorted(pairs(ch['ChallengeNumCost'], int).items())],
        'resetNum': int(ch['resetNum']),
        'resetNumMax': int(ch['resetNumMax']),
        'vipSkip': int(ch['vip_num']),
        'eachCopyRate': pairs(ch['eachCopyRate']),
        'starLevelRate': pairs(ch['starLevelRate']),
        'starBox': {i + 1: {'needStar': n, 'reward': [list(x) for x in STAR_BOX[i + 1]]}
                    for i, n in enumerate(star_need)},
        'levels': levels,
        'shop': {int(s['id']): {'itemTempId': int(s['itemTempId']), 'getNum': int(s['getNum']),
                                'consumeScore': int(s['consumeScore']), 'needLevel': int(s['neeLevel']),
                                'limitTime': int(s['limitTime']), 'canBatch': int(s['canBatch'])}
                 for s in shop},
    }
    out = ('<?php\n// Sinh tự động bởi docs/twelve-mountain/gen_twelvemountain_conf.py từ xml client. Đừng sửa tay.\n'
           'return ' + php(conf) + ';\n')
    with open(dst, 'w', encoding='utf-8', newline='\n') as f:
        f.write(out)
    print('levels', len(levels), 'shop', len(shop), '->', dst)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
