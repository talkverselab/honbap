#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""영업 리스트(honbap_leads) 만들기. 상가정보 수거본(data/sdsc/<날짜>/*.json)에서 1인 친화 업종을 뽑아
지역 밀도 순위 × 업종 가중으로 priority 를 매긴다. 자동 등록된 프랜차이즈·이자카야는 제외(이미 앱에 있음). 국밥·해장국집은 자동 '혼밥 OK' 지만 리스트에 남김(2026-10-31).

  ~/bin/od-run python3 -I tools/leads_build.py plan [시도]     # 집계만
  ~/bin/od-run python3 -I tools/leads_build.py push [시도]     # DB upsert (시도 지정하면 그 지역만)
  ~/bin/od-run python3 -I tools/leads_build.py next 부산광역시 금정구 [동] [n]   # 다음 영업 대상
"""
import collections, json, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sdsc_sync import latest_dir, load_json, rpc, plan as sdsc_plan  # noqa: E402

# 업종 가중(1인 손님이 자연스러운 정도). 0 = 대상 아님
WEIGHT = {
    'I20102': ('국/탕/찌개류', 1.0), 'I20101': ('백반/한정식', 0.9), 'I21007': ('김밥/만두/분식', 0.85),
    'I20105': ('국수/칼국수', 0.85), 'I20106': ('냉면/밀면', 0.8), 'I20302': ('일식 카레/돈가스/덮밥', 0.9),
    'I20303': ('일식 면 요리', 0.9), 'I20301': ('일식 회/초밥', 0.5), 'I20399': ('기타 일식', 0.6),
    'I20201': ('중국집', 0.7), 'I20202': ('마라탕/훠궈', 0.7), 'I20401': ('경양식', 0.6), 'I20402': ('파스타/스테이크', 0.4),
    'I21004': ('버거', 0.6), 'I21005': ('토스트/샌드위치/샐러드', 0.6), 'I21006': ('치킨', 0.4), 'I21003': ('피자', 0.3),
    'I20199': ('기타 한식', 0.6), 'I21104': ('요리 주점', 0.5), 'I21103': ('생맥주 전문', 0.5), 'I21201': ('카페', 0.0),
}
# 이름에 이 말이 있으면 가중 보정
NAME_BONUS = [(re.compile(r'국밥|돼지국밥|순대국|설렁탕|곰탕|해장국'), 0.3), (re.compile(r'혼밥|1인|혼자'), 0.5),
              (re.compile(r'돈까스|돈가스|라멘|라면|우동|소바'), 0.2), (re.compile(r'김밥|분식'), 0.1)]


def load(sido=None):
    d = latest_dir(); rows = []
    for code in WEIGHT:
        rows_ = load_json(os.path.join(d, code + '.json'))
        if rows_ is not None:
            for it in rows_:
                if sido and not (it.get('ctprvnNm') or '').startswith(sido[:2]):
                    continue
                it['_code'] = code; rows.append(it)
    return rows


def build(sido=None, verbose=True):
    rows = load(sido)
    # 자동 등록분(브랜드·이자카야) 제외. 국밥·해장국(auto=gukbap)은 앱에 '혼밥 OK' 로 보이지만 인증 유도 대상이라 남긴다.
    auto = {r['sdsc_id'] for r in sdsc_plan(verbose=False) if r.get('auto') != 'gukbap'}
    # 지역 밀도: 시군구별 대상 업종 가게 수 → 순위(전국 기준)
    allrows = load(None) if sido else rows
    sgg = collections.Counter((r.get('ctprvnNm'), r.get('signguNm')) for r in allrows if WEIGHT[r['_code']][1] > 0)
    rank = {k: i + 1 for i, (k, _) in enumerate(sgg.most_common())}
    dong = collections.Counter((r.get('ctprvnNm'), r.get('signguNm'), r.get('adongNm')) for r in allrows if WEIGHT[r['_code']][1] > 0)
    dmax = max(dong.values()) if dong else 1
    leads, seen = [], set()
    for r in rows:
        w = WEIGHT[r['_code']][1]
        sid = str(r.get('bizesId'))
        if w <= 0 or sid in auto or sid in seen or not r.get('lat'):
            continue
        seen.add(sid)
        name = (r.get('bizesNm') or '').strip()
        for rx, b in NAME_BONUS:
            if rx.search(name):
                w += b
        key = (r.get('ctprvnNm'), r.get('signguNm'))
        area = 1 - (rank.get(key, len(rank)) - 1) / max(1, len(rank))        # 0~1, 밀집 시군구일수록 1
        dens = dong[(key[0], key[1], r.get('adongNm'))] / dmax                 # 행정동 밀도 0~1
        pr = int(round(1000 * (0.5 * area + 0.3 * dens + 0.2 * min(1, w / 1.5))))
        leads.append(dict(sdsc_id=sid, name=name, category=r.get('indsSclsNm'), category_code=r['_code'],
                          address=r.get('rdnmAdr') or r.get('lnoAdr'), sido=r.get('ctprvnNm'), sigungu=r.get('signguNm'),
                          dong=r.get('adongNm'), lat=float(r['lat']), lng=float(r['lon']), priority=pr, area_rank=rank.get(key)))
    leads.sort(key=lambda x: -x['priority'])
    if verbose:
        c = collections.Counter(l['sido'] for l in leads)
        for k, n in c.most_common():
            print(f'{k:12s}{n:8d}')
        print('합계', len(leads))
        print('상위 10:', [(l['name'], l['sigungu'], l['dong'], l['priority']) for l in leads[:10]])
    return leads


if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'plan'
    if cmd == 'plan':
        build(sys.argv[2] if len(sys.argv) > 2 else None)
    elif cmd == 'push':
        leads = build(sys.argv[2] if len(sys.argv) > 2 else None, verbose=False)
        n = 0
        for i in range(0, len(leads), 1000):
            n += rpc('upsert_leads', leads[i:i + 1000]).get('upserted', 0)
            print('upsert', min(i + 1000, len(leads)), '/', len(leads), flush=True)
        print('완료', n)
    elif cmd == 'next':
        q = {'sido': sys.argv[2] if len(sys.argv) > 2 else None, 'sigungu': sys.argv[3] if len(sys.argv) > 3 else None,
             'dong': sys.argv[4] if len(sys.argv) > 4 else None, 'n': int(sys.argv[5]) if len(sys.argv) > 5 else 50}
        for l in rpc('next_leads', q):
            print(f"{l['priority']:5d} {l['name']:20s} {l['category']:12s} {l['dong']:8s} {l['address']}")
    elif cmd == 'stats':
        for t in rpc('lead_stats', [])[:30]:
            print(f"{t['sido'][:2]} {t['sigungu']:10s} {t['n']:6d} 완료 {t['done']:4d} 기장문의 {t['tax']}")
