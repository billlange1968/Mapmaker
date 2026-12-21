#!/usr/bin/env python3
"""Read original APX Mapmaker maps; Python 3.10+, pygame optional."""
from __future__ import annotations
import argparse
import colorsys
from dataclasses import dataclass
from pathlib import Path

TILE = 16
VIEW = (20 * TILE, 12 * TILE)

@dataclass(frozen=True)
class MapData:
    width: int
    height: int
    colors: tuple[int, ...]
    tiles: bytes

    @classmethod
    def parse(cls, raw: bytes) -> MapData:
        if len(raw) < 7:
            raise ValueError("Incomplete seven-byte MAP header")
        w, h, *colors = raw[:7]
        size = w * h
        if not (22 <= w <= 128 and w % 2 == 0 and 13 <= h <= 255 and size <= 8192):
            raise ValueError(f"Invalid APX Mapmaker dimensions: {w} x {h}")
        if len(raw) != 7 + size:
            raise ValueError(f"Expected {7 + size} bytes; found {len(raw)}")
        return cls(w, h, tuple(colors), raw[7:])

    @classmethod
    def read(cls, path: Path) -> MapData:
        return cls.parse(path.read_bytes())

    def character(self, x: int, y: int) -> tuple[int, int]:
        if not 0 <= x < self.width or not 0 <= y < self.height:
            raise IndexError((x, y))
        code = self.tiles[y * self.width + x]
        return code & 63, code >> 6

def read_font(path: Path) -> bytes:
    raw = path.read_bytes()
    if len(raw) != 1024:
        raise ValueError(f"SET must be exactly 1024 bytes; found {len(raw)}")
    return raw

def approximate_palette() -> bytes:
    """Illustrative NTSC-like palette, not a calibrated Atari palette."""
    result = bytearray()
    # GTIA low bit is unused; 16 hues x 8 luminance values.
    for c in range(256):
        hue, lum = c >> 4, (c & 14) / 14
        rgb = colorsys.hsv_to_rgb(((hue-1)/15 + .09) % 1,
                                 0 if hue == 0 else .65, .10+.90*lum)
        result.extend(round(v * 255) for v in rgb)
    return bytes(result)

def palette_color(palette: bytes, color: int) -> bytes:
    i = (color & 254)*3
    return palette[i:i+3]

def tile_rows(font: bytes, code: int, bank: int, colors: tuple[int, ...],
              palette: bytes) -> tuple[bytes,...]:
    """16x16 RGB pixels: eight glyph bits, each doubled along both axes."""
    index = (bank * 64 + (code & 63)) * 8
    fg = palette_color(palette, colors[code >> 6])
    bg = palette_color(palette, colors[4])
    rows = []
    for line in font[index:index+8]:
        row = b''.join((fg if line & (128 >> b) else bg)*2 for b in range(8))
        rows.extend((row,row))
    return tuple(rows)

def render_rgb(data: MapData, font: bytes, bank: int = 0,
               palette: bytes | None = None) -> tuple[int,int,bytes]:
    """Render entire map exactly in tile geometry (not video signal artifacts)."""
    if len(font) != 1024:
        raise ValueError("Font length must be 1024 bytes")
    if bank not in (0,1):
        raise ValueError("Bank must be 0 or 1")
    if palette is None:
        palette = approximate_palette()
    if len(palette) != 768:
        raise ValueError("RGB palette must be 768 bytes (256 x RGB)")
    cache = {code: tile_rows(font, code, bank, data.colors, palette)
             for code in set(data.tiles)}
    result = bytearray()
    for y in range(data.height):
        row_tiles = data.tiles[y*data.width:(y+1)*data.width]
        for scan in range(TILE):
            result.extend(b''.join(cache[c][scan] for c in row_tiles))
    return data.width*TILE, data.height*TILE, bytes(result)

def write_ppm(path: Path, image: tuple[int,int,bytes]) -> None:
    w,h,pixels = image
    path.write_bytes(f"P6\n{w} {h}\n255\n".encode("ascii")+pixels)

def clamp_camera(x: int, y: int, w: int, h: int) -> tuple[int,int]:
    return max(0,min(x,w-VIEW[0])), max(0,min(y,h-VIEW[1]))

def view(image: tuple[int,int,bytes], scale: int, fps: int) -> None:
    try:
        import pygame
    except ImportError as exc:
        raise RuntimeError("Install pygame-ce: python -m pip install --only-binary=:all: pygame-ce") from exc
    pygame.init()
    try:
        w,h,pixels = image
        full = pygame.image.frombytes(pixels,(w,h),"RGB")
        screen = pygame.display.set_mode((VIEW[0]*scale,VIEW[1]*scale))
        pygame.display.set_caption("APX Mapmaker viewer - arrows/gamepad; Esc to exit")
        clock = pygame.time.Clock()
        pygame.joystick.init()
        joystick = pygame.joystick.Joystick(0) if pygame.joystick.get_count() else None
        if joystick: joystick.init()
        x=y=0
        running=True
        while running:
            for event in pygame.event.get():
                if event.type == pygame.QUIT:
                    running=False
                elif event.type == pygame.KEYDOWN and event.key == pygame.K_ESCAPE:
                    running=False
                elif event.type == pygame.JOYBUTTONDOWN and event.button == 0:
                    running=False
            keys=pygame.key.get_pressed()
            dx=int(keys[pygame.K_RIGHT] or keys[pygame.K_d])-int(keys[pygame.K_LEFT] or keys[pygame.K_a])
            dy=int(keys[pygame.K_DOWN] or keys[pygame.K_s])-int(keys[pygame.K_UP] or keys[pygame.K_w])
            if joystick:
                if joystick.get_numaxes()>=2:
                    ax,ay=joystick.get_axis(0),joystick.get_axis(1)
                    if abs(ax)>.3: dx=1 if ax>0 else -1
                    if abs(ay)>.3: dy=1 if ay>0 else -1
                if joystick.get_numhats():
                    hx,hy=joystick.get_hat(0)
                    if hx: dx=hx
                    if hy: dy=-hy
            x,y=clamp_camera(x+2*dx,y+2*dy,w,h)
            region=full.subsurface((x,y,*VIEW))
            if scale!=1:
                region=pygame.transform.scale(region,screen.get_size())
            screen.blit(region,(0,0))
            pygame.display.flip()
            clock.tick(fps)
    finally:
        pygame.quit()

def main() -> None:
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("map",type=Path)
    parser.add_argument("font",type=Path,nargs="?")
    parser.add_argument("--bank",type=int,choices=(0,1),default=0)
    parser.add_argument("--palette",type=Path,help="768-byte RGB/ACT palette")
    parser.add_argument("--info",action="store_true",help="Print MAP metadata; no GUI")
    parser.add_argument("--ppm",type=Path,help="Save full map PPM instead of launching viewer")
    parser.add_argument("--scale",type=int,choices=range(1,7),default=3)
    parser.add_argument("--fps",type=int,choices=(50,60),default=60)
    args=parser.parse_args()
    try:
        data=MapData.read(args.map)
        if args.info:
            print(f"{args.map}: {data.width} x {data.height}, {len(data.tiles)} tiles")
            print("PF0 PF1 PF2 PF3 BK:", " ".join(f"${c:02X}" for c in data.colors))
            print(f"Distinct character/color codes: {len(set(data.tiles))}")
            return
        if args.font is None:
            parser.error("font is required unless --info is used")
        palette=args.palette.read_bytes() if args.palette else None
        image=render_rgb(data,read_font(args.font),args.bank,palette)
        if args.ppm:
            write_ppm(args.ppm,image)
            print(f"Wrote {args.ppm} ({image[0]} x {image[1]})")
        else:
            view(image,args.scale,args.fps)
    except (OSError,ValueError,RuntimeError) as exc:
        parser.exit(1,f"Error: {exc}\n")

if __name__=="__main__":
    main()
