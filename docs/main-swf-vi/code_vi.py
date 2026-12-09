# -*- coding: utf-8 -*-
"""Dịch chuỗi tiếng Trung viết thẳng trong mã AS mà người chơi nhìn thấy.

Dùng: py -3 code_vi.py <thư mục scripts gốc> <thư mục ra>
Mỗi lớp được chép sang thư mục ra (giữ đường dẫn gói) với các chuỗi đã thay.
Thoát mã 1 nếu một chuỗi không khớp đúng số lần mong đợi.
"""
import os, sys

# đường dẫn lớp -> [(chuỗi gốc, chuỗi mới, số lần)]
EDITS = {
    'mmo/ui/control/slot/EquipmentSlot.as': [
        ('setToolTip("武器")', 'setToolTip("Vũ khí")', 1),
        ('setToolTip("戒指")', 'setToolTip("Nhẫn")', 1),
        ('setToolTip("魔器")', 'setToolTip("Ma khí")', 1),
        ('setToolTip("衣服")', 'setToolTip("Áo")', 1),
        ('setToolTip("帽子")', 'setToolTip("Mũ")', 1),
        ('setToolTip("披风")', 'setToolTip("Áo choàng")', 1),
        ('setToolTip("项链")', 'setToolTip("Dây chuyền")', 1),
        ('setToolTip("耳环")', 'setToolTip("Bông tai")', 1),
    ],
    'game/modules/bag/proxy/UseItemProxy.as': [
        ('"合成失败！"', '"Hợp thành thất bại!"', 1),
    ],
    'game/modules/composeItem/commands/ItemComposeCommand.as': [
        ('"所需贝里不足"', '"Không đủ Beri"', 1),
        ('"背包已满，不能进行合成"', '"Túi đồ đã đầy, không thể hợp thành"', 1),
        ('"合成失败"', '"Hợp thành thất bại"', 1),
    ],
    'game/modules/dayTask/proxy/DayTaskProxy.as': [
        ('"提交任务失败"', '"Nộp nhiệm vụ thất bại"', 1),
    ],
    'game/modules/user/control/EquipItemCommand.as': [
        ('"主角不能带"', '"Nhân vật chính không thể mang"', 1),
    ],
    'game/modules/user/model/HeroNatureSkillProxy.as': [
        ('"升级成功"', '"Nâng cấp thành công"', 1),
        ('"升级失败"', '"Nâng cấp thất bại"', 1),
    ],
    'game/modules/user/model/SoulTransferProxy.as': [
        ('"魂数量不足"', '"Không đủ Hồn"', 1),
    ],
    'game/modules/user/view/HeroNatureSkillToolTip.as': [
        ('"技能已锁定，重置时不会被清空"', '"Kỹ năng đã khóa, thiết lập lại không bị xóa"', 1),
    ],
    'game/modules/user/view/HeroInfoBoard/heroInfoPanel/learnSkill/LearnAndEquipSkillInnerMediator.as': [
        ('"贝里不足,不能学习该技能"', '"Không đủ Beri, không thể học kỹ năng này"', 1),
    ],
    'game/data/taskactivity/TaskActivityInfo.as': [
        ('"找不到相关配置"', '"Không tìm thấy cấu hình"', 1),
    ],
    'game/modules/user/view/HeroInfoBoard/heroInfoPanel/friut/FriutToolTip.as': [
        ('"全能果实"', '"Trái toàn năng"', 1),
        ('"力量 + 10"', '"Sức mạnh + 10"', 1),
        ('"敏捷 + 10"', '"Nhanh nhẹn + 10"', 1),
        ('"智力 + 10"', '"Trí lực + 10"', 1),
    ],
    'game/modules/guildClub/view/ConfigFeastWindow.as': [
        ('"999级"', '"Lv.999"', 1),
    ],
    'game/modules/user/view/HeroInfoBoard/heroInfoPanel/precious/HeroPreciouseControlUI.as': [
        ('"技能名称3"', '"Tên kỹ năng"', 1),
    ],
    'game/modules/worldboss/view/WorldBossHeadPane.as': [
        ('"boss名称"', '"Tên boss"', 1),
    ],
    'game/modules/worldboss/view/WorldBossRewardPane.as': [
        ("\"世界boss\\'xxxxxxxxxx\\'击退战已结束\"", "\"Trận đẩy lùi boss thế giới đã kết thúc\"", 1),
        ('"击杀奖励击杀奖励击励击杀奖励"', '"Thưởng hạ boss"', 1),
    ],
}

def main(src, dst):
    bad = 0
    for rel, edits in EDITS.items():
        p = os.path.join(src, rel)
        b = open(p, 'rb').read()
        t = b.decode('utf-8')
        for old, new, n in edits:
            c = t.count(old)
            if c != n:
                print('KHONG KHOP %s: %r xuất hiện %d lần' % (rel, old, c))
                bad = 1
                continue
            t = t.replace(old, new)
        o = os.path.join(dst, rel)
        os.makedirs(os.path.dirname(o), exist_ok=True)
        open(o, 'wb').write(t.encode('utf-8'))
    print('classes', len(EDITS))
    return bad

if __name__ == '__main__':
    sys.exit(main(sys.argv[1], sys.argv[2]))
