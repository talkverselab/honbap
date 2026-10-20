#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""design/coldstart.json → talkverse.uk/honbap/coldstart/ 정적 페이지(링크 없음, 주소로만).
  python3 tools/coldstart_page.py ~/talkverse-uk/public/honbap/coldstart/index.html
"""
import datetime, html, json, os, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
d = json.load(open(os.path.join(ROOT, 'design', 'coldstart.json'), encoding='utf-8'))
_bp = os.path.join(ROOT, 'design', 'coldstart_blog.json')
BLOG = json.load(open(_bp, encoding='utf-8')) if os.path.exists(_bp) else {}


def blog(sgg, dong):
    v = BLOG.get(f'{sgg}|{dong}')
    return (num(v['honbap']), num(v['honsul'])) if v else ('-', '-')
out = sys.argv[1]
os.makedirs(os.path.dirname(out), exist_ok=True)
E = html.escape
today = datetime.date.today().isoformat()


def table(headers, rows):
    h = ''.join(f'<th>{E(x)}</th>' for x in headers)
    b = ''.join('<tr>' + ''.join(f'<td>{c}</td>' for c in r) + '</tr>' for r in rows)
    return f'<div class="tw"><table><thead><tr>{h}</tr></thead><tbody>{b}</tbody></table></div>'


def num(v):
    return f'{v:,}'


short = lambda s: s[:2]  # 시도 약칭

# 부산 행정동 — 상권 성격 주석
BUSAN_NOTE = {
    '부전2동': '서면. 밀도 1위지만 직장인·단체·유흥 비중이 커서 혼밥 전환율은 대학가보다 낮음',
    '기장읍': '신도시+관광. 주말 가족·관광객 중심', '정관읍': '신도시. 가족 단위', '명지1동': '신도시. 가족 단위',
    '대연3동': '경성대·부경대. 원룸촌·젊은 1인 가구, 저녁 혼술 수요', '민락동': '광안리. 관광·횟집·술집', '중1동': '해운대. 관광',
    '부전1동': '서면 북쪽', '전포1동': '전포 카페거리. 20~30대', '괘법동': '사상 터미널·공단. 직장인 혼밥',
    '장전2동': '부산대 정문. 대학·중앙도서관·원룸촌, 국밥·백반·분식이 촘촘', '하단2동': '동아대·하단역. 대학가',
    '부평동': '남포동·국제시장. 관광·노년층', '명륜동': '동래. 주거+학원가', '연산5동': '연산역. 직장인·주거',
}

sec = []
sec.append(f"""
<h2>1. 결론 — 어디서 시작할까</h2>
<ol class="big">
<li><b>부산 1차: 금정구 장전2동(부산대 정문)</b> — 1인 친화 업종 {num(next(x['raw'] for x in d['busan_dong'] if x['dong']=='장전2동'))}곳(가중 {num(next(x['weighted'] for x in d['busan_dong'] if x['dong']=='장전2동'))}).
  대학·중앙도서관·원룸촌이 한 블록 안에 있고 국밥·백반·분식·돈가스가 촘촘하다. 사장님이 1인 손님에 이미 익숙해 인증 설득이 쉽고, 손님 쪽 다운로드도 대학가가 가장 빠르다.</li>
<li><b>부산 2차: 남구 대연3동(경성대·부경대)</b> — {num(next(x['raw'] for x in d['busan_dong'] if x['dong']=='대연3동'))}곳(가중 {num(next(x['weighted'] for x in d['busan_dong'] if x['dong']=='대연3동'))}). 장전2동보다 가게 수가 많고 저녁 혼술(술집·이자카야) 수요가 크다. 두 곳은 지하철 1호선·2호선으로 이어져 하루에 둘 다 돌 수 있다.</li>
<li><b>부산 3차: 사하구 하단2동(동아대)</b> → <b>부전2동(서면)</b>은 가게는 가장 많지만 단체·유흥 비중이 커서 인증 가게가 충분히 쌓인 뒤 광고 중심으로.</li>
</ol>
<h3>전국 순서(제안)</h3>
<table class="plain"><tbody>
<tr><td>①</td><td><b>부산</b></td><td>장전2동 → 대연3동 → 하단2동 → 서면·전포. 사용자가 직접 영업. 기장 문의가 많으면 계속 직접, 아니면 ②부터 파트타임.</td></tr>
<tr><td>②</td><td><b>서울</b></td><td>마포구 서교동(홍대, 대학가 지수 전국 1위 {num(d['univ'][0]['weighted'])}) → 서대문구 신촌동(연세대·이대) → 광진구 화양동(건대) → 관악구(신림·서울대, 1인 가구 비율 전국 최상위) → 강남구 역삼1동(전국 행정동 1위, 직장인 혼밥).</td></tr>
<tr><td>③</td><td><b>대전</b></td><td>유성구 온천1·2동(충남대·카이스트·궁동) — 대학가 지수 3·4위. 대전 서구는 시군구 전국 10위.</td></tr>
<tr><td>④</td><td><b>대구</b></td><td>달서구 신당동(계명대, 시군구 12위) → 북구 대현동(경북대).</td></tr>
<tr><td>⑤</td><td><b>울산·경남</b></td><td>울산 남구 무거동(울산대)·삼산동(전국 행정동 5위), 김해시(시군구 5위), 진주 가호동(경상국립대).</td></tr>
<tr><td>⑥</td><td><b>경기</b></td><td>평택시(시군구 3위, 공단·주한미군 1인 수요)·수원 원천동(아주대)·화성 향남읍.</td></tr>
<tr><td>⑦</td><td><b>제주</b></td><td>제주시(시군구 전국 1위, 연동·이도2동) — 관광 혼밥·혼술. 영업은 현지 파트타임.</td></tr>
<tr><td>⑧</td><td><b>광주·전북·충북·강원</b></td><td>전남대 용봉동, 전북대 덕진동, 충북대, 강원대·원주시(시군구 11위).</td></tr>
</tbody></table>
""")

sec.append('<h2>2. 부산 행정동 Top 25</h2><p class="note">가중 = 업종 가중치 합(국밥 1.0, 백반 0.9, 분식·면·돈가스 0.85~0.9, 중식 0.7 … 치킨 0.4, 피자 0.3; 이름에 국밥·혼밥 등이 있으면 가산). 원수 = 가게 수.</p>' +
           table(['순위', '구', '행정동', '가중', '원수', '블로그 혼밥', '블로그 혼술', '많은 업종', '상권 성격'],
                 [[i + 1, E(x['sigungu']), f"<b>{E(x['dong'])}</b>" if x['dong'] in ('장전2동', '대연3동', '하단2동') else E(x['dong']), num(x['weighted']), num(x['raw']),
                   *blog(x['sigungu'], x['dong']), E(' · '.join(x['top_cats'])), E(BUSAN_NOTE.get(x['dong'], ''))] for i, x in enumerate(d['busan_dong'])]))

sec.append('<h2>3. 대학가 지수 — 캠퍼스가 있는 행정동의 1인 친화 업종</h2><p class="note">캠퍼스 정문이 속한 행정동 하나만 센 값. 실제 상권이 옆 동에 걸친 곳(서울대 대학동↔신림동, 경북대 대현동↔산격동)은 낮게 나온다.</p>' +
           table(['순위', '대학', '지역', '행정동', '가중', '원수', '블로그 혼밥', '블로그 혼술', '시군구 전국순위'],
                 [[i + 1, E(x['univ']), E(short(x['sido']) + ' ' + x['sigungu']), E(x['dong']), num(x['weighted']), num(x['raw']), *blog(x['sigungu'], x['dong']), x['sgg_rank'] or '-'] for i, x in enumerate(d['univ'])]))

sec.append('<h2>4. 전국 시군구 Top 40</h2>' +
           table(['순위', '시도', '시군구', '가중', '원수', '많은 업종'],
                 [[x['rank'], E(short(x['sido'])), E(x['sigungu']), num(x['weighted']), num(x['raw']), E(' · '.join(x['top_cats']))] for x in d['sigungu']]))

sec.append('<h2>5. 전국 행정동 Top 30</h2>' +
           table(['순위', '시도', '시군구', '행정동', '가중', '원수', '블로그 혼밥', '블로그 혼술'],
                 [[i + 1, E(short(x['sido'])), E(x['sigungu']), E(x['dong']), num(x['weighted']), num(x['raw']), *blog(x['sigungu'], x['dong'])] for i, x in enumerate(d['dong_national'])]))

sec.append('<h2>6. 시도별</h2>' +
           table(['순위', '시도', '가중', '원수'], [[i + 1, E(x['sido']), num(x['weighted']), num(x['raw'])] for i, x in enumerate(d['sido'])]))

sec.append('<h2>7. 장전2동 1차 방문 리스트(상위 40)</h2><p class="note">우선순위 = 업종 가중 + 이름 가산. 전체 리스트와 진행 상태는 DB(honbap_leads)에서 관리.</p>' +
           table(['#', '상호', '업종', '주소', '가중'], [[i + 1, E(x['name']), E(x['cat']), E(x['addr']), x['w']] for i, x in enumerate(d['jangjeon_top'])]))

body = '\n'.join(sec)
page = f"""<!doctype html>
<html lang="ko"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex,nofollow"><title>혼술혼밥 콜드스타트 지역 분석</title>
<style>
:root{{--ink:#3d3936;--soft:#7a736e;--peach:#f7e6dd;--ivory:#fcf8f4;--apricot:#e8833a;--line:#e4dbd5}}
*{{box-sizing:border-box}}body{{margin:0;background:var(--ivory);color:var(--ink);font:15px/1.6 -apple-system,"Apple SD Gothic Neo","Noto Sans KR",sans-serif}}
main{{max-width:1040px;margin:0 auto;padding:24px 16px 64px}}h1{{font-size:24px;margin:0 0 4px}}h2{{font-size:19px;margin:36px 0 8px;padding-top:12px;border-top:1px solid var(--line)}}h3{{font-size:16px;margin:20px 0 6px}}
.meta{{color:var(--soft);font-size:13px}}.note{{color:var(--soft);font-size:13px;margin:0 0 8px}}
.tw{{overflow-x:auto;-webkit-overflow-scrolling:touch}}table{{border-collapse:collapse;width:100%;font-size:13.5px}}th,td{{padding:6px 8px;border-bottom:1px solid var(--line);text-align:left;vertical-align:top;white-space:nowrap}}td:last-child{{white-space:normal}}
th{{background:var(--peach);font-weight:600;position:sticky;top:0}}table.plain td{{white-space:normal;padding:8px}}table.plain td:first-child{{color:var(--apricot);font-weight:700}}
ol.big li{{margin:8px 0}}.box{{background:#fff;border:1px solid var(--line);border-radius:12px;padding:12px 16px;margin:12px 0}}
</style></head><body><main>
<h1>혼술혼밥 — 콜드스타트 지역 분석</h1>
<p class="meta">자료: 소상공인시장진흥공단 상가(상권)정보 API, {today} 수거, 1인 친화 업종 21종 {num(d['total_rows'])}곳. 혼술혼밥 내부 자료(비공개 주소).</p>
<div class="box"><b>어떻게 셌나</b> — 업종마다 "혼자 가기 자연스러운 정도"를 0~1 가중치로 두고(국/탕/찌개 1.0, 백반 0.9, 돈가스·면 0.9, 분식 0.85, 중국집 0.7, 경양식 0.6, 버거·샌드위치 0.6, 요리주점·생맥주 0.5, 초밥 0.5, 치킨 0.4, 피자 0.3, 카페 0), 상호에 국밥·해장국(+0.3), 혼밥·1인(+0.5), 돈가스·라멘(+0.2)이 들어가면 더했다. 그 합이 "가중", 가게 수가 "원수". "블로그 혼밥/혼술" = 네이버 블로그에서 "〈시군구〉 〈동〉 혼밥"·"… 혼술"로 검색된 글 수(관심도 지표, NAVER API Hub). 1인 가구 통계·유동 인구는 아직 안 넣었고(다음 단계: 통계청 1인 가구 비율, 지하철 승하차), 이미 지도에 자동 등록된 프랜차이즈·이자카야도 센 값이다.</div>
{body}
<p class="meta" style="margin-top:40px">생성 tools/coldstart_stats.py · coldstart_page.py (honbap)</p>
</main></body></html>"""
open(out, 'w', encoding='utf-8').write(page)
print('wrote', out, len(page), 'bytes')
