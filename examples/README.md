# APX Mapmaker viewer examples

Four original read-only examples for using files created with Stephen W. Hall's
APX Mapmaker (APX-20144). These are companion programs for experimentation and
game development: they don't edit files or depend on Mapmaker's SCROLL.OBJ.

| Language | File | Target |
| --- | --- | --- |
| OSS Action! | [mapview.act](mapview.act) | Atari 8-bit |
| FastBasic | [mapview.bas](mapview.bas) | Atari 8-bit |
| 6502 assembly (MADS) | [mapview.asm](mapview.asm) | Atari 8-bit |
| Python 3.10+ | [mapview.py](mapview.py) | Modern desktop or CLI |

**Status:** working viewer prototypes; Python and Action! interactive scrolling
are confirmed by Bill Lange (December 20, 2026). Python runs on Windows with
Python 3.14 and pygame-ce. Action! runs in Altirra/x64 4.40, XL ATOS NTSC / 64K,
using H:TEST.MAP and H:TEST.SET and keyboard arrows mapped to joystick 1.
The original bank prompt reported CIO Error 137; v0.1.1 increases the input buffer.
On December 21, Bill confirmed v0.1.1 scrolls in all eight directions, reaches
all four map corners, and scrolls smoothly without visible flicker. This is the
tested Action! baseline. Fire-exit/display restoration, bank 1, physical joystick
and original APX map tests remain pending. FastBasic and
6502 assembly compilation and runtime testing remain pending. Python parsing,
raster rendering, camera math, fixture validation and DOS 2.0S ATR round-trip
verification pass host-side checks. No native XEX binaries are included.

## Shared file format

MAP bytes 0 and 1 are width and height, bytes 2–6 are COLPF0, COLPF1,
COLPF2, COLPF3, COLBK. The rest of the file is width × height bytes of
row-major ANTIC 6/7 screen codes. The low 6 bits select one of 64 glyphs
and the upper 2 bits select one of the four text colors. Width is even,
22 to 128; height is 13 to 255; maximum map area is 8192 characters.

The matching SET supplies 128 glyphs at eight bytes apiece. A viewer
selects bank 0 or 1 (64 glyphs each). The MAP does not identify its font
or font bank. A custom font must be selected explicitly as the second argument.

See the repository's main Mapmaker documentation for the original
file format specification.

## Test data

- `TEST.MAP`: original 48 × 48 diagnostic map, 2311 bytes total.
- `TEST.SET`: original 1024-byte font with trees, mountains, paths, water,
  buildings and a solid border. Bank 1 swaps the tree and mountain glyphs.
- `MAPVIEW.ATR`: **nonbootable** DOS 2.0S single-density data disk containing
  MAPVIEW.ACT, MAPVIEW.BAS (both ATASCII line endings), TEST.MAP and TEST.SET.
  Boot your own DOS first, then mount this disk in D2:. No ROM or DOS
  binaries are distributed.
- `make_fixture.py` and `make_atr.py`: reproducible test asset builders.
- `test_mapview.py`: host-side unit tests.

## Action!

With a 48K+ Atari and Action! cartridge, boot a compatible DOS, mount
MAPVIEW.ATR as D2:, then compile from the Action! monitor:

```
C "D2:MAPVIEW.ACT"
R
```

Enter D2:TEST.MAP and D2:TEST.SET when asked. Select bank 0. Joystick 1
pans; fire exits. In Altirra, map the keyboard arrows to joystick 1 and
use H:TEST.MAP and H:TEST.SET if the files are served by the host device.
Bill successfully tested this configuration with the 48 × 48 test map.

### Action! v0.1.1 tested baseline (December 21, 2026)

| Test | Result |
| --- | --- |
| Load TEST.MAP and TEST.SET through H: | Passed |
| Custom glyphs and map colors | Passed |
| Horizontal and vertical movement | Passed |
| Four diagonal directions using simultaneous arrow keys | Passed |
| Reach all four corners of the test map | Passed |
| Smooth scrolling with no visible flicker | Passed |
| Fire-button exit and display restoration | Pending |
| Bank 1 and physical joystick | Pending |
| PAL, original APX maps, and real hardware | Pending |

These are manual results reported by Bill Lange in Altirra/x64 4.40,
XL ATOS NTSC / 64K; they do not establish timing on all Atari hardware.

If v0.1 reports Error 137 at the font bank prompt, use v0.1.1 and
recompile (the input buffer now has room for the digit and end-of-line).
The filename defaults are the original APX filenames D:DEMO.MAP and
D:ALLPRPS.SET.

![Action! Mapmaker viewer running in Altirra](action-viewer-altirra.webp)

*Screenshot supplied by Bill Lange, December 20, 2026: Altirra/x64 4.40,
XL ATOS NTSC / 64K. The map displays correctly and scrolling was confirmed
via keyboard arrows mapped to joystick input.*

See the [Action! Mapmaker Viewer wiki](https://github.com/billlange1968/Mapmaker/wiki/Action-Mapmaker-Viewer)
for setup, controls, technical details and remaining test cases.

## FastBasic

Use FastBasic 4.7+ (integer IDE or compiler), 48K+ RAM, and boot DOS.
Mount MAPVIEW.ATR in D2:. In the IDE press Ctrl-L and load
D2:MAPVIEW.BAS, then Ctrl-R to run. Ctrl-W compiles an executable.
The same file may also be compiled with the FastBasic cross compiler.
Enter D2:TEST.MAP, D2:TEST.SET, bank 0. Joystick 1 pans; fire exits.
On a small-memory setup, compile from disk or use the modern cross compiler
rather than keeping the full IDE, source, and large arrays in RAM.

## Assembly

Install the MADS assembler on your host, then build:

```sh
mads mapview.asm -o:mapview.xex
```

Boot DOS with BASIC and other cartridges disabled, then run the resulting
binary from DOS. This source expects a 48K+ machine with DOS MEMLO at or
below $2000, standard OS shadows/IOCBs, an available IOCB 1, and free
RAM $2000–$6FFF. It uses $CB–$CE for scratch and saves/restores those bytes.
Avoid memory-resident utilities or custom DOS configurations that occupy that
workspace. Mount MAPVIEW.ATR as D2: and use the default filenames, or enter
other complete CIO filenames. Select the matching font bank.

## Native display design

All three Atari programs use ANTIC Mode 7, 20 visible columns and 12
main character rows. They use 24-byte horizontal fetches with padded
32-byte rows, a thirteenth row for the vertical-scroll edge, and LMS
instructions for each row. ANTIC's horizontal and vertical scrolling
registers are updated during the blanking interval. Each tile spans
8 color clocks and 16 scan lines; the camera steps horizontally by one
color clock and vertically by two scan lines. It is bounded to the map
edges. The inactive viewport is refreshed only when the coarse tile
coordinates change. The native display can show one extra guard scanline
at the bottom due to ANTIC's terminal vertical-scroll mode line.

The Action! and FastBasic sources dynamically align buffers and font
within reserved arrays; the assembly version uses fixed addresses.
On normal fire-button exit, the prior OS display settings are restored.
These routines reserve CIO channel 1. Reset may be required if a program
is interrupted via BREAK while it owns the display.

## Python

For metadata, no dependencies are required:

```sh
python mapview.py TEST.MAP --info
```

Render the entire map to a portable pixmap, no GUI required:

```sh
python mapview.py TEST.MAP TEST.SET --ppm preview.ppm
```

To view/scroll interactively with the keyboard or a connected USB controller:

```sh
python -m pip install --only-binary=:all: -r requirements.txt
python mapview.py TEST.MAP TEST.SET --scale 3
```

The GUI uses Pygame Community Edition (`pygame-ce`), which provides
prebuilt wheels for Python 3.14 on Windows and retains the `import pygame`
interface. If you already have regular pygame installed, do not install both
packages in the same environment. You can verify the installation with
`python -c "import pygame; print(pygame.version.ver)"`.

Download the actual raw files from GitHub (or use Code → Download ZIP), not
the HTML file-preview pages. TEST.MAP is 2,311 bytes and TEST.SET is 1,024
bytes. Run the commands in a terminal, not at Python’s interactive prompt.

![Mapmaker Python viewer running on Windows](python-viewer-windows.png)

*Bill Lange’s successful Windows scrolling test, December 20, 2026.*

See the [Python Mapmaker Viewer wiki](https://github.com/billlange1968/Mapmaker/wiki/Python-Mapmaker-Viewer)
for a walkthrough and troubleshooting.

Arrow keys/WASD or the first gamepad's left stick/D-pad pan the map.
Escape or gamepad button 0 exits. Use `--bank 1` for the second font bank,
`--fps 50` for a PAL-like update rate, and `--palette atari.act` for a
user-supplied raw 768-byte (256 × RGB) palette. The default palette is
illustrative, not a calibrated rendering of an Atari video signal.

## Verification and development

```sh
python -m unittest -v
python make_fixture.py
python make_atr.py
```

Suggested first emulator tests for each native language:

1. Compile, load TEST.MAP/TEST.SET, confirm the initial top-left view.
2. Pan right, down, diagonally, back to top-left and toward bottom-right.
3. Confirm the colors/glyphs, both banks, no wrap, and no coarse/fine jumps.
4. Try original DEMO.MAP/ALLPRPS.SET and maps at the min/max dimensions.
5. Test missing/truncated files and a normal fire-button exit.
6. Compare Action!, FastBasic and assembly screen captures for the same viewport.

## References

- [APX Mapmaker documentation](../README.md)
- [OSS Action! Reference Manual](https://www.noniandjim.com/Jim/atari/ACTION_Reference_Manual-Def_Ed.pdf)
- [FastBasic language manual](https://github.com/dmsc/fastbasic/blob/master/manual.md)
- [Mad-Assembler documentation](https://mads.atari8.info/mads_eng.html)
- [ANTIC fine scrolling tutorial](https://www.playermissile.com/scrolling_tutorial/index.html)
- [Atari DOS 2.0S format](https://github.com/jhallen/atari-tools/blob/master/readme.md#filesystem-format)
