# -*- coding: utf-8 -*-
"""전국 음식점 상호(상가정보 48만 곳)에서 음식 이름 후보를 뽑는다(2026-12-12).
store_grams.json(상호 앞·뒤 조각별 가게 수) → 다른 조각의 일부일 뿐인 것 제거 → 음식 끝말로 끝나는 것만 → data/foods/store_cand.json
  /usr/bin/python3 tools/food_cand.py"""
import json, os, random
D = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data/foods')
HEAD = '''탕 국 찌개 전골 국수 면 밥 덮밥 구이 찜 볶음 튀김 전 회 김밥 만두 떡 빵 죽 카레 커리
까스 가스 카츠 버거 피자 파스타 스테이크 치킨 통닭 닭강정 족발 보쌈 곱창 막창 대창 갈비 삼겹살 목살
초밥 스시 라멘 라면 우동 소바 짬뽕 짜장 자장 탕수육 쌀국수 타코 샐러드 샌드위치 토스트 케이크 커피 빙수
와플 도넛 도너츠 떡볶이 순대 어묵 오뎅 냉면 수제비 칼국수 비빔밥 볶음밥 불고기 육회 사시미 물회 꼬치 꼬지
닭발 껍데기 닭갈비 찜닭 백숙 수육 편육 장어 조림 무침 쌈 정식 백반 한정식 주먹밥 컵밥 도시락 핫도그 호떡
붕어빵 타코야끼 크로플 마카롱 쿠키 젤라또 아이스크림 요거트 주스 쥬스 스무디 라떼 에이드 맥주 소주 막걸리
와인 사케 하이볼 칵테일 전병 묵 두부 게장 젓갈 김치 나물 샤브샤브 샤브 훠궈 마라샹궈 딤섬 팟타이 반미 분짜
케밥 브리또 부리또 리조또 그라탕 오므라이스 함박 돈부리 텐동 규동 가츠동 야끼소바 오코노미야끼 나베
스키야키 덴뿌라 가라아게 야끼토리 떡갈비 육전 파전 빈대떡 부침개 닭볶음탕 닭도리탕 제육 두루치기 주물럭
낙지 쭈꾸미 주꾸미 아구찜 아귀찜 해물찜 대게 킹크랩 랍스터 새우 조개 굴 전복 꼼장어 곰장어 문어 오징어
홍어 과메기 복어 참치 연어 광어 방어 고등어 갈치 오리 닭 양고기 양갈비 소고기 한우 돼지 뒷고기 항정살
갈매기살 차돌 차돌박이 대패 우삼겹 육사시미 뭉티기 수구레 선지 내장 머릿고기 돼지국밥 순대국 순댓국
츄러스 추로스 타르트 베이글 크로와상 크루아상 샌드 브런치 팬케이크 푸딩 티라미수 떡케이크 한과 약과 찹쌀떡
꽈배기 고로케 찐빵 호두과자 계란빵 군고구마 군밤 팥죽 식혜 수정과 차'''.split()


def main():
    G = json.load(open(os.path.join(D, 'store_grams.json'), encoding='utf-8'))['grams']
    cnt = {g: v[0] for g, v in G.items()}
    drop = set()
    for g, c in cnt.items():  # 긴 조각 수가 짧은 조각의 85% 이상이면 짧은 쪽은 조각일 뿐
        for L in (1, 2):
            for sub in (g[L:], g[:-L]):
                if len(sub) >= 2 and sub in cnt and c >= 0.85 * cnt[sub]:
                    drop.add(sub)
    left = {g: c for g, c in cnt.items() if g not in drop}
    hs = sorted(set(HEAD), key=len, reverse=True)
    cand = {g: c for g, c in left.items() if any(g.endswith(h) for h in hs)}
    print(len(cnt), len(left), len(cand))
    json.dump(cand, open(os.path.join(D, 'store_cand.json'), 'w', encoding='utf-8'), ensure_ascii=False)
    it = sorted(cand.items(), key=lambda x: -x[1])
    print(it[:120])
    random.seed(1)
    print(random.sample(it[1500:], 100))


if __name__ == '__main__':
    main()
