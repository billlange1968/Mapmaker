"""Generate original diagnostic test assets in APX Mapmaker formats."""
from pathlib import Path
import random

out=Path(__file__).resolve().parent
out.mkdir(exist_ok=True)
# 128 glyphs: banks share glyphs for easy bank testing, with swapped shapes.
patterns = [
    [0,0,0,0,0,0,0,0],               # 0 blank
    [255]*8,                         # 1 border
    [0,16,56,124,254,56,56,0],        # 2 tree
    [0,16,56,108,198,131,255,0],      # 3 mountain
    [0,0,102,153,0,0,102,153],        # 4 ripples
    [0,126,66,90,90,66,126,0],        # 5 structure
    [24,24,24,24,24,24,24,24],        # 6 vertical path
    [0,0,0,255,255,0,0,0],            # 7 horizontal path
    [24,24,24,255,255,24,24,24],      # 8 crossroads
]
bank=bytearray(512)
for i,p in enumerate(patterns): bank[8*i:8*i+8]=bytes(p)
bank2=bank[:]
bank2[16:24],bank2[24:32]=bank[24:32],bank[16:24]
(out/'TEST.SET').write_bytes(bank+bank2)
w=h=48
rng=random.Random(1983)
tiles=[]
for y in range(h):
    for x in range(w):
        if x in (0,w-1) or y in (0,h-1): t=0xc1
        elif x==24 and y==24: t=0x88
        elif x==24: t=0x86
        elif y==24: t=0x87
        elif 4<=x<=9 and 8<=y<=38: t=0x84
        elif x>32 and y<17: t=0xc3 if rng.randrange(3) else 0
        elif x in (18,30) and y in (18,30): t=0xc5
        else: t=0x42 if rng.randrange(4)==0 else 0
        tiles.append(t)
(out/'TEST.MAP').write_bytes(bytes([w,h,0x0e,0xc6,0x86,0x28,0x22])+bytes(tiles))
print('Created TEST.MAP and TEST.SET')
