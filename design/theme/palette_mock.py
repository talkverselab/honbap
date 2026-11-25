# -*- coding: utf-8 -*-
"""Grok 화면 톤 3안 + 지금(베이지) 비교 목업. /usr/bin/python3 design/theme/palette_mock.py"""
from PIL import Image, ImageDraw, ImageFont
F='/System/Library/Fonts/AppleSDGothicNeo.ttc'
def f(s,b=False): return ImageFont.truetype(F,s,index=6 if b else 0)
O='#E8833A'
P=[('지금 (베이지)',dict(bg='#FBF7F2',card='#F6EEE4',txt='#3A332C',sub='#8A7F73',line='#EADFD2')),
   ('1안 화이트 + 소프트 그레이 (Grok 추천)',dict(bg='#FFFFFF',card='#FAFAFA',txt='#1A1A1A',sub='#6B6B6B',line='#F0F0F0')),
   ('2안 소프트 스톤',dict(bg='#F7F5F2',card='#FFFFFF',txt='#2C2C2C',sub='#7A756E',line='#EDEBE7')),
   ('3안 쿨 오프화이트',dict(bg='#F5F6F8',card='#FFFFFF',txt='#1F2937',sub='#6B7280',line='#E5E7EB'))]
W,H=420,860
cat=Image.open('assets/character/eating.jpg').convert('RGB')
out=Image.new('RGB',(len(P)*(W+24)+24,H+90),'#9a9a9a')
for k,(name,c) in enumerate(P):
    im=Image.new('RGB',(W,H),c['bg']); d=ImageDraw.Draw(im)
    d.text((20,22),'혼술혼밥',font=f(30,True),fill=c['txt']); d.text((W-130,30),'우리 가게 등록',font=f(18),fill=O)
    d.rounded_rectangle((16,80,W-16,128),24,fill=c['card'],outline=c['line'],width=2); d.text((40,92),'가게·메뉴·지역·역 이름으로 찾기',font=f(18),fill=c['sub'])
    x=16
    for i,t in enumerate(['혼밥','혼술','한식','중식','일식']):
        w=int(d.textlength(t,font=f(17)))+36; sel=i==0
        d.rounded_rectangle((x,144,x+w,184),20,fill=O if sel else c['card'],outline=O if sel else c['line'],width=2)
        d.text((x+18,152),t,font=f(17),fill='#FFFFFF' if sel else c['txt']); x+=w+8
    y=204
    for nm,tag,addr in [('수라돼지국밥','혼밥 OK','백반/한정식 · 한식'),('장인해장국','혼밥 OK','국/탕/찌개류 · 75m'),('맥도날드','혼밥 OK','버거 · 120m')]:
        d.rounded_rectangle((16,y,W-16,y+110),16,fill=c['card'],outline=c['line'],width=2)
        d.text((34,y+16),nm,font=f(22,True),fill=c['txt']); tw=int(d.textlength(nm,font=f(22,True)))
        d.rounded_rectangle((44+tw,y+18,44+tw+84,y+46),8,fill='#FDEBDD'); d.text((54+tw,y+21),tag,font=f(15),fill=O)
        d.text((34,y+56),addr,font=f(17),fill=c['sub']); d.text((W-150,y+20),'평균 4.5 · 12명',font=f(16),fill=c['sub'])
        y+=124
    hero=cat.resize((W-32,int(cat.size[1]*(W-32)/cat.size[0])))
    top=int(hero.size[1]*0.30); hero=hero.crop((0,top,hero.size[0],top+150))
    im.paste(hero,(16,y+4)); y+=hero.size[1]+20
    d.rounded_rectangle((16,y,W-16,y+56),28,fill=O); d.text((W//2-95,y+14),'뭐 먹을지 모르겠어요',font=f(20,True),fill='#FFFFFF')
    d.rectangle((0,H-80,W,H),fill=c['bg']); d.line((0,H-80,W,H-80),fill=c['line'],width=2)
    for i,t in enumerate(['찾기','AI 추천','내 기록장']):
        cx=W*(i*2+1)//6; d.text((cx-int(d.textlength(t,font=f(17)))//2,H-48),t,font=f(17,i==0),fill=c['txt'] if i==0 else c['sub'])
    od=ImageDraw.Draw(out); X=24+k*(W+24)
    od.text((X,20),name,font=f(20,True),fill='#FFFFFF'); out.paste(im,(X,66))
    od.text((X,66+H+2),'',font=f(12))
out.save('design/theme/palette_compare.png'); print('ok')
