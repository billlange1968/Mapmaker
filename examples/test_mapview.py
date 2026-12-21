"""Host-side validation. Does not compile or emulate 6502 programs."""
from pathlib import Path
import unittest
import mapview

ROOT=Path(__file__).resolve().parent

class MapTest(unittest.TestCase):
    def setUp(self):
        self.data=mapview.MapData.read(ROOT/'TEST.MAP')
        self.font=mapview.read_font(ROOT/'TEST.SET')

    def test_original_fixture(self):
        self.assertEqual((self.data.width,self.data.height),(48,48))
        self.assertEqual(self.data.character(0,0),(1,3))
        self.assertEqual(self.data.character(24,24),(8,2))
        self.assertEqual(len(self.data.tiles),2304)
        with self.assertRaises(IndexError): self.data.character(48,0)

    def test_lengths_and_dimensions(self):
        for w,h in [(22,13),(128,64),(32,255)]:
            raw=bytes([w,h,0,1,2,3,4])+bytes(w*h)
            self.assertEqual(mapview.MapData.parse(raw).width,w)
            for malformed in [raw[:-1],raw+b'X',raw[:6]]:
                with self.assertRaises(ValueError): mapview.MapData.parse(malformed)
        for w,h in [(21,13),(23,13),(130,13),(22,12),(128,65)]:
            with self.assertRaises(ValueError):
                mapview.MapData.parse(bytes([w,h])+bytes(5+w*h))

    def test_render_and_palette(self):
        # Distinct exact RGB palette: prove screen code selects color and font.
        pal=bytes(v for n in range(256) for v in (n,0,255-n))
        w,h,raw=mapview.render_rgb(self.data,self.font,0,pal)
        self.assertEqual((w,h,len(raw)),(768,768,768*768*3))
        self.assertEqual(raw[:3],mapview.palette_color(pal,self.data.colors[3]))
        self.assertEqual(mapview.palette_color(pal,0x2F),bytes([0x2e,0,0xd1]))
        self.assertNotEqual(raw,mapview.render_rgb(self.data,self.font,1,pal)[2])
        with self.assertRaises(ValueError): mapview.render_rgb(self.data,self.font[:5])
        with self.assertRaises(ValueError): mapview.render_rgb(self.data,self.font,palette=b"bad")

    def test_camera(self):
        self.assertEqual(mapview.clamp_camera(-5,-9,768,768),(0,0))
        self.assertEqual(mapview.clamp_camera(9999,9999,768,768),(448,576))

    def test_native_phase_and_view_geometry(self):
        for w,h in [(22,13),(48,48),(128,64),(32,255)]:
            for cx in [0,1,7,8,(w-20)*8-1,(w-20)*8]:
                for cy in [0,2,14,16,(h-12)*16]:
                    tx,ty=cx//8,cy//16
                    hs,vs=8-(cx&7),cy&15
                    self.assertEqual((tx*8+8-hs,ty*16+vs),(cx,cy))
                    n=min(21,w-tx)
                    self.assertGreaterEqual(n,20)
                    for r in range(13):
                        if ty+r<h:
                            start=(ty+r)*w+tx
                            self.assertLessEqual(start+n,(ty+r+1)*w)
                            self.assertLessEqual(start+n,w*h)
                        self.assertLessEqual(32*r+1+n,512)
        for base in range(0x3000,0x3400):
            font=(base+1023)&0xfc00
            self.assertEqual(font%1024,0)
            for buf in [font+1024,font+1536]:
                self.assertEqual(buf//4096,(buf+511)//4096)
            for dl in [font+2048,font+2112]:
                self.assertEqual(dl//1024,(dl+44)//1024)
            self.assertLessEqual(font+2112+45,base+3200)

if __name__=="__main__":
    unittest.main(verbosity=2)
