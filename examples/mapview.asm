; APX Mapmaker viewer for MADS / NMOS 6502
; Build: mads mapview.asm -o:mapview.xex
; Standalone DOS program, 48K+ RAM, BASIC disabled.
; Prompts for CIO file names (defaults D2:TEST.MAP / D2:TEST.SET).
; Map file: width,height,5 colors, width*height screen codes.
; Joystick 1 pans with ANTIC fine scrolling; fire exits.
; Fixed workspace $4000-$6FFF. Source for emulator testing.

CIOV    = $E456
DOSVEC  = $000A
SDMCTL  = $022F
SDLSTL  = $0230
CHBAS   = $02F4
COLOR0  = $02C4           ; OS COLOR0..COLOR4
STICK0  = $0278
STRIG0  = $0284
DMACTL  = $D400
DLISTL  = $D402
HSCROL  = $D404
VSCROL  = $D405
CHBASE  = $D409
VCOUNT  = $D40B
COLPF0  = $D016
ICCOM   = $0352           ; IOCB 1
ICSTA   = $0353
ICBAL   = $0354
ICBLL   = $0358
ICAX1   = $035A
ICAX2   = $035B
SRC     = $CB             ; app ZP; save/restore
DST     = $CD
FONT    = $4000           ; 1K aligned
BUF0    = $4400           ; 512 byte buffer each
BUF1    = $4600
DL0     = $4800
DL1     = $4840
MAPDATA = $5000           ; 8192 bytes through $6FFF

        org $2000
start
        jsr load_map
        bcc map_ok
        jmp failed
map_ok
        jsr load_font
        bcc font_ok
        jmp failed
font_ok
        lda #<bank_prompt
        ldx #>bank_prompt
        ldy #bank_end-bank_prompt
        jsr print_record
        jsr read_name
        bcc bank_read
        jmp failed
bank_read
        lda #0
        sta bank_page
        lda filename
        cmp #$31
        bne bank_done
        lda #2
        sta bank_page
bank_done
        ldx #3
save_zp
        lda SRC,x
        sta zp_save,x
        dex
        bpl save_zp
        jsr save_display
        lda #0
        sta tile_x
        sta tile_y
        sta phase_x
        sta phase_y
        sta old_x
        sta old_y
        sta active
        sta nextbuf
        lda map_w
        sec
        sbc #20
        sta max_x
        lda map_h
        sec
        sbc #12
        sta max_y
        jsr fill_view
release_first
        lda STRIG0
        beq release_first
        jsr wait_blank
        lda #0
        sta SDMCTL
        sta DMACTL
        lda #>FONT
        clc
        adc bank_page
        sta CHBAS
        sta CHBASE
        ldx #4
set_colors
        lda colors,x
        sta COLOR0,x
        sta COLPF0,x
        dex
        bpl set_colors
        jsr show_view
        lda #34
        sta SDMCTL
        sta DMACTL

main_loop
        lda STRIG0
        bne move_camera
        jmp finished
move_camera
        lda STICK0
        sta joy
        and #4
        bne try_right
        jsr left
try_right
        lda joy
        and #8
        bne try_up
        jsr right
try_up
        lda joy
        and #1
        bne try_down
        jsr up
try_down
        lda joy
        and #2
        bne update_view
        jsr down
update_view
        lda active
        sta nextbuf
        lda tile_x
        cmp old_x
        bne refill
        lda tile_y
        cmp old_y
        beq present
refill
        lda active
        eor #1
        sta nextbuf
        jsr fill_view
        lda tile_x
        sta old_x
        lda tile_y
        sta old_y
present
        jsr wait_blank
        jsr show_view
        lda nextbuf
        sta active
        jmp main_loop

; Horizontal unit: one color clock; eight per tile.
left
        lda phase_x
        beq left_tile
        dec phase_x
        rts
left_tile
        lda tile_x
        beq left_done
        dec tile_x
        lda #7
        sta phase_x
left_done
        rts
right
        lda tile_x
        cmp max_x
        beq right_done
        inc phase_x
        lda phase_x
        cmp #8
        bne right_done
        lda #0
        sta phase_x
        inc tile_x
right_done
        rts

; Vertical unit: two scan lines; sixteen per tile.
up
        lda phase_y
        beq up_tile
        sec
        sbc #2
        sta phase_y
        rts
up_tile
        lda tile_y
        beq up_done
        dec tile_y
        lda #14
        sta phase_y
up_done
        rts
down
        lda tile_y
        cmp max_y
        beq down_done
        lda phase_y
        clc
        adc #2
        cmp #16
        bne down_phase
        inc tile_y
        lda #0
down_phase
        sta phase_y
down_done
        rts

; Construct inactive viewport: 13 rows, 32 bytes each.
; Each row has one left guard, 20 tiles + next tile,
; then zero padding. At most 21 bytes read from map.
fill_view
        ldx nextbuf
        lda buf_hi,x
        sta DST+1
        lda #0
        sta DST
        tay
clear_page1
        sta (DST),y
        iny
        bne clear_page1
        inc DST+1
clear_page2
        sta (DST),y
        iny
        bne clear_page2
        dec DST+1
        inc DST           ; first visible tile at offset 1

        lda #<MAPDATA
        sta SRC
        lda #>MAPDATA
        sta SRC+1
        ldx tile_y
        beq add_x
row_offset
        jsr add_width
        dex
        bne row_offset
add_x
        lda SRC
        clc
        adc tile_x
        sta SRC
        bcc count_bytes
        inc SRC+1
count_bytes
        lda map_w
        sec
        sbc tile_x
        cmp #21
        bcc use_count
        lda #21
use_count
        sta copy_count
        lda tile_y
        sta map_row
        ldx #13
copy_rows
        lda map_row
        cmp map_h
        bcs advance
        ldy #0
copy_bytes
        lda (SRC),y
        sta (DST),y
        iny
        cpy copy_count
        bne copy_bytes
advance
        jsr add_width
        lda DST
        clc
        adc #32
        sta DST
        bcc next_row
        inc DST+1
next_row
        inc map_row
        dex
        bne copy_rows
        rts
add_width
        lda SRC
        clc
        adc map_w
        sta SRC
        bcc no_page
        inc SRC+1
no_page
        rts

wait_blank
        lda VCOUNT
        cmp #120
        bcs wait_blank
wait_for_240
        lda VCOUNT
        cmp #120
        bcc wait_for_240
        rts

show_view
        lda #8
        sec
        sbc phase_x
        sta HSCROL
        lda phase_y
        sta VSCROL
        ldx nextbuf
        lda dl_lo,x
        sta SDLSTL
        sta DLISTL
        lda dl_hi,x
        sta SDLSTL+1
        sta DLISTL+1
        rts

save_display
        lda SDMCTL
        sta old_dma
        lda SDLSTL
        sta old_dl
        lda SDLSTL+1
        sta old_dl+1
        lda CHBAS
        sta old_font
        ldx #4
save_colors
        lda COLOR0,x
        sta old_colors,x
        dex
        bpl save_colors
        rts

finished
        jsr wait_blank
        lda #0
        sta SDMCTL
        sta DMACTL
        sta HSCROL
        sta VSCROL
        lda old_dl
        sta SDLSTL
        sta DLISTL
        lda old_dl+1
        sta SDLSTL+1
        sta DLISTL+1
        lda old_font
        sta CHBAS
        sta CHBASE
        ldx #4
restore_colors
        lda old_colors,x
        sta COLOR0,x
        sta COLPF0,x
        dex
        bpl restore_colors
        lda old_dma
        sta SDMCTL
        sta DMACTL
        ldx #3
restore_zp
        lda zp_save,x
        sta SRC,x
        dex
        bpl restore_zp
release_last
        lda STRIG0
        beq release_last
        rts

; CIO binary loading. Input files must be exact lengths.
; Carry clear means OK, set means failure.
load_map
        jsr close_file
        lda #<map_prompt
        ldx #>map_prompt
        ldy #map_end-map_prompt
        jsr print_record
        jsr read_name
        bcc map_name_read
        jmp map_error
map_name_read
        lda filename
        cmp #$9B
        beq default_map
        lda #<filename
        ldx #>filename
        jmp open_map
default_map
        lda #<map_name
        ldx #>map_name
open_map
        jsr open_file
        bcc map_opened
        jmp map_error
map_opened
        lda #<map_w
        sta ICBAL
        lda #>map_w
        sta ICBAL+1
        lda #7
        sta ICBLL
        lda #0
        sta ICBLL+1
        jsr read_block
        bcs map_error
        lda map_w
        cmp #22
        bcc map_error
        cmp #129
        bcs map_error
        and #1
        bne map_error
        lda map_h
        cmp #13
        bcc map_error
        ; product <= $2000, calculate as 16-bit value
        lda #0
        sta size
        sta size+1
        ldx map_h
multiply
        lda size
        clc
        adc map_w
        sta size
        bcc no_carry
        inc size+1
no_carry
        dex
        bne multiply
        lda size+1
        cmp #$20
        bcc size_ok
        bne map_error
        lda size
        bne map_error
size_ok
        lda #<MAPDATA
        sta ICBAL
        lda #>MAPDATA
        sta ICBAL+1
        lda size
        sta ICBLL
        lda size+1
        sta ICBLL+1
        jsr read_block
        bcs map_error
        jsr check_eof
        bcs map_error
        jsr close_file
        clc
        rts
map_error
        jsr close_file
        sec
        rts

load_font
        lda #<font_prompt
        ldx #>font_prompt
        ldy #font_end-font_prompt
        jsr print_record
        jsr read_name
        bcs font_error
        lda filename
        cmp #$9B
        beq default_font
        lda #<filename
        ldx #>filename
        jmp open_font
default_font
        lda #<font_name
        ldx #>font_name
open_font
        jsr open_file
        bcs font_error
        lda #<FONT
        sta ICBAL
        lda #>FONT
        sta ICBAL+1
        lda #0
        sta ICBLL
        lda #4
        sta ICBLL+1
        jsr read_block
        bcs font_error
        jsr check_eof
        bcs font_error
        jsr close_file
        clc
        rts
font_error
        jsr close_file
        sec
        rts

open_file
        sta ICBAL
        stx ICBAL+1
        lda #4
        sta ICAX1
        lda #0
        sta ICAX2
        lda #3
        sta ICCOM
        jmp cio_call
read_block
        lda ICBLL
        sta requested
        lda ICBLL+1
        sta requested+1
        lda #7
        sta ICCOM
        jsr cio_call
        bcs read_done
        lda ICBLL
        cmp requested
        bne short_read
        lda ICBLL+1
        cmp requested+1
        bne short_read
        clc
        rts
short_read
        sec
read_done
        rts
cio_call
        ldx #$10
        jsr CIOV
        cpy #128
        rts
close_file
        lda #12
        sta ICCOM
        jmp cio_call
check_eof
        lda #<extra
        sta ICBAL
        lda #>extra
        sta ICBAL+1
        lda #1
        sta ICBLL
        lda #0
        sta ICBLL+1
        jsr read_block
        cpy #136
        beq eof_ok
        sec
        rts
eof_ok
        clc
        rts

; IOCB 0 (E:) console. A/X = string address, Y = length.
print_record
        sta $0344
        stx $0345
        sty $0348
        lda #0
        sta $0349
        lda #11
        sta $0342
        ldx #0
        jsr CIOV
        rts

read_name
        lda #$9B
        sta filename+63
        lda #<filename
        sta $0344
        lda #>filename
        sta $0345
        lda #63
        sta $0348
        lda #0
        sta $0349
        lda #5             ; CIO GET RECORD
        sta $0342
        ldx #0
        jsr CIOV
        cpy #128
        rts

failed
        lda #<err_msg
        ldx #>err_msg
        ldy #err_end-err_msg
        jsr print_record
        rts

map_prompt dta c'Map [D2:TEST.MAP]:',b($9B)
map_end
font_prompt dta c'Font [D2:TEST.SET]:',b($9B)
font_end
bank_prompt dta c'Font bank [0]:',b($9B)
bank_end
map_name  dta c'D2:TEST.MAP',b($9B)
font_name dta c'D2:TEST.SET',b($9B)
err_msg   dta c'MAP/FONT LOAD ERROR',b($9B)
err_end
; Map header fields must remain consecutive.
map_w     dta b(0)
map_h     dta b(0)
colors    dta b(0,0,0,0,0)
size      dta a(0)
requested dta a(0)
extra     dta b(0)
bank_page dta b(0)
tile_x    dta b(0)
tile_y    dta b(0)
phase_x   dta b(0)
phase_y   dta b(0)
max_x     dta b(0)
max_y     dta b(0)
old_x     dta b(0)
old_y     dta b(0)
active    dta b(0)
nextbuf   dta b(0)
joy       dta b(0)
map_row   dta b(0)
copy_count dta b(0)
old_dma   dta b(0)
old_dl    dta a(0)
old_font  dta b(0)
old_colors dta b(0,0,0,0,0)
zp_save   dta b(0,0,0,0)
buf_hi    dta b(>BUF0,>BUF1)
dl_lo     dta b(<DL0,<DL1)
dl_hi     dta b(>DL0,>DL1)

filename  ds 64

; The 45-byte display lists are spaced 64 bytes apart.
        org DL0
        dta b($70,$70,$70)
        dta b($77),a(BUF0+0)
        dta b($77),a(BUF0+32)
        dta b($77),a(BUF0+64)
        dta b($77),a(BUF0+96)
        dta b($77),a(BUF0+128)
        dta b($77),a(BUF0+160)
        dta b($77),a(BUF0+192)
        dta b($77),a(BUF0+224)
        dta b($77),a(BUF0+256)
        dta b($77),a(BUF0+288)
        dta b($77),a(BUF0+320)
        dta b($77),a(BUF0+352)
        dta b($57),a(BUF0+384)
        dta b($41),a(DL0)
        org DL1
        dta b($70,$70,$70)
        dta b($77),a(BUF1+0)
        dta b($77),a(BUF1+32)
        dta b($77),a(BUF1+64)
        dta b($77),a(BUF1+96)
        dta b($77),a(BUF1+128)
        dta b($77),a(BUF1+160)
        dta b($77),a(BUF1+192)
        dta b($77),a(BUF1+224)
        dta b($77),a(BUF1+256)
        dta b($77),a(BUF1+288)
        dta b($77),a(BUF1+320)
        dta b($77),a(BUF1+352)
        dta b($57),a(BUF1+384)
        dta b($41),a(DL1)

        run start
