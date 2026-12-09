"""Translate the Chinese left in the client's devil fruit data (inside assets/T9NuoYa/assets/xmls/xmls.txt).

What it rewrites, and nothing else (every other byte of every zip entry is kept):
  itemconfig.xml        <item itemClass="8"> (devil fruits): any attribute value with Han characters
                        (name, info, info_1..info_10, mist_dem1..5 = awakening lines).
  daimonapple_fuse.xml  recipe names "X·Y配方".
  buffer.xml            battle effect names / descriptions still in Chinese (守护, 沮丧, 剧毒 ... the fruit effects).

Descriptions are translated by clause: each Chinese clause is a regex whose numbers are captured and put back
unchanged into the Vietnamese clause, so the % / turns / levels per fruit level stay exact. The script refuses to
write if any Han character is left in what it is responsible for.

Usage: py -3 translate_fruits.py <xmls.txt in> <xmls.txt out> [--report report.tsv]
Idempotent: run it on the newest xmls.txt (other sessions edit other entries), it only touches its own values.
"""
import re
import struct
import sys
import zipfile
import zlib

HAN = re.compile(r'[㐀-鿿豈-﫿]')
N = r'(\d+(?:\.\d+)?)'

# ---------------------------------------------------------------- names
PART = {  # fruit name parts, as the already translated fruits call them
    '狮鹫': 'Griffin', '雪怪': 'Tuyết Quái', '黑洞': 'Hố Đen', '巨蓝鲛': 'Cá Mập Xanh', '瘟疫': 'Ôn Dịch',
    '火箭': 'Tên Lửa', '凤凰': 'Phượng Hoàng', '盾牌': 'Lá Chắn', '漩涡': 'Lốc Xoáy', '泰坦': 'Titan',
    '三叶虫': 'Bọ Ba Thùy', '花精': 'Hoa Tinh', '模拟': 'Mô Phỏng', '自由': 'Tự Do', '雄鹰': 'Chim Ưng',
    '复仇': 'Phục Thù', '猴猴': 'Khỉ', '知识': 'Tri Thức', '停止': 'Dừng Lại', '猫猫': 'Neko', '彩虹': 'Cầu Vồng',
    '净化': 'Tịnh Hóa', '长刃': 'Lưỡi Dao Dài', '飞马': 'Pegasus', '琥珀': 'Hổ Phách', '昆虫': 'Côn Trùng',
    '獾獾': 'Chồn Chó', '温泉': 'Spa', '真空': 'Chân Không', '蚕茧': 'Nhộng Tằm',
}
NAME = {
    '震震果实': 'Trái Gura Gura', '自由果实': 'Trái Tự Do', '磁铁果实': 'Trái Nam Châm', '迷你果实': 'Trái Mini',
    '乐器果实': 'Trái Nhạc Cụ', '灵灵果实': 'Trái Horo Horo', '金猴果实': 'Trái Khỉ Vàng', '毒毒果实': 'Trái Doku Doku',
    '变装果实': 'Trái Hóa Trang', '甜甜果实': 'Trái Mero Mero', '武器果实': 'Trái Vũ Khí',
    '测试免疫降怒': 'Thử nghiệm miễn giảm nộ', '测试果实(浩然专用）': 'Trái thử nghiệm (nội bộ 1)',
    '司超测试果实专用': 'Trái thử nghiệm (nội bộ 2)',
}
STATE = {'石化': 'hóa đá', '眩晕': 'choáng', '魅惑': 'mê hoặc', '麻痹': 'tê liệt', '冰冻': 'đóng băng',
         '灼烧': 'đốt cháy', '混乱': 'hỗn loạn'}
ST = '(' + '|'.join(STATE) + ')'


def parts(s):
    for cn in sorted(PART, key=len, reverse=True):
        s = s.replace(cn, PART[cn])
    return s


def name(v):
    if v in NAME:
        return NAME[v]
    m = re.fullmatch(r'(\S+?)·(\S+?)果实', v)
    if m:
        return 'Trái %s·%s' % (parts(m.group(1)), parts(m.group(2)))
    m = re.fullmatch(r'测试果实' + N, v)
    if m:
        return 'Trái thử nghiệm ' + m.group(1)
    m = re.fullmatch(r'普攻怒攻增加毒效果果实' + N, v)
    if m:
        return 'Trái thử nghiệm độc ' + m.group(1)
    return None


# ---------------------------------------------------------------- descriptions: (cn regex with # = number, vi)
# vi uses \1..\9 for the numbers in Chinese order; {S1}/{S2} = the status names captured by ST.
R = [
    # fused fruit opening
    (r'\[([^\]]+?)\]借助融合剂融合而成复合果实，继承了融合前效果。',
     lambda m: '[%s] Trái phức hợp từ chất dung hợp, giữ hiệu quả của 2 trái gốc. ' % parts(m.group(1))),
    # single fruit openings / whole texts
    (r'\[震震果实\]能粉碎一切，甚至引发海啸，在为数众多超人系恶魔果实中被誉为是最强。攻击时有概率攻击敌方全体。',
     '[Trái Gura Gura] Có thể nghiền nát mọi thứ, thậm chí gây ra sóng thần, được xem là mạnh nhất trong vô số '
     'trái ác quỷ hệ Paramecia. Khi tấn công có tỉ lệ đánh toàn bộ địch.'),
    (r'\[自由果实\]身体拥有绝对自由控制权，自身控制身体运动，并以不为人知方式回绝他人控制。',
     '[Trái Tự Do] Toàn quyền tự do điều khiển cơ thể, tự chủ mọi cử động và khước từ sự khống chế của người khác '
     'theo cách không ai hay biết. '),
    (r'\[磁铁果实\]能将金属物品磁铁化，并利用磁力吸引到自身周围，作为武器或防具使用，还能把吸引来金属物以磁性斥力弹开。'
     r'每次普通攻击、怒气攻击以及格挡后给自己和己方扣血最多伙伴附加排斥状态，排斥状态下反弹#%受到普通攻击伤害，生效#回合。',
     r'[Trái Nam Châm] Nhiễm từ đồ kim loại, dùng lực từ hút chúng quanh mình làm vũ khí hoặc giáp, còn đẩy bật '
     r'chúng ra bằng lực đẩy từ tính. Sau mỗi lần đánh thường, đánh nộ và đỡ đòn, gắn trạng thái Đẩy lùi cho bản '
     r'thân và đồng đội mất máu nhiều nhất: phản lại \1% s.thương đánh thường phải nhận, kéo dài \2 lượt.'),
    (r'\[迷你果实\]可缩小自身身体大小，拥有能力者原有“大小”“#毫米”以及“#厘米”三种大小。而能力者力量、食量、攻击力皆不会改变。'
     r'回合结束后，魔法攻击提升#%，效果最多可叠加#次。',
     r'[Trái Mini] Thu nhỏ được cơ thể, có 3 cỡ: cỡ gốc, \1 mm và \2 cm; sức mạnh, sức ăn và sức tấn công đều '
     r'không đổi. Cuối mỗi lượt tăng \3% MCông, cộng dồn tối đa \4 lần.'),
    (r'\[乐器果实\]可以将身体任何部位都可以变成乐器，透过不同演奏产生不同音波攻击能对人体造成不同伤害。免疫沉默buff，'
     r'普通攻击有#%概率回复己方其他伙伴#点怒气。?阿普在场时，己方全体伙伴每回合额外回复#点怒气。（阿普不在场或者替补出场时无效果）',
     r'[Trái Nhạc Cụ] Biến mọi bộ phận cơ thể thành nhạc cụ, mỗi kiểu diễn tấu tạo sóng âm gây s.thương khác nhau. '
     r'Miễn dịch câm lặng; đánh thường có \1% tỉ lệ hồi \2 điểm nộ cho các đồng đội khác. Khi Apoo trên sân, toàn '
     r'đội hồi thêm \3 điểm nộ mỗi lượt (vô hiệu nếu Apoo không ra trận hoặc vào sân từ dự bị).'),
    (r'测试免疫降怒#级，永久免疫降怒', r'Thử nghiệm miễn giảm nộ lv\1, vĩnh viễn miễn dịch giảm nộ'),
    (r'可改变目标重力，还可以把重力形成斥力，弹开对手攻击。甚至用斥力让地表一部分浮起，间接性让踩踏在飘浮着地表上自身于空中飞翔。'
     r'攻击时有概率使目标物理攻击降为#，效果持续#回合。',
     r'Thay đổi được trọng lực của mục tiêu, biến trọng lực thành lực đẩy để bật ngược đòn đánh, thậm chí nâng một '
     r'phần mặt đất lên để đứng trên đó bay lượn. Khi tấn công có tỉ lệ khiến VCông mục tiêu giảm còn \1, kéo dài \2 lượt.'),
    (r'\[灵灵果实\]拥有随意产生出灵体能力，如被灵体穿过身体话，能令人内心变得极为消沉；特制幽灵能造成强大冲击波。'
     r'普通攻击有#%概率给目标附加沮丧状态，每回合降低#点怒气，持续#回合。免疫脱力状态\(脱力状态下无法积累怒气\)。',
     r'[Trái Horo Horo] Tùy ý tạo ra hồn ma; ai bị hồn ma xuyên qua người sẽ vô cùng chán nản, hồn ma đặc chế còn '
     r'tạo sóng xung kích mạnh. Đánh thường có \1% tỉ lệ gây Chán nản cho mục tiêu, mỗi lượt giảm \2 điểm nộ, kéo '
     r'dài \3 lượt. Miễn dịch thoát lực (khi thoát lực không thể tích nộ).'),
    (r'\[金猴果实\]\(猴猴形态\)变身成猴子，机智活泼，身手灵活，快速移动和闪避能力非常高。怒气攻击时有#%概率提升自身#%所有伤害，效果持续#回合。',
     r'[Trái Khỉ Vàng] (dạng Khỉ) Biến thành khỉ lanh lợi, thân thủ linh hoạt, di chuyển và né tránh rất nhanh. '
     r'Khi đánh nộ có \1% tỉ lệ tăng \2% mọi s.thương của bản thân, kéo dài \3 lượt.'),
    (r'\[毒毒果实\]超人系恶魔果实。食用果实后成为“毒人”，呼出气体都带有毒性。可以制造毒气毒液，连墙壁都可以被腐蚀。'
     r'毒液会麻痹对手神经，使其承受生不如死痛苦。普通攻击和怒气攻击都有#%概率使目标中毒#回合，毒伤害与魔法攻击有关（#级伤害）。',
     r'[Trái Doku Doku] Trái ác quỷ hệ Paramecia. Người ăn trở thành “người độc”, hơi thở cũng có độc; tạo được '
     r'khí độc, dịch độc ăn mòn cả tường, làm tê liệt thần kinh đối thủ. Đánh thường và đánh nộ đều có \1% tỉ lệ '
     r'khiến mục tiêu trúng độc \2 lượt, s.thương độc liên quan tới MCông (s.thương cấp \3).'),
    (r'\[变装果实\]果实能力者可凭着意念，借助媒介使特定目标人物身上着装发生改变。当使用得当时，堪称天台娇子！',
     '[Trái Hóa Trang] Người có năng lực dùng ý niệm, thông qua vật trung gian để thay đổi trang phục trên người '
     'mục tiêu. Dùng khéo thì đúng là bậc thầy!'),
    (r'\[甜甜果实\]对所有目睹其姿色美貌者均能发动果实效果，有概率夺取对方行动能力。普通攻击有#%概率石化目标#回合，将#%伤害值转化为自身血量。'
     r'怒气攻击附加#次额外攻击，对敌方怒气最高伙伴造成伤害，如果目标怒气值小于等于#，则石化#回合。（免疫魅惑、石化状态）',
     r'[Trái Mero Mero] Phát động lên mọi kẻ nhìn thấy nhan sắc người dùng, có tỉ lệ tước khả năng hành động của '
     r'họ. Đánh thường có \1% tỉ lệ hóa đá mục tiêu \2 lượt, chuyển \3% s.thương thành máu bản thân. Đánh nộ kèm '
     r'\4 đòn đánh thêm vào địch có nộ cao nhất, nếu nộ mục tiêu không quá \5 thì hóa đá \6 lượt. (Miễn dịch mê hoặc, hóa đá)'),
    (r'\[武器果实\]可以将自身一部分变化成武器，武器种类繁多。',
     '[Trái Vũ Khí] Biến được một phần cơ thể thành vũ khí, chủng loại vũ khí rất đa dạng.'),
    (r'\[线线果实\]可以像提线木偶一样操控别人，切割敌人身体，系在云上然后在空中飞翔，或将线变成鞭子或棍子用于战斗。'
     r'普通攻击有概率使目标魅惑#回合。怒气攻击时，每击杀#个敌人，则回复自身#怒气。\(免疫魅惑状态）',
     r'[Trái Ito Ito] Điều khiển người khác như con rối, cắt xẻ cơ thể địch, móc chỉ lên mây để bay, hoặc biến '
     r'chỉ thành roi, gậy để chiến đấu. Đánh thường có tỉ lệ mê hoặc mục tiêu \1 lượt. Khi đánh nộ, mỗi khi hạ \2 '
     r'địch hồi \3 nộ cho bản thân. (Miễn dịch mê hoặc)'),
    (r'(\[Trái băng chướng\])身体可以抵挡绝大多数物理攻击，不怕子弹，对雷电攻击具绝缘性，普通攻击有#%概率回复怒气#点，'
     r'每次攻击后，怒气伤害提升#%，该效果最多叠加#次。有概率冰冻目标',
     r'\1 Cơ thể có thể chống lại hầu hết các đòn tấn công vật lý, không sợ đạn và được cách ly khỏi các đòn tấn '
     r'công chớp nhoáng. Các đòn tấn công thông thường có \2% cơ hội khôi phục \3 điểm thịnh nộ. Sau mỗi lần tấn '
     r'công, sát thương thịnh nộ tăng thêm \4 %. Hiệu ứng này có số lần Stack nhiều nhất là \5 lần. Có cơ hội đóng băng mục tiêu'),
    (r'S\.thương lần 上#', r'S.thương lần \1'),  # Trái Kim cương, stray character
    # test fruits (never sold, translated so nothing Chinese is left)
    (r'\[测试果实#\]我是测试果实#', r'[Trái thử nghiệm \1] Đây là trái thử nghiệm \2'),
    (r'猫猫测试果实#\]我是测试果实#', r'[Trái thử nghiệm Neko \1] Đây là trái thử nghiệm \2'),
    (r'，#级上限。', r', cấp tối đa \1. '),
    (r'#级上限。', r' Cấp tối đa \1. '),
    (r'【#级】', r' [Lv\1] '),
    (r'初始怒气\+#', r'Nộ khí ban đầu +\1'),
    (r'所有攻击#%' + ST + r'目标#回合', lambda m: 'mọi đòn đánh có %s%% gây %s cho mục tiêu %s lượt' % (m.group(1), STATE[m.group(2)], m.group(3))),
    (r'所有攻击#%降低目标#怒气', r'mọi đòn đánh có \1% giảm \2 nộ của mục tiêu'),
    (r'普通和怒气攻击时，', 'Khi đánh thường và đánh nộ, '),
    (r'免疫所有负面状态', 'Miễn dịch mọi trạng thái bất lợi'),
    (r'普通攻击后清楚目标身上石化效果', 'Sau đánh thường xóa hiệu quả hóa đá trên mục tiêu'),
    (r'无效果', 'Không có hiệu quả'),
    (r'普通攻击后使攻击者永久放逐。放逐：暂时离场，无法攻击也无法被攻击到',
     'Sau đánh thường, người tấn công bị trục xuất vĩnh viễn. Trục xuất: tạm rời sân, không đánh được và không bị đánh'),
    (r'普通攻击后使被攻击者永久放逐。放逐：暂时离场，无法攻击也无法被攻击到',
     'Sau đánh thường, người bị đánh bị trục xuất vĩnh viễn. Trục xuất: tạm rời sân, không đánh được và không bị đánh'),
    (r'普通攻击使目标永久石化', 'Đánh thường khiến mục tiêu hóa đá vĩnh viễn'),
    (r'普通攻击后使目标永久冰冻', 'Sau đánh thường khiến mục tiêu đóng băng vĩnh viễn'),
    (r'我是等级#描述', r'Mô tả cấp \1'),
    (r'普攻技能伤害加深', 'Tăng s.thương kỹ năng đánh thường'),
    (r'提升生命上限', 'Tăng máu tối đa'),
    (r'使目标沉默一回合', 'Khiến mục tiêu câm lặng 1 lượt'),
    (r'使目标灼烧#回合', r'Khiến mục tiêu bị đốt cháy \1 lượt'),
    (r'使目标封印治疗#回合', r'Khiến mục tiêu bị phong ấn trị liệu \1 lượt'),
    (r'使目标中毒#回合', r'Khiến mục tiêu trúng độc \1 lượt'),
    (r'使目标混乱#回合', r'Khiến mục tiêu hỗn loạn \1 lượt'),
    (r'使目标脱力#回合', r'Khiến mục tiêu thoát lực \1 lượt'),
    (r'\(以上所有效果对普攻和怒攻都适用）', ' (mọi hiệu quả trên áp dụng cho cả đánh thường và đánh nộ)'),
    (r'如果上场时己方有雷利在场，则石化自己#回合', r'Nếu khi ra trận phe ta có Rayleigh trên sân thì tự hóa đá \1 lượt'),
    (r'测试毒', 'Thử độc'),
    # effect clauses (fused fruits and Trái Tự Do)
    (r'上场第#回合#%概率免疫' + ST + '状态', lambda m: 'Lượt %s có %s%% tỉ lệ miễn dịch %s' % (m.group(1), m.group(2), STATE[m.group(3)])),
    (r'上场第#回合#%免疫' + ST + '状态', lambda m: 'Lượt %s miễn dịch %s%% %s' % (m.group(1), m.group(2), STATE[m.group(3)])),
    (r'果实升级到#级后第#回合有概率免疫' + ST + '状态', lambda m: 'trái lv%s thì lượt %s có tỉ lệ miễn %s' % (m.group(1), m.group(2), STATE[m.group(3)])),
    (r'第#回合有#%概率免疫' + ST + '状态', lambda m: 'lượt %s có %s%% tỉ lệ miễn %s' % (m.group(1), m.group(2), STATE[m.group(3)])),
    (r'第#回合#%免疫' + ST + '状态', lambda m: 'lượt %s miễn %s%% %s' % (m.group(1), m.group(2), STATE[m.group(3)])),
    (r'上场第#、#次受到普通攻击伤害和第#、#次受到怒气攻击伤害分别减少#%',
     r'S.thương đánh thường lần \1, \2 và đánh nộ lần \3, \4 phải nhận giảm \5%'),
    (r'\(效果可以和雪怪、停止等减伤效果叠加）', ' (cộng dồn với Tuyết Quái, Dừng Lại)'),
    (r'当目标血量小于总血量#%时，对目标造成当前总血量伤害',
     r'Mục tiêu còn dưới \1% máu thì gây s.thương bằng lượng máu hiện tại của nó'),
    (r'（果实每升一级提高#%血量判断上限）', r' (mỗi cấp trái tăng \1% ngưỡng máu)'),
    (r'杀死目标后回复#%自身最大血量生命值', r'Hạ mục tiêu hồi \1% máu tối đa của bản thân'),
    (r'普通攻击和怒气攻击时，有#%概率给己方全体施加守护效果,降低受到所有伤害，持续#回合',
     r'Đánh thường và đánh nộ có \1% tỉ lệ cho toàn đội hiệu quả Bảo vệ (giảm mọi s.thương phải nhận) \2 lượt'),
    (r'攻击时选择敌方随机二人，每人有#%概率附加混乱状态，持续#回合（混乱状态下目标随机攻击一个目标）',
     r'Khi tấn công chọn ngẫu nhiên 2 địch, mỗi người có \1% tỉ lệ bị hỗn loạn, kéo dài \2 lượt (mục tiêu hỗn loạn đánh ngẫu nhiên 1 mục tiêu)'),
    (r'普通攻击和怒气攻击时，对怒气小于等于#目标伤害增加#%',
     r'Khi đánh thường và đánh nộ, tăng \2% s.thương lên mục tiêu có nộ khí không quá \1'),
    (r'上场时就拥有怒气#点怒气', r'Khi ra trận có sẵn \1 điểm nộ khí'),
    (r'上场第#次攻击造成伤害增加#%', r'Lần tấn công thứ \1 khi ra trận tăng \2% s.thương'),
    (r'上场前#回合免疫必杀伤害', r'\1 lượt đầu khi ra trận miễn s.thương TC'),
    (r'自身每减少#%生命，受到所有伤害减少#%', r'Bản thân mỗi lần mất \1% máu, mọi s.thương phải nhận giảm \2%'),
    (r'每次被攻击且伤害大于#时，提升自身#%伤害减免效果（可叠加#次），同时给攻击者附加一个复仇标记，果实拥有者对其造成伤害提升#%，伤害提升效果不可叠加',
     r'Mỗi lần bị đánh với s.thương lớn hơn \1, tăng \2% hiệu quả giảm s.thương của bản thân (cộng dồn tối đa \3 lần), '
     r'đồng thời gắn dấu Phục thù lên kẻ tấn công; người giữ trái gây thêm \4% s.thương lên kẻ đó, không cộng dồn'),
    (r'普通攻击#%概率为自己回复血量\(治疗率与必攻相关）', r'Đánh thường có \1% tỉ lệ hồi máu bản thân (tỉ lệ trị liệu theo TC)'),
    (r'普通攻击#%概率为自己回复血量\(治疗率与魔攻相关）', r'Đánh thường có \1% tỉ lệ hồi máu bản thân (tỉ lệ trị liệu theo MCông)'),
    (r'增加初始怒气（初始怒气为伙伴上场时就有怒气）', 'Tăng nộ khí ban đầu (nộ khí có sẵn khi đồng đội ra trận)'),
    (r'怒气攻击时如果目标处于灼烧状态时,附加#%必杀攻击伤害，无视必杀防御',
     r'Khi đánh nộ, nếu mục tiêu đang bị đốt cháy thì gây thêm \1% s.thương TC, bỏ qua TC phòng'),
    (r'怒气攻击时如果当目标处于毒状态时,附加#%魔法攻击伤害，无视魔法防御',
     r'Khi đánh nộ, nếu mục tiêu đang trúng độc thì gây thêm \1% s.thương MCông, bỏ qua MPhòng'),
    (r'怒气攻击时如果目标怒气大于等于#时，对其造成#%伤害可以回复自身生命',
     r'Khi đánh nộ, nếu nộ khí mục tiêu từ \1 trở lên thì \2% s.thương gây ra hồi máu cho bản thân'),
    # awakening lines (mist_dem1..5)
    (r'被治疗率 ?\+ ?#%', r'Được trị liệu +\1%'),
    (r'普通攻击免伤 ?\+ ?#%', r'Miễn thương đánh thường +\1%'),
    (r'怒气攻击免伤 ?\+ ?#%', r'Miễn thương đánh nộ +\1%'),
    (r'怒气攻击免伤', 'Miễn thương đánh nộ'),
    (r'物理攻击 ?\+ ?#%', r'VCông +\1%'),
    (r'必杀攻击 ?\+ ?#%', r'TC +\1%'),
    (r'魔法攻击 ?\+ ?#%', r'MCông +\1%'),
    (r'最终伤害 ?\+ ?#%', r'S.thương cuối +\1%'),
]
R = [(re.compile(p.replace('#', N)), v) for p, v in R]
PUNCT = [('。。', '. '), ('。', '. '), ('，', ', '), ('、', ', '), ('；', '; '), ('：', ': '),
         ('（', ' ('), ('）', ')')]


def text(v):
    out = v
    for rx, rep in R:
        out = rx.sub(rep, out)
    out = parts(out)  # a leftover bracketed fruit name such as [Khỉ·Tri Thức]
    for a, b in PUNCT:
        out = out.replace(a, b)
    out = re.sub(r',(?=[^\s\d])', ', ', out)
    out = out.replace('đánh nộ, Mục tiêu còn', 'đánh nộ, nếu mục tiêu còn')
    out = re.sub(r' {2,}', ' ', out)
    out = re.sub(r' ([.,)])', r'\1', out)
    out = re.sub(r'\. \.', '.', out)
    out = re.sub(r'\.(?=[A-ZĐÁÀẢÃẠÂĂÉÈÊÍÓÒÔƠÚƯÝ\[])', '. ', out)
    return out.strip()


def nums(s):
    return sorted(re.findall(r'\d+(?:\.\d+)?', s.replace('&#xA;', '')))


def tr_value(key, v, report, where):
    if not HAN.search(v):
        return v
    out = None
    if key == 'name':
        out = name(v)
    if out is None:
        out = text(v)
    if HAN.search(out):
        raise SystemExit('untranslated in %s %s: %r -> %r' % (where, key, v, out))
    # every number of the Chinese text must still be there (test-fruit filler may repeat numbers)
    if key != 'name' and not set(nums(v)) <= set(nums(out)):
        raise SystemExit('numbers lost in %s %s: %r -> %r' % (where, key, v, out))
    for bad in '<&"':
        if bad in out.replace('&#xA;', ''):
            raise SystemExit('xml char in %s: %r' % (where, out))
    report.append((where, key, v, out))
    return out


ATTR = re.compile(r'(\w+)(\s*=\s*")([^"]*)(")')
ITEM = re.compile(r'<item\b(?:[^>"]|"[^"]*")*>')


def edit_itemconfig(xml, report):
    def one(m):
        tag = m.group(0)
        if not re.search(r'\bitemClass="8"', tag) or not HAN.search(tag):
            return tag
        iid = re.search(r'\bid="(\d+)"', tag).group(1)
        return ATTR.sub(lambda a: a.group(1) + a.group(2) + tr_value(a.group(1), a.group(3), report, 'item ' + iid) + a.group(4), tag)
    return ITEM.sub(one, xml)


def edit_fuse(xml, report):
    def one(m):
        a, b = m.group(1), m.group(2)
        out = '%s•%s' % (parts(a), parts(b))
        assert not HAN.search(out), out
        report.append(('fuse', 'name', m.group(0), out))
        return 'name="%s"' % out
    return re.sub(r'name="([^"·]+)·([^"·]+)配方"', one, xml)


BUFF_NAME = {
    '剧毒': 'Kịch độc', '守护': 'Bảo vệ', '冰冻': 'Đóng băng', '破甲': 'Phá giáp', '免疫': 'Miễn dịch',
    '物理腐蚀': 'Ăn mòn VCông', '物理腐蝕': 'Ăn mòn VCông', '必杀腐蚀': 'Ăn mòn TC', '必殺腐蝕': 'Ăn mòn TC',
    '魔法腐蚀': 'Ăn mòn MCông', '魔法腐蝕': 'Ăn mòn MCông', '治疗': 'Trị liệu', '治療': 'Trị liệu',
    '爱心护盾': 'Khiên tình yêu', '伤害加深': 'S.thương tăng', '狂暴': 'Cuồng bạo', '撕裂': 'Xé rách',
    '鼓舞': 'Cổ vũ', '封印治疗': 'Phong ấn trị liệu', '眩晕': 'Choáng', '沮丧': 'Chán nản', '沮喪': 'Chán nản',
    '锈刃': 'Lưỡi gỉ', '石化': 'Hóa đá', '铁壁': 'Tường sắt', '坚韧': 'Kiên cường', '魔免': 'Miễn phép',
    '灼燒': 'Thiêu đốt', '灼烧': 'Thiêu đốt', '狙擊': 'Bắn tỉa', '海洋之盾': 'Khiên đại dương', '麻痺': 'Tê liệt',
    '反扑': 'Phản công', '混乱': 'Hỗn loạn', '恐惧': 'Sợ hãi', '出血': 'Chảy máu', '魅惑': 'Mê hoặc',
    '控制': 'Khống chế', '吓破胆': 'Khiếp vía',
}
BUFF_DES = {
    '伤害加深': 'S.thương tăng: tăng s.thương phải nhận',
    '封印治疗': 'Phong ấn trị liệu: không thể hồi máu',
    '加20點怒氣': 'Thêm 20 điểm nộ',
}


def edit_buffer(xml, report):
    def one(m):
        tag = m.group(0)
        if not HAN.search(re.sub(r'modelName="[^"]*"', '', tag)):
            return tag
        bid = re.search(r'\bid="(\d+)"', tag).group(1)

        def a(x):
            k, v = x.group(1), x.group(3)
            if k in ('name', 'des') and HAN.search(v):
                out = (BUFF_NAME if k == 'name' else BUFF_DES).get(v)
                if out is None:
                    raise SystemExit('buffer %s %s untranslated: %r' % (bid, k, v))
                report.append(('buffer ' + bid, k, v, out))
                v = out
            return x.group(1) + x.group(2) + v + x.group(4)
        return ATTR.sub(a, tag)
    return re.sub(r'<buffer\b(?:[^>"]|"[^"]*")*>', one, xml)


EDITS = {'itemconfig.xml': edit_itemconfig, 'daimonapple_fuse.xml': edit_fuse, 'buffer.xml': edit_buffer}


def main():
    src, dst = sys.argv[1], sys.argv[2]
    rep_path = sys.argv[sys.argv.index('--report') + 1] if '--report' in sys.argv else None
    raw = open(src, 'rb').read()
    zf = zipfile.ZipFile(src)
    infos = zf.infolist()
    assert all(not (i.flag_bits & 8) for i in infos), 'data descriptor present'
    assert raw.count(b'PK\x05\x06') == 1
    report = []
    cd = b''
    out = bytearray()
    changed = []
    for i in infos:
        h = raw[i.header_offset:i.header_offset + 30]
        sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, el = struct.unpack('<IHHHHHIIIHH', h)
        assert sig == 0x04034b50
        nm = raw[i.header_offset + 30:i.header_offset + 30 + nl_]
        extra = raw[i.header_offset + 30 + nl_:i.header_offset + 30 + nl_ + el]
        data = raw[i.header_offset + 30 + nl_ + el:i.header_offset + 30 + nl_ + el + csz]
        if i.filename in EDITS:
            assert meth == 8
            before = zf.read(i)
            xml = EDITS[i.filename](before.decode('utf-8'), report).encode('utf-8')
            if xml != before:
                c = zlib.compressobj(9, zlib.DEFLATED, -15)
                data = c.compress(xml) + c.flush()
                crc = zlib.crc32(xml) & 0xffffffff
                csz, usz = len(data), len(xml)
                changed.append(i.filename)
        newoff = len(out)
        out += struct.pack('<IHHHHHIIIHH', sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, len(extra)) + nm + extra + data
        cd += struct.pack('<IHHHHHHIIIHHHHHII', 0x02014b50, i.create_version | (i.create_system << 8), ver, flag, meth, mt, md,
                          crc, csz, usz, nl_, len(i.extra), len(i.comment), 0, i.internal_attr, i.external_attr,
                          newoff) + nm + i.extra + i.comment
    cdoff = len(out)
    out += cd
    out += struct.pack('<IHHHHIIH', 0x06054b50, 0, 0, len(infos), len(infos), len(cd), cdoff, len(zf.comment)) + zf.comment
    open(dst, 'wb').write(out)
    print('changed entries:', changed or 'none', '| values translated:', len(report))
    if rep_path:
        with open(rep_path, 'w', encoding='utf-8') as f:
            for r in report:
                f.write('\t'.join(r) + '\n')


if __name__ == '__main__':
    main()
