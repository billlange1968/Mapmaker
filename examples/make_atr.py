"""Create and verify a nonbootable DOS 2.0S single-density ATR."""
from pathlib import Path
from struct import pack, unpack_from

root=Path(__file__).resolve().parent
files={n.upper(): (root/n).read_bytes().replace(b'\r\n',b'\n').replace(b'\n',b'\x9b')
       for n in ('mapview.act','mapview.bas')}
files.update({n:(root/n).read_bytes() for n in ('TEST.MAP','TEST.SET')})
disk=bytearray(720*128)
def sec(n):
    assert 1<=n<=720
    return memoryview(disk)[(n-1)*128:n*128]

free=set(range(4,360))|set(range(369,720))
for slot,(name,data) in enumerate(files.items()):
    count=(len(data)+124)//125
    sectors=sorted(free)[:count]
    free.difference_update(sectors)
    for j,number in enumerate(sectors):
        part=data[j*125:(j+1)*125]
        nxt=sectors[j+1] if j+1<count else 0
        s=sec(number)
        s[:len(part)]=part
        s[125]=(slot<<2)|(nxt>>8)
        s[126]=nxt&255
        s[127]=len(part)
    base,ext=name.split('.')
    entry=pack('<BHH',0x42,count,sectors[0])+base.ljust(8).encode()+ext.ljust(3).encode()
    sec(361+slot//8)[(slot%8)*16:(slot%8+1)*16]=entry
vtoc=sec(360)
vtoc[:5]=pack('<BHH',2,707,len(free))
for n in free:
    vtoc[10+n//8]|=0x80>>(n%8)
atr=pack('<HHH',0x0296,len(disk)//16,128)+bytes(10)+disk
path=root/'MAPVIEW.ATR'
path.write_bytes(atr)

# Read the saved image back; check all chains, contents and the VTOC.
blob=path.read_bytes()
assert len(blob)==92176 and unpack_from('<HHH',blob)==(0x296,5760,128)
def get(n):return blob[16+(n-1)*128:16+n*128]
used=set()
read_files={}
for slot in range(64):
    e=get(361+slot//8)[16*(slot%8):16*(slot%8+1)]
    if not e[0]:break
    assert e[0]==0x42
    count,p=unpack_from('<HH',e,1)
    name=e[5:13].decode().strip()+'.'+e[13:16].decode().strip()
    raw=bytearray()
    for k in range(count):
        assert 4<=p<=719 and p not in used and p not in range(360,369)
        used.add(p)
        s=get(p)
        assert s[125]>>2==slot and 0<s[127]<=125
        raw.extend(s[:s[127]])
        p=((s[125]&3)<<8)|s[126]
    assert p==0
    read_files[name]=bytes(raw)
assert read_files==files
v=get(360)
alloc={n for n in range(720) if v[10+n//8]&(0x80>>(n%8))}
assert alloc==free and not (used & alloc) and unpack_from('<H',v,3)[0]==len(alloc)
print(f'{path.name}: verified {len(read_files)} files, {len(alloc)} free sectors')
