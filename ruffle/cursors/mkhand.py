"""Draws hand.png, the hand cursor in the style of cur1.png (lightning arrow of the original
site), and hand_big.png, both cursors side by side at 8x for checking. Run from this folder."""
import random
from PIL import Image, ImageFilter, ImageChops
random.seed(7)
HAND = """
.....##...........
....#..#..........
....#..#..........
....#..#..........
....#..#..........
....#..####.......
....#..#..#####...
.##.#..#..#..#.#..
#..##........#..#.
#...#...........#.
.#..............#.
..#.............#.
..#.............#.
...#............#.
...#...........#..
....#..........#..
....#.........#...
.....#........#...
.....##########...
"""
rows=[r for r in HAND.strip("\n").split("\n")]
W=H=32; ox,oy=7,5
outline=Image.new('L',(W,H),0)
for y,r in enumerate(rows):
    for x,ch in enumerate(r):
        if ch=='#': outline.putpixel((ox+x,oy+y),255)
# filled silhouette: flood fill from outside
sil=Image.new('L',(W,H),255)
from collections import deque
q=deque([(0,0)]); seen={(0,0)}
while q:
    x,y=q.popleft(); sil.putpixel((x,y),0)
    for dx,dy in ((1,0),(-1,0),(0,1),(0,-1)):
        n=(x+dx,y+dy)
        if 0<=n[0]<W and 0<=n[1]<H and n not in seen and outline.getpixel(n)==0:
            seen.add(n); q.append(n)
def dil(m,k=3): return m.filter(ImageFilter.MaxFilter(k))
def jag(m,p):
    m=m.copy()
    for y in range(H):
        for x in range(W):
            if m.getpixel((x,y)) and random.random()<p: m.putpixel((x,y),0)
    return m
gray=dil(sil); white=dil(gray); cyan=jag(dil(dil(white)),0.12); blue=jag(dil(cyan),0.25)
img=Image.new('RGBA',(W,H),(0,0,0,0))
def paint(mask,col):
    for y in range(H):
        for x in range(W):
            if mask.getpixel((x,y)): img.putpixel((x,y),col)
paint(blue,(0,0,255,255)); paint(cyan,(0,255,255,255)); paint(white,(255,255,255,255))
paint(gray,(192,192,192,255))
# hand: white fill with black outline reads better than a solid black blob
paint(sil,(255,255,255,255)); paint(outline,(0,0,0,255))
# lightning tendrils from the glow edge
def bolt(x,y,dx,dy,n):
    for i in range(n):
        x+=dx+random.choice((-1,0,0,1)) if dx==0 else dx; y+=dy if dy else random.choice((-1,0,1))
        if 0<=x<W and 0<=y<H and img.getpixel((x,y))[3]==0: img.putpixel((x,y),(0,0,255,255))
bolt(28,10,1,0,3); bolt(26,28,1,1,4); bolt(3,22,-1,0,3); bolt(20,2,0,-1,2)
for (x,y) in ((24,9),(5,14),(25,24),(11,28)):
    if img.getpixel((x,y))[:3]==(0,255,255): img.putpixel((x,y),(255,255,0,255))
img.save('hand.png')
bg=Image.new('RGBA',(W*2+4,H),(60,60,60,255)); bg.alpha_composite(Image.open('cur1.png').convert('RGBA'),(0,0)); bg.alpha_composite(img,(W+4,0))
bg.resize((bg.width*8,bg.height*8),Image.NEAREST).save('hand_big.png')
print('tip', ox+5, oy)
