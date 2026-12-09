#!/usr/bin/env python3
"""Vẽ lại các ảnh chữ Trung của Lì xì ngày lễ (và 3 nút hoạt động trong UIAsset.swf) bằng chữ Việt.

Ảnh gốc xuất bằng FFDec ("-export image"), tên dạng <characterId>_<lớp>.png:
    redPaperModule UI : assets/T9NuoYa/assets/moduleUi/swfs/redPaperModule.swf
    nút hoạt động     : assets/T9NuoYa/assets/ui/UIAsset.swf (260 redPaperBtn, 271 RandomBoxTopBtn, 280 pukeModuleBtn)

    python docs/red-paper/redraw_images.py <thư_mục_ảnh_redPaperUI> <thư_mục_ảnh_UIAsset> <thư_mục_ra>

Giữ nguyên kích thước từng ảnh. Ảnh nhãn thuần chữ được vẽ lại từ đầu. Ảnh có hình (nút Phát lì xì,
kẹo Đổi, 3 nút hoạt động) thì xoá chữ cũ (inpaint biharmonic) rồi vẽ chữ mới lên trên.
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont
from scipy import ndimage
from skimage.restoration import inpaint_biharmonic

FONTS = "C:/Windows/Fonts/"
ARIAL_B = FONTS + "arialbd.ttf"
ARIAL_BLK = FONTS + "ariblk.ttf"
ARIAL_NB = FONTS + "ARIALNB.TTF"
TAHOMA_B = FONTS + "tahomabd.ttf"
SS = 4  # siêu lấy mẫu


def lerp(a, b, t):
    return tuple(int(round(a[i] + (b[i] - a[i]) * t)) for i in range(len(a)))


def grad_color(stops, t):
    if t <= 0:
        return stops[0]
    if t >= 1:
        return stops[-1]
    n = len(stops) - 1
    i = min(int(t * n), n - 1)
    return lerp(stops[i], stops[i + 1], t * n - i)


def text_layer(size, lines, font, px, fill, stroke=None, stroke_w=1.0, glow=None, glow_r=0.0,
               glow_a=1.0, sx=1.0, gap=0, dy=0, dx=0, margin=1, min_px=7, shadow=None):
    """Trả về ảnh RGBA (size) chứa chữ đã căn giữa. px là cỡ chữ tối đa; tự giảm để vừa khung.

    fill: danh sách màu chuyển dọc (trên -> dưới) theo từng dòng. sx < 1 ép chữ hẹp lại theo chiều ngang.
    """
    W, H = size
    while True:
        f = ImageFont.truetype(font, int(round(px * SS)))
        sw = int(round(stroke_w * SS)) if stroke else 0
        boxes = [f.getbbox(t, stroke_width=sw) for t in lines]
        lw = [b[2] - b[0] for b in boxes]
        lh = [b[3] - b[1] for b in boxes]
        tot_h = sum(lh) + gap * SS * (len(lines) - 1)
        pad = int(round((glow_r if glow else 0) * SS * 0.5))
        if (max(lw) * sx <= (W - 2 * margin) * SS - pad and tot_h <= (H - 2 * margin) * SS) or px <= min_px:
            break
        px -= 0.5
    cw = int(round(W * SS / sx))
    ch = H * SS
    fill_m = Image.new("L", (cw, ch), 0)
    strk_m = Image.new("L", (cw, ch), 0)
    grad = Image.new("RGB", (cw, ch), fill[0])
    gd = ImageDraw.Draw(grad)
    y = (ch - tot_h) // 2 + int(dy * SS)
    for t, b, w, h in zip(lines, boxes, lw, lh):
        x = (cw - w) // 2 - b[0] + int(dx * SS / sx)
        oy = y - b[1]
        ImageDraw.Draw(fill_m).text((x, oy), t, font=f, fill=255)
        if stroke:
            ImageDraw.Draw(strk_m).text((x, oy), t, font=f, fill=255, stroke_width=sw, stroke_fill=255)
        ink = f.getbbox(t)
        y0, y1 = oy + ink[1], oy + ink[3]
        for yy in range(max(0, y0), min(ch, y1 + 1)):
            gd.line([(0, yy), (cw, yy)], fill=grad_color(fill, (yy - y0) / max(1, y1 - y0)))
        y += h + gap * SS

    def down(im):
        return im.resize((W, H), Image.LANCZOS)

    out = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    base = strk_m if stroke else fill_m
    if shadow:
        col, ox, oy2, a = shadow
        m = down(base).filter(ImageFilter.GaussianBlur(0.6))
        m = ImageChopsOffset(m, ox, oy2)
        out.alpha_composite(solid(size, col, m, a))
    if glow:
        g = base.filter(ImageFilter.MaxFilter(int(glow_r * SS) // 2 * 2 + 1)) if glow_r >= 1 else base
        g = down(g).filter(ImageFilter.GaussianBlur(max(0.5, glow_r * 0.6)))
        out.alpha_composite(solid(size, glow, g, glow_a))
    if stroke:
        out.alpha_composite(solid(size, stroke, down(strk_m), 1.0))
    fm = down(fill_m)
    gi = down(grad.convert("RGBA"))
    gi.putalpha(fm)
    out.alpha_composite(gi)
    return out


def ImageChopsOffset(m, ox, oy):
    o = Image.new("L", m.size, 0)
    o.paste(m, (ox, oy))
    return o


def solid(size, color, mask, a):
    im = Image.new("RGBA", size, tuple(color) + (255,))
    if a != 1.0:
        mask = mask.point(lambda v: int(min(255, v * a)))
    im.putalpha(mask)
    return im


# ---------------------------------------------------------------- nhãn thuần chữ (redPaperModule UI)

# A: tiêu đề vàng ánh kim, viền nâu, quầng cam đỏ
A = dict(fill=[(255, 250, 190), (246, 214, 70), (214, 150, 18), (240, 196, 50)], stroke=(99, 52, 0),
         stroke_w=1.4, glow=(224, 70, 8), glow_r=2.0, glow_a=0.75)
# B: "Lì xì của tôi" vàng kim, viền đen
B = dict(fill=[(250, 242, 190), (242, 190, 32), (248, 232, 130)], stroke=(24, 23, 19), stroke_w=1.3,
         glow=(0, 0, 0), glow_r=2.0, glow_a=0.9)
# C: nhãn ô nhập (Số lì xì / Tổng số / Vàng / Bao): vàng cam, viền đỏ sẫm
C = dict(fill=[(255, 226, 60), (247, 195, 0), (240, 180, 0)], stroke=(110, 8, 0), stroke_w=1.3,
         glow=(60, 2, 2), glow_r=2.0, glow_a=0.9)
# D: May mắn / Thường / huy hiệu: vàng tươi, quầng đỏ
D = dict(fill=[(255, 244, 80), (252, 226, 12), (250, 210, 10)], stroke=(176, 10, 2), stroke_w=1.1,
         glow=(191, 25, 2), glow_r=2.0, glow_a=1.0)
# E: kênh (T.giới / C.hội / Tự chọn): vàng -> cam, viền nâu sẫm
E = dict(fill=[(250, 220, 70), (240, 165, 40), (254, 128, 28)], stroke=(52, 33, 4), stroke_w=1.2,
         glow=(28, 16, 0), glow_r=1.5, glow_a=0.9)

LABELS = {
    # id: (tên, [dòng], font, cỡ tối đa, kiểu, sx)
    12: ("RedPaperTitle", ["Lì Xì Ngày Lễ"], ARIAL_B, 22, A, 0.86),
    14: ("RedPaperMyTitle", ["Lì Xì Của Tôi"], ARIAL_B, 18, B, 0.9),
    25: ("RedNumTxt", ["Số lì xì"], ARIAL_B, 17, C, 0.95),
    4: ("RedTotalTxt", ["Tổng số"], ARIAL_B, 17, C, 0.95),
    8: ("RedSingGold", ["Mỗi bao"], ARIAL_B, 17, C, 0.95),
    29: ("RedGoldTxt", ["Vàng"], ARIAL_B, 17, C, 0.95),
    30: ("RedGeTxt", ["Bao"], ARIAL_B, 15, C, 0.9),
    27: ("RedLuckTxt", ["May mắn"], ARIAL_B, 16, D, 0.95),
    34: ("RedComonTxt", ["Thường"], ARIAL_B, 16, D, 0.95),
    10: ("RedPu", ["Th"], ARIAL_NB, 14, D, 1.0),
    11: ("RedPin", ["MM"], ARIAL_NB, 14, D, 0.85),
    1: ("RedWorldTxt", ["T.giới"], ARIAL_B, 13, E, 0.85),
    3: ("RedUnionTxt", ["C.hội"], ARIAL_B, 13, E, 0.9),
    32: ("RedFriendTxt", ["Tự chọn"], ARIAL_B, 13, E, 0.88),
}


def label(src_dir, cid, name, lines, font, px, style, sx):
    src = Image.open(os.path.join(src_dir, "%d_%s.png" % (cid, name)))
    return text_layer(src.size, lines, font, px, sx=sx, **style)


# ---------------------------------------------------------------- xoá chữ cũ

def inpaint(im, mask):
    """inpaint biharmonic từng kênh RGBA trong vùng mask (bool HxW)."""
    a = np.asarray(im.convert("RGBA")).astype(np.float64) / 255.0
    # nhân trước alpha để mép trong suốt không kéo màu lạ vào
    rgb = a[..., :3] * a[..., 3:4]
    stack = np.concatenate([rgb, a[..., 3:4]], axis=2)
    res = inpaint_biharmonic(stack, mask, channel_axis=-1)
    res = np.clip(res, 0, 1)
    al = res[..., 3:4]
    rgb = np.where(al > 1e-3, res[..., :3] / np.maximum(al, 1e-3), 0)
    out = np.concatenate([np.clip(rgb, 0, 1), al], axis=2)
    return Image.fromarray((out * 255 + 0.5).astype(np.uint8), "RGBA")


def lum(a):
    return a[..., 0] * 0.3 + a[..., 1] * 0.59 + a[..., 2] * 0.11


def text_mask(im, box, is_fill, is_edge, grow=1):
    """Mask chữ cũ trong box: điểm thuộc thân chữ (is_fill) + viền tối sát cạnh thân chữ."""
    a = np.asarray(im.convert("RGBA")).astype(np.int32)
    x0, y0, x1, y1 = box
    m = np.zeros(a.shape[:2], bool)
    sub = a[y0:y1, x0:x1]
    fill = is_fill(sub)
    near = ndimage.binary_dilation(fill, iterations=2)
    edge = is_edge(sub) & near
    mm = fill | edge
    mm = ndimage.binary_closing(mm, iterations=1)
    if grow:
        mm = ndimage.binary_dilation(mm, iterations=grow)
    m[y0:y1, x0:x1] = mm
    return m


def scale_style(style, k):
    s = dict(style)
    s["fill"] = [tuple(max(0, min(255, int(c * k))) for c in col) for col in style["fill"]]
    return s


def find_states(im, ref_box, n=3, step=None, search=14, dxs=range(-2, 3)):
    """Vị trí (dx, dy) của từng trạng thái so với trạng thái 1, dò bằng tương quan độ sáng.

    Các trạng thái trong ảnh nhiều trạng thái không nằm đúng ở bội số chiều cao/3 (trạng thái 3 của
    nút hoạt động lệch 3-5 px, trạng thái 2 của kẹo lệch lên vì có quầng sáng).
    """
    a = np.asarray(im.convert("RGBA")).astype(np.float64)
    L = lum(a) * a[..., 3] / 255.0
    x0, y0, x1, y1 = ref_box
    ref = L[y0:y1, x0:x1]
    ref = ref - ref.mean()
    H = a.shape[0]
    step = step or H // n
    res = [(0, 0)]
    for k in range(1, n):
        best = None
        for dy in range(k * step - search, k * step + search + 1):
            if y0 + dy < 0 or y1 + dy > H:
                continue
            for dx in dxs:
                if x0 + dx < 0 or x1 + dx > a.shape[1]:
                    continue
                p = L[y0 + dy:y1 + dy, x0 + dx:x1 + dx]
                p = p - p.mean()
                c = (ref * p).sum() / (np.sqrt((ref ** 2).sum() * (p ** 2).sum()) + 1e-9)
                if best is None or c > best[0]:
                    best = (c, dx, dy)
        res.append((best[1], best[2]))
    return res


def shift_mask(m, dx, dy):
    out = np.zeros_like(m)
    H, W = m.shape
    ys, xs = np.nonzero(m)
    ys, xs = ys + dy, xs + dx
    ok = (ys >= 0) & (ys < H) & (xs >= 0) & (xs < W)
    out[ys[ok], xs[ok]] = True
    return out


def region_brightness(im, mask_region):
    a = np.asarray(im.convert("RGBA")).astype(np.float64)
    m = mask_region & (a[..., 3] > 200)
    return float(lum(a)[m].mean()) if m.any() else 1.0


def rect_mask(shape, box):
    m = np.zeros(shape, bool)
    x0, y0, x1, y1 = box
    m[max(0, y0):y1, max(0, x0):x1] = True
    return m


def row_fill(im, mask, x0, x1):
    """Lấp vùng mask bằng màu trung vị của các điểm nền cùng dòng (nền nút là dải màu theo chiều dọc)."""
    a = np.asarray(im.convert("RGBA")).copy()
    for y in np.nonzero(mask.any(1))[0]:
        row = a[y, x0:x1]
        bg = ~mask[y, x0:x1] & (row[:, 3] > 200)
        if bg.sum() < 3:
            continue
        med = np.median(row[bg][:, :3].astype(np.float64), axis=0)
        sel = mask[y, x0:x1]
        row[sel, :3] = med.astype(np.uint8)
        row[sel, 3] = 255
        a[y, x0:x1] = row
    out = Image.fromarray(a, "RGBA")
    # làm mịn nhẹ chỗ đã lấp theo chiều ngang
    blur = out.filter(ImageFilter.BoxBlur(2))
    mm = Image.fromarray((ndimage.binary_dilation(mask, iterations=1) * 255).astype(np.uint8), "L")
    out.paste(blur, (0, 0), mm)
    return out


# ---------------------------------------------------------------- nút "Phát Lì Xì" (158x147, 3 trạng thái)

def send_btn(src_dir):
    src = Image.open(os.path.join(src_dir, "13_RedPaperSendBtn.png")).convert("RGBA")
    W, H = src.size
    sh = H // 3

    def is_fill(s):  # chữ vàng
        return (s[..., 1] > 135) & (s[..., 0] > 170) & (s[..., 3] > 0)

    def is_edge(s):  # viền nâu sẫm
        return (s[..., 0] < 150) & (s[..., 3] > 0)

    offs = find_states(src, (0, 0, W, sh), search=4)
    m1 = text_mask(src, (8, 7, 150, sh - 7), is_fill, is_edge, grow=1)
    bg1 = rect_mask(m1.shape, (7, 3, 151, sh - 4)) & ~m1
    ref_b = region_brightness(src, bg1)
    out = src.copy()
    style = dict(fill=[(255, 252, 200), (252, 222, 80), (236, 168, 24)], stroke=(96, 30, 0),
                 stroke_w=1.5, glow=(70, 10, 0), glow_r=2.0, glow_a=0.8)
    for dx, dy in offs:
        m = shift_mask(m1, dx, dy)
        out = row_fill(out, m, 7 + dx, 151 + dx)
        k = region_brightness(src, shift_mask(bg1, dx, dy)) / ref_b
        t = text_layer((W, sh), ["Phát Lì Xì"], ARIAL_B, 21, sx=1.0, margin=7, dy=-0.5,
                       **scale_style(style, k))
        out.alpha_composite(t, (dx, dy))
    return out


# ---------------------------------------------------------------- kẹo "Đổi" (51x195, 3 trạng thái)

def award_btn(src_dir):
    src = Image.open(os.path.join(src_dir, "31_RedGetAwardBtn.png")).convert("RGBA")
    W, H = src.size
    # trạng thái 1 nằm ở dòng 0..53; dò 2 trạng thái còn lại theo phần thân kẹo (dòng 0..37)
    offs = find_states(src, (0, 0, W, 37), step=70, search=14, dxs=range(-3, 4))
    a = np.asarray(src).copy()
    for i, (dx, dy) in enumerate(offs):
        # chữ cũ ở dải y 39..55; đuôi kẹo trái chiếm x<9 ở y<44. Trạng thái 2 có quầng nên xoá rộng hơn.
        extra = 4 if i == 1 else 0
        a[max(0, 44 + dy):min(H, 57 + dy + extra), 0:min(W, 45 + dx + extra)] = 0
        a[39 + dy:44 + dy, 9 + dx:40 + dx] = 0
    out = Image.fromarray(a, "RGBA")
    bg1 = rect_mask(a.shape[:2], (8, 8, 40, 33))
    ref_b = region_brightness(src, bg1)
    for i, (dx, dy) in enumerate(offs):
        k = region_brightness(src, shift_mask(bg1, dx, dy)) / ref_b
        glow = (60, 210, 240) if i == 1 else (40, 14, 0)
        style = dict(fill=[(255, 246, 170), (250, 212, 60), (226, 150, 20)], stroke=(78, 30, 2),
                     stroke_w=1.6, glow=glow, glow_r=2.0 if i == 1 else 1.5, glow_a=0.9 if i == 1 else 0.8)
        t = text_layer((W - 10, 19), ["Đổi"], ARIAL_B, 16, margin=1, **scale_style(style, min(1.1, k)))
        out.alpha_composite(t, (1 + dx, 37 + dy))
    return out


# ---------------------------------------------------------------- 3 nút hoạt động trong UIAsset (66x198)

MAIN_BTNS = {
    260: ("redPaperBtn", ["Lì xì", "ngày lễ"]),
    271: ("RandomBoxTopBtn", ["Năm mới", "đại cát"]),
    280: ("pukeModuleBtn", ["Xì dách"]),
}


def main_btn(src_dir, cid, name, lines):
    src = Image.open(os.path.join(src_dir, "%d_%s.png" % (cid, name))).convert("RGBA")
    W, H = src.size
    sh = H // 3

    def is_fill(s):  # chữ trắng ngà / vàng nhạt
        return (s[..., 0] > 175) & (s[..., 1] > 160) & (s[..., 2] > 60) & (s[..., 3] > 0)

    def is_edge(s):
        return (lum(s) < 95) & (s[..., 3] > 0)

    # khung nút của trạng thái 1: dòng 5..62
    offs = find_states(src, (0, 5, W, 63), step=sh, search=8)
    m1 = text_mask(src, (5, 45, W - 5, 62), is_fill, is_edge, grow=1)
    bg1 = rect_mask(m1.shape, (8, 10, W - 8, 40))
    ref_b = region_brightness(src, bg1)
    out = src.copy()
    style = dict(fill=[(255, 252, 225), (255, 238, 160), (246, 214, 110)], stroke=(36, 18, 4),
                 stroke_w=1.15, glow=(20, 8, 0), glow_r=1.6, glow_a=0.9)
    for dx, dy in offs:
        m = shift_mask(m1, dx, dy)
        # inpaint từng trạng thái riêng để không kéo màu của trạng thái bên cạnh
        y0, y1 = max(0, 5 + dy - 2), min(H, 63 + dy + 2)
        part = out.crop((0, y0, W, y1))
        part = inpaint(part, m[y0:y1])
        out.paste(part, (0, y0))
        k = region_brightness(src, shift_mask(bg1, dx, dy)) / ref_b
        st = scale_style(style, min(1.15, k))
        if len(lines) == 2:
            t = text_layer((W - 8, 26), lines, ARIAL_B, 12, sx=0.92, gap=-1, margin=0, **st)
            out.alpha_composite(t, (4 + dx, 36 + dy))
        else:
            t = text_layer((W - 8, 18), lines, ARIAL_B, 14, sx=0.92, margin=0, **st)
            out.alpha_composite(t, (4 + dx, 44 + dy))
    return out


def main(rp_dir, ui_dir, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    made = []
    for cid, (name, lines, font, px, style, sx) in LABELS.items():
        im = label(rp_dir, cid, name, lines, font, px, style, sx)
        made.append(("rp", cid, name, im))
    made.append(("rp", 13, "RedPaperSendBtn", send_btn(rp_dir)))
    made.append(("rp", 31, "RedGetAwardBtn", award_btn(rp_dir)))
    for cid, (name, lines) in MAIN_BTNS.items():
        made.append(("ui", cid, name, main_btn(ui_dir, cid, name, lines)))
    for kind, cid, name, im in made:
        d = os.path.join(out_dir, kind)
        os.makedirs(d, exist_ok=True)
        im.save(os.path.join(d, "%d_%s.png" % (cid, name)))
    print("wrote %d images" % len(made))


if __name__ == "__main__":
    main(*sys.argv[1:4])
