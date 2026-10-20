#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""콜드스타트 지역 분석: 상가정보 수거본에서 1인 친화 업종 가중 밀도를 시도·시군구·행정동·대학가별로 집계 → JSON.
  python3 tools/coldstart_stats.py > design/coldstart.json
"""
import collections, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from leads_build import WEIGHT, NAME_BONUS  # noqa: E402
from sdsc_sync import latest_dir  # noqa: E402

# 대학가(캠퍼스가 있는 행정동). 지수 = 그 동 + 이름이 같은 접두 동(예: 대연3동 ↔ 대연1·4·5·6동 합산 아님, 그 동만)
UNIV = [
    ('부산대', '부산광역시', '금정구', '장전2동'), ('경성대·부경대', '부산광역시', '남구', '대연3동'), ('동아대(승학)', '부산광역시', '사하구', '하단2동'),
    ('동의대', '부산광역시', '부산진구', '가야1동'), ('부산외대·동서대', '부산광역시', '금정구', '남산동'),
    ('서울대', '서울특별시', '관악구', '대학동'), ('홍익대', '서울특별시', '마포구', '서교동'), ('연세대·이대', '서울특별시', '서대문구', '신촌동'),
    ('고려대', '서울특별시', '성북구', '안암동'), ('건국대', '서울특별시', '광진구', '화양동'), ('한양대', '서울특별시', '성동구', '사근동'),
    ('중앙대', '서울특별시', '동작구', '흑석동'), ('경희대·외대', '서울특별시', '동대문구', '회기동'), ('성신여대', '서울특별시', '성북구', '동선동'),
    ('경북대', '대구광역시', '북구', '대현동'), ('계명대', '대구광역시', '달서구', '신당동'), ('영남대', '경상북도', '경산시', '동부동'),
    ('충남대', '대전광역시', '유성구', '온천1동'), ('카이스트·충남대(궁동)', '대전광역시', '유성구', '온천2동'), ('한밭대', '대전광역시', '유성구', '노은1동'),
    ('전남대', '광주광역시', '북구', '용봉동'), ('조선대', '광주광역시', '동구', '서남동'), ('전북대', '전북특별자치도', '전주시 덕진구', '덕진동'),
    ('충북대', '충청북도', '청주시 서원구', '성화개신죽림동'), ('강원대', '강원특별자치도', '춘천시', '효자2동'), ('경상국립대', '경상남도', '진주시', '가호동'),
    ('인하대', '인천광역시', '미추홀구', '용현1.4동'), ('아주대', '경기도', '수원시 영통구', '원천동'), ('성균관대(자연)', '경기도', '수원시 장안구', '율천동'),
    ('경희대(국제)', '경기도', '용인시 기흥구', '서농동'), ('한양대 에리카', '경기도', '안산시 상록구', '사동'), ('단국대(죽전)', '경기도', '용인시 수지구', '죽전2동'),
    ('제주대', '제주특별자치도', '제주시', '아라동'), ('울산대', '울산광역시', '남구', '무거동'), ('한림대', '강원특별자치도', '춘천시', '교동'),
]


def main():
    d = latest_dir()
    sido = collections.Counter(); sido_raw = collections.Counter()
    sgg = collections.Counter(); sgg_raw = collections.Counter(); sgg_cat = collections.defaultdict(collections.Counter)
    dong = collections.Counter(); dong_raw = collections.Counter()
    busan_dong = collections.Counter(); busan_dong_cat = collections.defaultdict(collections.Counter)
    jangjeon = []
    for code, (cname, w0) in WEIGHT.items():
        if w0 <= 0:
            continue
        p = os.path.join(d, code + '.json')
        if not os.path.exists(p):
            continue
        for it in json.load(open(p, encoding='utf-8')):
            s = it.get('ctprvnNm') or ''; g = it.get('signguNm') or ''; a = it.get('adongNm') or ''
            name = (it.get('bizesNm') or '').strip()
            w = w0
            for rx, b in NAME_BONUS:
                if rx.search(name):
                    w += b
            sido[s] += w; sido_raw[s] += 1
            sgg[(s, g)] += w; sgg_raw[(s, g)] += 1; sgg_cat[(s, g)][cname] += 1
            dong[(s, g, a)] += w; dong_raw[(s, g, a)] += 1
            if s.startswith('부산'):
                busan_dong[(g, a)] += w; busan_dong_cat[(g, a)][cname] += 1
                if g == '금정구' and a == '장전2동':
                    jangjeon.append((round(w, 2), name, cname, it.get('rdnmAdr') or it.get('lnoAdr') or ''))
    rank = {k: i + 1 for i, (k, _) in enumerate(sgg.most_common())}
    out = {
        'sido': [{'sido': k, 'weighted': round(v), 'raw': sido_raw[k]} for k, v in sido.most_common()],
        'sigungu': [{'sido': k[0], 'sigungu': k[1], 'weighted': round(v), 'raw': sgg_raw[k], 'rank': rank[k],
                     'top_cats': [f'{c} {n}' for c, n in sgg_cat[k].most_common(3)]} for k, v in sgg.most_common(40)],
        'busan_dong': [{'sigungu': k[0], 'dong': k[1], 'weighted': round(v), 'raw': busan_dong[k] and dong_raw[('부산광역시', k[0], k[1])],
                        'top_cats': [f'{c} {n}' for c, n in busan_dong_cat[k].most_common(3)]} for k, v in busan_dong.most_common(25)],
        'dong_national': [{'sido': k[0], 'sigungu': k[1], 'dong': k[2], 'weighted': round(v), 'raw': dong_raw[k]} for k, v in dong.most_common(30)],
        'univ': sorted([{'univ': u, 'sido': s, 'sigungu': g, 'dong': a, 'weighted': round(dong[(s, g, a)]), 'raw': dong_raw[(s, g, a)],
                         'sgg_rank': rank.get((s, g))} for u, s, g, a in UNIV], key=lambda x: -x['weighted']),
        'jangjeon_top': [{'w': w, 'name': n, 'cat': c, 'addr': ad} for w, n, c, ad in sorted(jangjeon, reverse=True)[:40]],
        'total_rows': sum(sido_raw.values()),
    }
    json.dump(out, sys.stdout, ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
