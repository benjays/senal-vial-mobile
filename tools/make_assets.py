"""Genera icono, feature graphic y QR de prueba de Señal Vial."""
from PIL import Image, ImageDraw, ImageFont
import qrcode, os

ASF=(31,41,51); AMA=(255,196,0); NAR=(242,107,33); BLA=(255,255,255)
F="/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
S=4

def mark(d, cx, cy, r):
    def dia(rr): return [(cx,cy-rr),(cx+rr,cy),(cx,cy+rr),(cx-rr,cy)]
    d.polygon(dia(r), fill=ASF); d.polygon(dia(r*.88), fill=AMA)
    pts=[(cx-r*.32,cy+r*.02),(cx-r*.07,cy+r*.28),(cx+r*.36,cy-r*.26)]
    w=int(r*.18)
    d.line(pts, fill=ASF, width=w, joint="curve")
    for p in (pts[0],pts[-1]): d.ellipse([p[0]-w/2,p[1]-w/2,p[0]+w/2,p[1]+w/2], fill=ASF)

# Icono 512x512 RGBA (32 bits)
n=512*S
im=Image.new("RGBA",(n,n),ASF+(255)) if False else Image.new("RGBA",(n,n),(0,0,0,0))
d=ImageDraw.Draw(im)
d.rectangle([0,0,n,n], fill=ASF)  # cuadrado completo: Play aplica la máscara
mark(d,n/2,n/2,n*.42)
im.resize((512,512),Image.LANCZOS).save("assets/store_listing/icon-512.png")

# Feature graphic 1024x500 RGB
W,H=1024*S,500*S
fg=Image.new("RGB",(W,H),ASF); d=ImageDraw.Draw(fg)
# franjas diagonales de seguridad
for i in range(-H, W, 90*S):
    d.polygon([(i,H),(i+45*S,H),(i+45*S+H,0),(i+H,0)], fill=(38,50,62))
d.rectangle([0,H-24*S,W,H], fill=AMA)
mark(d, 200*S, 240*S, 150*S)
t=ImageFont.truetype(F,80*S); t2=ImageFont.truetype(F,29*S)
d.text((390*S,215*S),"SEÑAL",font=t,fill=BLA,anchor="ls")
w=d.textlength("SEÑAL ",font=t)
d.text((390*S+w,130*S),"VIAL",font=t,fill=NAR)
d.text((394*S,270*S),"Inspección de señaléticas en terreno",font=t2,fill=AMA)
d.text((394*S,320*S),"QR · Fotos · Historial en la nube",font=t2,fill=BLA)
fg.resize((1024,500),Image.LANCZOS).save("assets/store_listing/feature-graphic-1024x500.png")

# QR de prueba (contenido sin datos personales)
os.makedirs("assets/qr_test",exist_ok=True)
for c in ["SV:SIG-0001","SV:SIG-0002","SV:SIG-0003","SV:SIG-0004","SV:SIG-0005","SV:SIG-9999","https://example.com"]:
    q=qrcode.make(c, box_size=12, border=4)
    q.save(f"assets/qr_test/{c.replace(':','_').replace('/','').replace('.','_')}.png")
print("ok")
