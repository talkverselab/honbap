# -*- coding: utf-8 -*-
"""앱 화면(UX/UI)에 들어갈 그림을 새 2D 스타일 I로 Grok 에 요청(2026-12-10, 사용자 "UX UI 에 들어갈 그림들도 요청, 학습에도 씀").
  /usr/bin/python3 tools/ux_gen.py   # 캐릭터·음식 작업이 끝난 뒤 시작, 없는 것만, LIMIT 면 멈춤. 결과 design/grok/ux/<id>.jpg + scenes.json
시작할 때 어긋난 캐릭터 시트(05 얼굴·07 전신)를 지우고 cast_gen 으로 다시 받는다."""
import json, os, subprocess, sys, time
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/grok/ux')
CHAT = 'b1995029-5959-4e4b-82ad-3859b7f903f8'
BASE = '스타일 I(G 스타일에 아케인 느낌 한 단계 더: 거친 붓 자국 손그림 질감·칼로 자른 듯 각진 색면·한쪽 주황 림 라이트와 반대쪽 청보라 그림자·군데군데 거친 잉크 윤곽선·흰 바탕), 글자·숫자 없음, 털·옷은 깨끗하고 단정하게, 특정 작품 캐릭터 따라 하지 말 것.'
# (id, 비율, 쓰이는 화면, 나오는 캐릭터 id, 장면)
SCENES = [
 ('u01', '16:9', '온보딩', ['12'], '가게 문을 활짝 열고 손 흔들어 맞이한다. 뒤로 1인 카운터석이 보인다'),
 ('u02', '16:9', '역할 선택(손님/사장님)', ['02', '12'], '왼쪽에 손님(백팩 멘 아기 고양이), 오른쪽에 주황 앞치마 두른 사장님(하얀 고양이)이 마주 보고 인사'),
 ('u03', '1:1', '찾기 빈 목록', ['12'], '돋보기로 텅 빈 종이 지도를 들여다보며 고개를 갸웃'),
 ('u04', '1:1', '위치 권한 안내', ['12'], '큰 주황 지도 핀을 두 손으로 들고 자기 발밑을 가리킨다'),
 ('u05', '1:1', '평가 유도', ['12'], '한 손에 숟가락, 다른 손으로 엄지를 들어 보이며 물어보는 표정'),
 ('u06', '16:9', 'AI 추천 머리', ['12'], '턱을 괴고 고민, 머리 위에 음식 여러 접시가 둥둥 떠 있다'),
 ('u07', '1:1', '내 기록장 카드', ['12'], '작은 수첩에 발바닥 도장을 꾹 찍는다'),
 ('u08', '1:1', '단골 지도 빈 화면', ['12'], '빈 지도 위에 작은 주황 깃발을 꽂으려 한다'),
 ('u09', '1:1', '사장님 탭', ['12'], '주황 앞치마를 두르고 작은 가게 문 앞에서 팔 벌려 환영'),
 ('u10', '1:1', '로딩', ['12'], '큰 냄비를 국자로 젓고 있다, 김이 모락모락'),
 ('u11', '1:1', '오류·연결 끊김', ['12'], '그릇을 엎질러 당황, 미안한 얼굴'),
 ('u12', '1:1', '검색 결과 없음', ['10'], '빈 접시를 내려다보며 못마땅하게 째려본다'),
 ('u13', '1:1', '방문 감지 "다녀오셨어요?"', ['06'], '배불러서 배를 두드리며 가게를 나선다'),
 ('u14', '1:1', '배지: 혼밥 입문(5건)', ['02'], '작은 메달을 목에 걸고 수줍게 웃는다'),
 ('u15', '1:1', '배지: 혼밥 단골(20건)', ['07'], '단골 도장판을 들고 뿌듯한 얼굴'),
 ('u16', '1:1', '배지: 혼밥 고수(50건)', ['10'], '작은 왕관을 쓰고 팔짱, 마지못해 흐뭇'),
 ('u17', '1:1', '포인트', ['05'], '고양이 저금통에 동전을 넣는다'),
 ('u18', '16:9', '사장님 등록(서류 사진 찍기)', ['12'], '앞치마를 두른 채 탁자 위 서류 한 장을 휴대폰으로 찍는다(서류 글자는 안 보이게)'),
 ('u19', '1:1', '등록 승인 완료', ['12'], '색종이 가루가 날리는 가운데 두 팔 들고 기뻐한다'),
 ('u20', '1:1', '스폰서 결제', ['04'], '카드를 결제 단말기에 대는 손, 자신만만한 얼굴'),
 ('u21', '1:1', '결제 완료', ['12'], '영수증 대신 큰 체크 표시 팻말을 들고 웃는다'),
 ('u22', '1:1', '신고', ['08'], '한 손을 들고 조심스레 알려 주는 모습'),
 ('u23', '1:1', '길찾기', ['09'], '지도를 펴 들고 한쪽을 가리키며 걸어간다'),
 ('u24', '1:1', '언어 선택', ['09', '12'], '여행자 고양이와 하얀 고양이가 서로 손 흔들며 인사, 빈 말풍선 두 개'),
 ('u25', '16:9', '대표 그림: 혼밥', ['01', '03', '06', '11'], '긴 카운터석에 나란히 앉아 각자 자기 밥을 편하게 먹는다, 서로 간섭 없이 평화롭다'),
 ('u26', '16:9', '대표 그림: 혼술', ['03', '07'], '작은 바 자리에서 한 칸 띄어 앉아 각자 와인잔·소주잔을 기울인다'),
 ('u27', '1:1', '이달의 혼밥 카드', ['12'], '달력 한 장과 깨끗이 비운 그릇 탑 옆에서 브이'),
 ('u28', '1:1', '공지·업데이트', ['12'], '작은 확성기를 들고 알린다'),
 ('u29', '1:1', '사장님 로그인', ['12'], '큰 열쇠를 들고 가게 문 자물쇠를 연다'),
 ('u30', '1:1', '혼밥 인증 가게', ['12'], '가게 유리문에 동그란 주황 스티커를 붙인다'),
]

def others():
    r = subprocess.run("ps -eo command | grep -E '[t]ools/(grok_req|cast_gen|food_gen)\\.py' | grep -v '^sh ' | wc -l", shell=True, capture_output=True, text=True)
    return int(r.stdout.strip() or 0)

def main():
    os.makedirs(OUT, exist_ok=True)
    cast = {c['id']: c for c in json.load(open(os.path.join(ROOT, 'tools/cast.json'), encoding='utf-8'))}
    json.dump([{'id': s[0], 'ratio': s[1], 'screen': s[2], 'cast': s[3], 'scene': s[4]} for s in SCENES],
              open(os.path.join(OUT, 'scenes.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    while others():
        time.sleep(10)
    redo = [k for k in () if not os.path.exists(os.path.join(OUT, '.redo_' + k))]
    for k in redo:
        f = os.path.join(ROOT, 'design/grok/cast', k + '.jpg')
        if os.path.exists(f):
            os.rename(f, f[:-4] + '_old.jpg')
        open(os.path.join(OUT, '.redo_' + k), 'w').close()
    if redo:
        subprocess.run(['/usr/bin/python3', 'tools/cast_gen.py', '05', '07'], cwd=ROOT)
    for sid, ratio, screen, ids, scene in SCENES:
        dst = os.path.join(OUT, sid + '.jpg')
        if os.path.exists(dst):
            continue
        who = ' / '.join(f"{cast[i]['role']} = {cast[i]['cat']}, 눈 {cast[i]['eyes']}, 차림 {cast[i]['wear']}" for i in ids)
        text = f"앱 화면 그림({screen}), 비율 {ratio}. 등장: {who}.\n장면: {scene}. 그림 한 장만, 인물은 가운데에 크게, 가장자리 여백. {BASE}"
        rq = dst[:-4] + '.md'
        open(rq, 'w', encoding='utf-8').write(text)
        time.sleep(int(os.environ.get('GROK_GAP', '120')))  # 천천히 요청(사용자 2026-12-10)
        r = subprocess.run(['/usr/bin/python3', 'tools/grok_req.py', rq, dst, '/Users/talkverse/honbap/design/grok/c2d/c2d_i.jpg', '--chat', CHAT, '--wait', '180'], cwd=ROOT, env=dict(os.environ, GROK_CDP_PORT='9251'), capture_output=True, text=True)
        print(sid, 'exit', r.returncode, (r.stdout.strip().splitlines() or [''])[-1], flush=True)
        if r.returncode == 3:
            print('LIMIT — 멈춤'); return 3
    print('끝'); return 0

if __name__ == '__main__':
    sys.exit(main())
