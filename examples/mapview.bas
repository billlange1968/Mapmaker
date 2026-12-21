' APX Mapmaker viewer for FastBasic 4.7+
' Original code; read-only. 48K+ Atari, joystick 1.
' Binary header: width,height,5 colors, then map bytes.
GRAPHICS 0
DIM tiles(8191) BYTE, arena(3199) BYTE
DIM hdr(6) BYTE, savedColors(4) BYTE
DIM bufs(1), lists(1)
font = (ADR(arena)+1023) & $FC00
bufs(0)=font+1024 : bufs(1)=font+1536
lists(0)=font+2048 : lists(1)=font+2112

loaded=0 : fontOK=0
PRINT "APX MAPMAKER - FASTBASIC"
PRINT "Map file [D:DEMO.MAP]:"
INPUT path$
IF LEN(path$)=0 THEN path$="D:DEMO.MAP"
CLOSE #1
OPEN #1,4,0,path$
IF ERR()<>1
  PRINT "Cannot open map"
ELSE
  BGET #1,ADR(hdr),7
  IF ERR()<>1
    PRINT "Invalid map header"
  ELSE
    mw=hdr(0) : mh=hdr(1)
    size=mw*mh
    IF mw<22 OR mw>128 OR (mw & 1)<>0 OR mh<13 OR size>8192
      PRINT "Invalid map dimensions"
    ELSE
      BGET #1,ADR(tiles),size
      IF ERR()=1
        GET #1,dummy
        IF ERR()=136
          loaded=1
        ELSE
          PRINT "Unexpected map length"
        ENDIF
      ELSE
        PRINT "Incomplete map data"
      ENDIF
    ENDIF
  ENDIF
ENDIF
CLOSE #1

IF loaded
  PRINT "Font file [D:ALLPRPS.SET]:"
  INPUT path$
  IF LEN(path$)=0 THEN path$="D:ALLPRPS.SET"
  OPEN #1,4,0,path$
  IF ERR()=1
    BGET #1,font,1024
    IF ERR()=1
      GET #1,dummy
      IF ERR()=136 THEN fontOK=1
    ENDIF
    CLOSE #1
  ENDIF
  IF fontOK=0 THEN PRINT "Need a 1024-byte font"
ENDIF
IF loaded AND fontOK
  PRINT "Font bank [0]:"
  INPUT bank$
  bank=0
  IF bank$="1" THEN bank=2
  PRINT "Joystick pans; fire exits."
  REPEAT : UNTIL STRIG(0)
  savedDMA=PEEK(559)
  savedDL=DPEEK(560)
  savedFont=PEEK(756)
  FOR i=0 TO 4
    savedColors(i)=PEEK(708+i)
  NEXT
  FOR b=0 TO 1
    EXEC BuildList
  NEXT
  active=0 : nextBuf=0
  cx=0 : cy=0 : tx=0 : ty=0
  oldX=0 : oldY=0
  maxX=(mw-20)*8 : maxY=(mh-12)*16
  EXEC FillView
  EXEC WaitBlank
  POKE 559,0 : POKE $D400,0
  fontPage=(font & $FF00)/256
  ' If address is above $7FFF, signed division gives
  ' a negative byte; POKE preserves its low 8 bits.
  POKE 756,fontPage+bank : POKE $D409,fontPage+bank
  FOR i=0 TO 4
    POKE 708+i,hdr(i+2)
    POKE $D016+i,hdr(i+2)
  NEXT
  EXEC ShowView
  POKE 559,34 : POKE $D400,34

  WHILE STRIG(0)
    j=STICK(0)
    IF (j & 4)=0 AND cx>0 THEN DEC cx
    IF (j & 8)=0 AND cx<maxX THEN INC cx
    IF (j & 1)=0 AND cy>0 THEN cy=cy-2
    IF (j & 2)=0 AND cy<maxY THEN cy=cy+2
    tx=cx/8 : ty=cy/16
    nextBuf=active
    IF tx<>oldX OR ty<>oldY
      nextBuf=1-active
      EXEC FillView
      oldX=tx : oldY=ty
    ENDIF
    EXEC WaitBlank
    EXEC ShowView
    active=nextBuf
  WEND

  EXEC WaitBlank
  POKE 559,0 : POKE $D400,0
  DPOKE 560,savedDL : DPOKE $D402,savedDL
  POKE 756,savedFont : POKE $D409,savedFont
  POKE $D404,0 : POKE $D405,0
  FOR i=0 TO 4
    POKE 708+i,savedColors(i)
    POKE $D016+i,savedColors(i)
  NEXT
  POKE 559,savedDMA : POKE $D400,savedDMA
  REPEAT : UNTIL STRIG(0)
  PRINT "Viewer finished."
ENDIF

PROC BuildList
  dl=lists(b) : a=bufs(b)
  MSET dl,3,$70
  p=dl+3
  FOR row=0 TO 12
    IF row=12
      POKE p,$57
    ELSE
      POKE p,$77
    ENDIF
    DPOKE p+1,a
    p=p+3 : a=a+32
  NEXT
  POKE p,$41 : DPOKE p+1,dl
ENDPROC

PROC FillView
  MSET bufs(nextBuf),512,0
  n=21
  IF mw-tx<n THEN n=mw-tx
  source=ADR(tiles)+ty*mw+tx
  target=bufs(nextBuf)+1
  FOR row=0 TO 12
    IF ty+row<mh THEN MOVE source,target,n
    source=source+mw : target=target+32
  NEXT
ENDPROC

PROC WaitBlank
  WHILE PEEK($D40B)>=120 : WEND
  WHILE PEEK($D40B)<120 : WEND
ENDPROC

PROC ShowView
  POKE $D404,8-(cx & 7)
  POKE $D405,cy & 15
  DPOKE 560,lists(nextBuf)
  DPOKE $D402,lists(nextBuf)
ENDPROC
