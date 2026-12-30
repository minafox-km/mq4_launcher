# 공개판 그림: 모두 여기서 그린다 (사진, 상표 없음). python3 art.py <assets 폴더>
import sys,os,math,subprocess,random,json
A=sys.argv[1]; M=A+'/packs/mq4/media/'; T='/tmp/ktbt/art'; os.makedirs(T,exist_ok=True)
FONT="Noto Sans CJK KR"
P={'navy':('#4f8dff','#16357e'),'red':('#ff5a63','#7a1a22'),'teal':('#2fd0b4','#0c5a50'),'white':('#e6ebf2','#3a4350'),'purple':('#a98bff','#43298c')}
def r(svg,out,w,h,jpg=False):
    s=f'{T}/x.svg'; open(s,'w').write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}">{svg}</svg>')
    p=T+'/x.png' if jpg else out
    subprocess.run(['rsvg-convert','-w',str(w),'-h',str(h),s,'-o',p],check=True)
    if jpg:
        from PIL import Image; Image.open(p).convert('RGB').save(out,quality=92,optimize=True)
BODY='M118 226 C140 150 168 72 196 42 C206 30 222 24 250 22 L410 22 C438 24 454 30 464 42 C492 72 520 150 542 226 C584 236 610 256 620 292 C634 340 636 410 632 468 L632 500 C632 520 622 528 604 528 L556 528 C540 528 532 520 530 504 L130 504 C128 520 120 528 104 528 L56 528 C38 528 28 520 28 500 L28 468 C24 410 26 340 40 292 C50 256 76 236 118 226 Z'
MIR='M116 196 C100 180 66 172 38 178 C24 182 20 196 26 212 C34 230 70 238 108 230 Z'
def mir(o): return f'<path d="{MIR}" {o}/><g transform="translate(660 0) scale(-1 1)"><path d="{MIR}" {o}/></g>'
def car(c,day):
    hi='#8b95a3' if day else '#5d6673'
    half=f'''<path d="M52 300 L176 318 L196 344 L70 340 Q48 326 52 300 Z" fill="#0d1014"/><path d="M62 310 L172 325 L184 338 L78 333 Q62 326 62 310 Z" fill="url(#l)"/>
     <path d="M58 420 L150 426 L142 446 L64 440 Z" fill="#0d1014"/><path d="M70 428 L134 432 L130 438 L72 434 Z" fill="{c}" opacity=".85"/>
     <path d="M196 60 C176 100 156 160 142 222 L156 222 C170 160 188 106 210 66 Z" fill="#0b0e12" opacity=".55"/>
     <path d="M150 240 C200 250 230 262 244 300" fill="none" stroke="{hi}" stroke-width="2" opacity=".6"/>'''
    g=''.join(f'<rect x="{206+i*4}" y="{330+i*17}" width="{248-i*8}" height="7" rx="3.5" fill="#2b323b"/>' for i in range(4))
    return f'''<defs><linearGradient id="b" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#4a525d"/><stop offset=".42" stop-color="#363d47"/><stop offset=".62" stop-color="#22272e"/><stop offset="1" stop-color="#101317"/></linearGradient>
     <linearGradient id="w" x1="0" y1="0" x2=".5" y2="1"><stop offset="0" stop-color="#2d3742"/><stop offset=".5" stop-color="#11161c"/><stop offset="1" stop-color="#080b0f"/></linearGradient>
     <linearGradient id="l" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="{c}"/></linearGradient></defs>
     {mir('fill="#252b33"')}<path d="{BODY}" fill="url(#b)"/>
     <path d="M212 56 C222 48 236 46 256 45 L404 45 C424 46 438 48 448 56 C470 92 490 150 504 214 C440 202 220 202 156 214 C170 150 190 92 212 56 Z" fill="url(#w)"/>
     <path d="M250 50 L330 50 L250 205 L176 209 C190 150 212 90 250 50 Z" fill="#fff" opacity=".05"/>
     <path d="M126 232 C220 214 440 214 534 232 C566 240 590 258 600 292 C440 306 220 306 60 292 C70 258 94 240 126 232 Z" fill="#fff" opacity=".07"/>
     {half}<g transform="translate(660 0) scale(-1 1)">{half}</g>
     <path d="M190 322 L470 322 L446 404 L214 404 Z" fill="#0c0f13"/>{g}<rect x="180" y="314" width="300" height="5" rx="2.5" fill="{c}" opacity=".9"/>
     <path d="M200 440 L460 440 L444 474 L216 474 Z" fill="#0a0d10"/><rect x="262" y="414" width="136" height="24" rx="4" fill="#cfd6de"/><text x="330" y="432" font-family="{FONT}" font-weight="700" font-size="17" text-anchor="middle" fill="#2a3038">MQ4</text>
     <path d="M150 492 L510 492 L502 502 L158 502 Z" fill="{hi}" opacity=".7"/>'''
def back(k,day,w=1920,h=720):
    c,d=P[k]
    if day: return f'<defs><linearGradient id="g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#f7fafd"/><stop offset="1" stop-color="#d6e0ea"/></linearGradient><radialGradient id="q" cx=".25" cy=".45" r=".6"><stop offset="0" stop-color="{c}" stop-opacity=".20"/><stop offset="1" stop-color="{c}" stop-opacity="0"/></radialGradient></defs><rect width="{w}" height="{h}" fill="url(#g)"/><rect width="{w}" height="{h}" fill="url(#q)"/>'
    return f'<defs><radialGradient id="q" cx=".26" cy=".45" r=".62"><stop offset="0" stop-color="{d}"/><stop offset=".55" stop-color="{d}" stop-opacity=".28"/><stop offset="1" stop-color="{d}" stop-opacity="0"/></radialGradient></defs><rect width="{w}" height="{h}" fill="#05070b"/><rect width="{w}" height="{h}" fill="url(#q)"/>'
def waves(c,o):
    s=''
    for i in range(12):
        pts=' '.join(f'{x},{650-i*2-((90+i*9)*math.exp(-((x-820-i*10)/260)**2)+18*math.sin(x/190+i*.13)):.1f}' for x in range(60,1230,15)); s+=f'<polyline points="{pts}" fill="none" stroke="{c}" stroke-width="1.2" opacity="{o*(1-i/16):.3f}"/>'
    return s
for k,(c,d) in P.items():
    for day in (0,1):
        s=back(k,day)+waves(('#5b7088' if day else c),.34)
        s+=f'<ellipse cx="1522" cy="612" rx="350" ry="{26 if day else 34}" fill="#000" opacity="{.20 if day else .55}"/>'
        if not day: s+=f'<defs><radialGradient id="h" cx=".5" cy=".5" r=".5"><stop offset="0" stop-color="{c}" stop-opacity=".22"/><stop offset="1" stop-color="{c}" stop-opacity="0"/></radialGradient></defs><ellipse cx="1522" cy="340" rx="470" ry="330" fill="url(#h)"/>'
        s+=f'<g transform="translate(1192 84)">{car(c,day)}</g>'
        r(s,M+f'front_{k}{"_day" if day else ""}.jpg',1920,720,True)
        b=back(k,day)+(f'<defs><radialGradient id="q2" cx=".85" cy=".7" r=".5"><stop offset="0" stop-color="{c}" stop-opacity=".12"/><stop offset="1" stop-color="{c}" stop-opacity="0"/></radialGradient></defs><rect width="1920" height="720" fill="url(#q2)"/>')
        r(b,M+f'bkg_{k}{"_day" if day else ""}.jpg',1920,720,True)
    for n in (1,2):
        r(f'''<clipPath id="c"><rect width="554" height="96" rx="18"/></clipPath><g clip-path="url(#c)">{back(k,0,554,96)}<g transform="translate(236 -96) scale(.44)">{car(c,0)}</g></g>
         <text x="18" y="25" font-family="{FONT}" font-weight="700" font-size="14" fill="{c}">MQ4 HYBRID</text><text x="18" y="60" font-family="{FONT}" font-weight="700" font-size="22" fill="#fff">쏘렌토 하이브리드</text><text x="18" y="83" font-family="{FONT}" font-weight="700" font-size="13" fill="#e8edf3">차량 제어 {n}</text>''',M+f'banner{"" if n==1 else "2"}_{k}.png',554,96)
    r(f'<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#0d1119"/><stop offset="1" stop-color="{d}"/></linearGradient></defs><rect width="414" height="414" rx="46" fill="url(#g)"/><g fill="none" stroke="#fff" stroke-width="17"><circle cx="146" cy="284" r="28"/><circle cx="262" cy="262" r="28"/><path d="M174 284 V146 L290 122 V262" stroke-linejoin="round"/></g>',M+f'art_{k}.png',414,414)
    # 이퀄라이저: 24장, 처음과 끝이 이어지게
    rnd=random.Random(7); q=[(rnd.randint(1,3),rnd.random()*6.283,rnd.randint(2,5),rnd.random()*6.283,.35+.65*rnd.random()) for _ in range(30)]
    D=A+f'/packs/mq4/anim/eq_{k}/'
    for f in range(24):
        t=f/24*6.283; s=''
        for i,(a,b,e,g,m) in enumerate(q):
            hh=10+62*m*(.5+.3*math.sin(a*t+b)+.2*math.sin(e*t+g)); s+=f'<rect x="{i*17.2+1:.1f}" y="{79-hh:.1f}" width="11" height="{hh:.1f}" rx="4" fill="{c}" opacity="{.65+.35*hh/72:.2f}"/>'
        r(s,D+f'eq_{f:02d}.png',512,80)
r(f'<path d="{BODY}" fill="#fff"/>{mir(chr(102)+"ill=%s#fff%s"%(chr(34),chr(34)))}',A+'/km/front_car.png',660,540)
r('<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#0d1119"/><stop offset="1" stop-color="#2c4a78"/></linearGradient></defs><rect width="336" height="336" fill="url(#g)"/><g fill="none" stroke="#fff" stroke-width="13" stroke-linecap="round"><rect x="138" y="84" width="60" height="108" rx="30"/><path d="M110 164 a58 58 0 0 0 116 0 M168 222 v32 M134 254 h68"/></g>',M+'radio_none.png',336,336)
# 위에서 본 차
hd=''.join(f'<rect x="{x}" y="{y}" width="{w}" height="86" rx="9" fill="#090b0e"/>' for x,w in((30,16),(304,16)) for y in(112,500))
tw='<path d="M54 236 C70 252 74 300 74 340 L74 566 C74 588 66 604 56 612 Z" fill="#10151b"/><path d="M52 210 C40 206 24 212 21 226 C20 236 30 240 50 238 Z" fill="#2a3038"/><path d="M58 40 C70 28 92 24 112 26 L104 40 C88 42 72 48 62 60 Z" fill="#dfe8f2"/><path d="M58 658 L92 670 L92 662 L60 646 Z" fill="#c8323c"/><path d="M86 330 V600" stroke="#8d97a4" stroke-width="4" stroke-linecap="round"/>'
r(f'''<defs><linearGradient id="b" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#14181d"/><stop offset=".18" stop-color="#3a424d"/><stop offset=".5" stop-color="#2a3038"/><stop offset=".82" stop-color="#3a424d"/><stop offset="1" stop-color="#14181d"/></linearGradient><linearGradient id="w" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#42525f"/><stop offset="1" stop-color="#1a232b"/></linearGradient></defs>
 {hd}<path d="M92 24 C140 14 210 14 258 24 C292 34 306 66 308 110 C312 220 312 470 306 610 C304 650 290 668 254 674 C210 681 140 681 96 674 C60 668 46 650 44 610 C38 470 38 220 42 110 C44 66 58 34 92 24 Z" fill="url(#b)" stroke="#59636f" stroke-width="1.5"/>
 <path d="M104 52 C120 100 122 150 116 196 M246 52 C230 100 228 150 234 196" fill="none" stroke="#0e1115" stroke-width="2.5"/>
 <path d="M62 222 C120 196 230 196 288 222 L268 314 C220 300 130 300 82 314 Z" fill="url(#w)"/><rect x="98" y="336" width="154" height="248" rx="12" fill="#0c1015"/><path d="M98 440 H252" stroke="#232a32" stroke-width="3"/>
 <path d="M80 608 C130 620 220 620 270 608 L280 646 C220 660 130 660 70 646 Z" fill="url(#w)"/>{tw}<g transform="translate(350 0) scale(-1 1)">{tw}</g>''',A+'/km/car_top.png',350,695)
# 시계
def pol(a,q): a=math.radians(a-90); return 277+q*math.cos(a),277+q*math.sin(a)
s='''<defs><linearGradient id="r" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#f4f6f8"/><stop offset=".45" stop-color="#7c848e"/><stop offset=".6" stop-color="#d4d9df"/><stop offset="1" stop-color="#596069"/></linearGradient><radialGradient id="f"><stop offset="0" stop-color="#20252c"/><stop offset=".7" stop-color="#12151a"/><stop offset="1" stop-color="#07090b"/></radialGradient></defs>
<circle cx="277" cy="282" r="258" fill="#000" opacity=".35"/><circle cx="277" cy="277" r="256" fill="url(#r)"/><circle cx="277" cy="277" r="243" fill="url(#f)"/><circle cx="277" cy="277" r="134" fill="none" stroke="#39414b" stroke-width="2"/>'''
for i in range(60):
    q=i%5==0; a,b=pol(i*6,232),pol(i*6,214 if q else 222); s+=f'<line x1="{a[0]:.1f}" y1="{a[1]:.1f}" x2="{b[0]:.1f}" y2="{b[1]:.1f}" stroke="{"#ff5a4d" if i%15==0 else "#cfd5dc"}" stroke-width="{6 if q else 2}"/>'
for i in range(12):
    if i%3: a,b=pol(i*30,200),pol(i*30,158); s+=f'<line x1="{a[0]:.1f}" y1="{a[1]:.1f}" x2="{b[0]:.1f}" y2="{b[1]:.1f}" stroke="#dfe4ea" stroke-width="7" stroke-linecap="round"/>'
for n,a in((12,0),(3,90),(6,180),(9,270)): x,y=pol(a,176); s+=f'<text x="{x:.0f}" y="{y+21:.0f}" font-family="{FONT}" font-weight="700" font-size="58" text-anchor="middle" fill="#eef1f5">{n}</text>'
r(s,M+'clock_dial.png',554,554)
r('<defs><linearGradient id="g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".22"/><stop offset="1" stop-color="#fff" stop-opacity=".02"/></linearGradient></defs><path d="M37 277 A240 240 0 0 1 517 277 C440 210 114 210 37 277 Z" fill="url(#g)"/>',M+'clock_glass.png',554,554)
from PIL import Image,ImageFilter; import numpy as np
g=np.random.default_rng(3).normal(0,1,(555,590)); n=np.array(Image.fromarray(((g-g.min())/(g.max()-g.min())*255).astype('uint8')).filter(ImageFilter.GaussianBlur(1.6))).astype(float); n=(n-n.mean())/n.std()
Image.fromarray(np.clip(np.stack([22+n*3.2,24+n*3.2,28+n*3.4],-1),0,255).astype('uint8')).save(M+'clock_leather.jpg',quality=90)
