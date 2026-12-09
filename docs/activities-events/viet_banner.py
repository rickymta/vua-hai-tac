"""Việt hoá banner Hoạt động ngày lễ (bitmaps/holidayActivity/guoqing.png): xoá dòng chữ
"国庆积分抽大奖" ở góc trên trái (tô lại nền bằng khuếch tán từ điểm ảnh xung quanh) và viết
"Tích điểm lật thẻ" cùng kiểu chữ vàng cam viền nâu.

Usage: python viet_banner.py <in.png> <out.png> [font.ttf]
"""
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

src, dst = sys.argv[1], sys.argv[2]
font_path = sys.argv[3] if len(sys.argv) > 3 else "C:/Windows/Fonts/arialbd.ttf"
im = Image.open(src).convert("RGBA")
a = np.asarray(im).astype(np.float64)
H, W = a.shape[:2]

# vùng chữ cũ: góc trên trái; chữ = điểm ảnh không phải màu trời (xanh) trong khung
x0, y0, x1, y1 = 0, 0, 240, 50
r, g, b = a[..., 0], a[..., 1], a[..., 2]
sky = (b > r + 15) & (b > 90)
mask = np.zeros((H, W), bool)
mask[y0:y1, x0:x1] = ~sky[y0:y1, x0:x1]
m = Image.fromarray((mask * 255).astype(np.uint8)).filter(ImageFilter.MaxFilter(5))
mask = np.asarray(m) > 0
mask[y1:, :] = False
mask[:, x1:] = False

# khuếch tán: lặp lấy trung bình 4 láng giềng đã biết
known = ~mask
img = a.copy()
img[mask] = 0
for _ in range(600):
    acc = np.zeros_like(img)
    cnt = np.zeros((H, W, 1))
    for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        sh = np.roll(np.roll(img, dy, 0), dx, 1)
        k = np.roll(np.roll(known, dy, 0), dx, 1)[..., None]
        acc += sh * k
        cnt += k
    upd = mask & (cnt[..., 0] > 0)
    img[upd] = (acc[upd] / cnt[upd])
    known = known | upd
out = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8), "RGBA")

# chữ mới: gradient vàng -> cam, viền nâu đậm, bóng
text = "Tích điểm lật thẻ"
size = 34
font = ImageFont.truetype(font_path, size)
while font.getbbox(text)[2] > 300 and size > 20:
    size -= 1
    font = ImageFont.truetype(font_path, size)
tx, ty = 8, 4
layer = Image.new("RGBA", out.size, (0, 0, 0, 0))
d = ImageDraw.Draw(layer)
d.text((tx + 2, ty + 3), text, font=font, fill=(40, 15, 0, 200), stroke_width=4, stroke_fill=(40, 15, 0, 200))
d.text((tx, ty), text, font=font, fill=(0, 0, 0, 0), stroke_width=4, stroke_fill=(92, 35, 5, 255))
out = Image.alpha_composite(out, layer)
tmask = Image.new("L", out.size, 0)
ImageDraw.Draw(tmask).text((tx, ty), text, font=font, fill=255)
bb = font.getbbox(text)
grad = Image.new("RGBA", out.size)
gd = ImageDraw.Draw(grad)
top, bot = ty + bb[1], ty + bb[3]
for y in range(H):
    t = min(1, max(0, (y - top) / max(1, bot - top)))
    c = (255, int(244 - 110 * t), int(120 - 100 * t), 255)
    gd.line([(0, y), (W, y)], fill=c)
out.paste(grad, (0, 0), tmask)
out.convert("RGB").quantize(colors=256, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.FLOYDSTEINBERG).save(dst, optimize=True)
print("saved", dst, "font size", size)
