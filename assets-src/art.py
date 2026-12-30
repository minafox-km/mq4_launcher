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
# 차: 660x540. 지붕, 앞유리 아래, 보닛 앞, 번호판 위, 범퍼, 거울의 자리는 눈이 쌓이는 자리(java/SkyScene.java)와 맞춘 것이라 옮기면 눈이 떠 보인다
BODY='M36 205 C24 226 13 246 12 292 L10 470 Q10 522 38 524 L98 524 Q112 524 114 506 L546 506 Q548 524 562 524 L622 524 Q650 522 650 470 L648 292 C647 246 636 226 624 205 C614 184 600 164 576 146 C556 100 532 52 511 30 Q500 12 470 11 L190 11 Q160 12 149 30 C128 52 104 100 84 146 C60 164 46 184 36 205 Z'
MIR='M19 126 Q22 113 34 111 Q50 107 64 108 Q72 110 74 126 L82 150 L60 149 Q28 148 21 138 Z'
def mir(o): return f'<path d="{MIR}" {o}/><g transform="translate(667 0) scale(-1 1)"><path d="{MIR}" {o}/></g>'
def car(c,day):
    hi='#8b95a3' if day else '#5d6673'
    half=f"""<path d="M34 222 Q60 220 92 226 L158 238 L182 266 L66 260 Q34 250 34 222 Z" fill="#0c0f13"/><path d="M46 230 Q70 229 96 234 L150 243 L166 258 L74 252 Q48 246 46 230 Z" fill="url(#l)"/>
     <path d="M34 384 L128 390 L120 412 L40 406 Z" fill="#0c0f13"/><path d="M46 392 L110 396 L106 403 L48 400 Z" fill="{c}" opacity=".85"/>
     <path d="M150 34 C130 60 108 104 94 144 L108 141 C122 104 142 66 162 40 Z" fill="#0b0e12" opacity=".6"/>
     <path d="M128 160 C168 172 196 192 206 216" fill="none" stroke="{hi}" stroke-width="2" opacity=".6"/>"""
    g=''.join(f'<rect x="{200+i*3.4:.1f}" y="{252+i*18}" width="{260-i*6.8:.1f}" height="7" rx="3.5" fill="#2b323b"/>' for i in range(4))
    return f"""<defs><linearGradient id="b" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#505965"/><stop offset=".3" stop-color="#434b56"/><stop offset=".46" stop-color="#2c323a"/><stop offset=".8" stop-color="#1b1f25"/><stop offset="1" stop-color="#0e1115"/></linearGradient>
     <linearGradient id="w" x1="0" y1="0" x2=".5" y2="1"><stop offset="0" stop-color="#2d3742"/><stop offset=".5" stop-color="#11161c"/><stop offset="1" stop-color="#080b0f"/></linearGradient>
     <linearGradient id="k" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#58616d"/><stop offset="1" stop-color="#3a424c"/></linearGradient>
     <linearGradient id="l" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="{c}"/></linearGradient></defs>
     {mir('fill="#252b33"')}<path d="{BODY}" fill="url(#b)"/>
     <path d="M178 26 L482 26 Q498 28 506 44 C524 72 544 106 556 134 C480 126 180 126 104 134 C116 106 136 72 154 44 Q162 28 178 26 Z" fill="url(#w)"/>
     <path d="M214 27 L306 27 L226 128 Q170 129 122 132 C134 106 160 58 176 38 Q190 28 214 27 Z" fill="#fff" opacity=".05"/>
     <path d="M84 146 C180 134 480 134 576 146 C600 164 614 184 622 203 C560 214 460 226 393 226 L267 226 C200 226 100 214 38 203 C46 184 60 164 84 146 Z" fill="url(#k)"/>
     <path d="M38 204 C100 215 200 227 267 227 L393 227 C460 227 560 215 622 204" fill="none" stroke="#0a0d10" stroke-width="2.5" opacity=".8"/>
     {half}<g transform="translate(660 0) scale(-1 1)">{half}</g>
     <path d="M184 240 L476 240 L456 334 L204 334 Z" fill="#0c0f13"/>{g}<rect x="172" y="234" width="316" height="5" rx="2.5" fill="{c}" opacity=".9"/>
     <rect x="235" y="341" width="190" height="32" rx="5" fill="#cfd6de"/><text x="330" y="364" font-family="{FONT}" font-weight="700" font-size="21" text-anchor="middle" fill="#2a3038">MQ4</text>
     <path d="M178 386 L482 386 L466 420 L194 420 Z" fill="#0a0d10"/><path d="M21 427 Q60 434 113 436 L548 436 Q600 434 638 425 L636 436 Q600 446 548 447 L113 447 Q60 446 23 438 Z" fill="{hi}" opacity=".75"/>
     <path d="M150 462 L510 462 L496 494 L164 494 Z" fill="#0a0d10" opacity=".8"/>"""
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
        r(f'''<clipPath id="c"><rect width="554" height="96" rx="18"/></clipPath><g clip-path="url(#c)">{back(k,0,554,96)}<g transform="translate(236 -86) scale(.44)">{car(c,0)}</g></g>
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
# 사이드 패널 그림과 앱 아이콘: python3 art.py <홈런처 assets 폴더> <사이드 패널 assets/km 폴더> <사이드 꾸러미 files 폴더> <OBD 꾸러미 files 폴더>
if len(sys.argv)>4:
    import shutil
    S,F1,F2=sys.argv[2:5]; [os.makedirs(x,exist_ok=True) for x in (S,F1,F2)]
    c=P['teal'][0]
    r(f'{back("teal",0,608,106)}<g transform="translate(262 -94) scale(.48)">{car(c,0)}</g>',S+'/banner.png',608,106)
    for day in (0,1): r(back('teal',day,640,720),S+f'/side_bkg{"_day" if day else ""}.jpg',640,720,True)
    for a,b in (('clock_dial.png',)*2,('clock_glass.png',)*2,('clock_leather.jpg',)*2,('radio_none.png',)*2,('art_teal.png','art_none.png')): shutil.copy(M+a,f'{S}/{b}')
    box='<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#1b2430"/><stop offset="1" stop-color="{}"/></linearGradient></defs><rect width="192" height="192" rx="42" fill="url(#g)"/>'
    r(box.format('#0c5a50')+'<rect x="30" y="50" width="132" height="92" rx="12" fill="none" stroke="#fff" stroke-width="9"/><rect x="104" y="58" width="50" height="76" rx="6" fill="#2fd0b4"/>',F1+'/icon.png',192,192)
    r(box.format('#16357e')+'<path d="M38 70 H154 L142 128 H50 Z" fill="none" stroke="#fff" stroke-width="9" stroke-linejoin="round"/>'+''.join(f'<circle cx="{x}" cy="{y}" r="5.5" fill="#4f8dff"/>' for y,n,o in((88,5,60),(110,5,60)) for x in range(o,o+18*n,18)),F2+'/icon.png',192,192)
