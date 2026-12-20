#!/usr/bin/python3
"""honbob.app 개인정보 처리방침·이용약관·문의(지원) 페이지. /usr/bin/python3 tools/site_legal.py → site/public/{privacy,terms,support}/ 와 /en/…
앱스토어·플레이 심사에 넣는 주소: https://honbob.app/privacy/ (영어 /en/privacy/), 지원 https://honbob.app/support/
운영자 이름·문의 메일은 OPERATOR·CONTACT 를 채우면 들어간다(비어 있으면 그 줄을 빼고 만든다)."""
import os

PUB = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'site', 'public')
OPERATOR = {'ko': 'TalkverseLab', 'en': 'TalkverseLab'}   # 2026-12-13 사용자 확정
CONTACT = 'support@honbob.app'   # 2026-12-13 사용자 확정
DATE = '2026-12-20'

CSS = '''*{box-sizing:border-box}body{margin:0;font-family:-apple-system,BlinkMacSystemFont,"Apple SD Gothic Neo","Noto Sans KR",sans-serif;background:#F5F6F8;color:#1F2937;line-height:1.7}
.top{background:#fff;border-bottom:1px solid #E5E7EB}.wrap{max-width:760px;margin:0 auto;padding:0 20px}.top .wrap{display:flex;align-items:center;gap:10px;height:56px}
.top img{width:30px;height:30px;border-radius:8px}.top a{color:inherit;text-decoration:none;font-weight:700}.top nav{margin-left:auto;font-size:14px}.top nav a{font-weight:500;color:#6B7280;margin-left:14px}
main{padding:36px 0 60px}h1{font-size:28px;margin:0 0 6px}h2{font-size:18px;margin:32px 0 8px}p,li{font-size:15px}.sub{color:#6B7280;font-size:13px}
table{border-collapse:collapse;width:100%;background:#fff;border-radius:12px;overflow:hidden;font-size:14px}th,td{text-align:left;padding:10px 12px;border-bottom:1px solid #E5E7EB;vertical-align:top}th{background:#FFF3E6;white-space:nowrap}
a{color:#C25E00}footer{border-top:1px solid #E5E7EB;padding:24px 0 40px;color:#6B7280;font-size:13px}footer a{color:#6B7280;margin-right:14px}'''


def page(lang, path, title, body):
    ko = lang == 'ko'
    pre = '' if ko else '/en'
    other = (('/en' + path) if ko else path, 'English' if ko else '한국어')
    name = '혼술혼밥' if ko else 'Honbap'
    foot = (f'<a href="{pre}/privacy/">{"개인정보 처리방침" if ko else "Privacy"}</a><a href="{pre}/terms/">{"이용약관" if ko else "Terms"}</a>'
            f'<a href="{pre}/support/">{"문의" if ko else "Support"}</a>')
    html = f'''<!doctype html><html lang="{lang}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>{title} · {name}</title><link rel="icon" href="/img/logo_mark.png"><style>{CSS}</style></head><body>
<div class="top"><div class="wrap"><a href="{pre}/"><img src="/img/logo_mark.png" alt=""></a><a href="{pre}/">{name}</a><nav><a href="{other[0]}">{other[1]}</a></nav></div></div>
<main><div class="wrap"><h1>{title}</h1><p class="sub">{"시행일" if ko else "Effective"} {DATE}</p>
{body}</div></main><footer><div class="wrap">{foot}</div></footer></body></html>'''
    d = os.path.join(PUB, (pre + path).strip('/'))
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'index.html'), 'w', encoding='utf-8').write(html)


def who(lang):
    o, ko = OPERATOR[lang], lang == 'ko'
    out = ''
    if o: out += f'<p>{"운영자" if ko else "Operator"}: {o}</p>'
    if CONTACT: out += f'<p>{"문의" if ko else "Contact"}: <a href="mailto:{CONTACT}">{CONTACT}</a></p>'
    return out


PRIV_KO = '''<p>혼술혼밥(이하 "앱")은 1인 손님이 편하게 갈 수 있는 가게를 지도에서 찾아 주는 서비스입니다. 앱이 어떤 정보를 왜 다루는지 아래에 적습니다.</p>
<h2>1. 다루는 정보</h2>
<table><tr><th>누구</th><th>정보</th><th>쓰는 곳</th></tr>
<tr><td>손님(가입 없음)</td><td>앱이 만든 임의의 기기 번호, 내가 준 평가·신고, 방문 기록, 포인트</td><td>내 기록장, 가게 평점 집계, 추천</td></tr>
<tr><td>모든 이용자</td><td>날짜별 앱 사용 시간과 연 횟수(기기 번호 기준), 접속 국가(두 글자 국가 코드)</td><td>이용 현황 통계(합계)에만 쓰고 광고·추적에는 쓰지 않습니다. 사장님 계정으로 로그인한 경우 가입 국가와 최근 접속 국가를 계정과 함께 보관합니다. 접속 국가는 서버가 통신 경로에서 국가만 확인해 남기며, IP 주소·도시·좌표는 이 용도로 저장하지 않습니다.</td></tr>
<tr><td>손님(선택)</td><td>성별, 나이대, 국적</td><td>비슷한 사람이 간 가게 추천, 국적별 평가 집계(합계만 표시). 입력하지 않아도 앱을 쓸 수 있습니다.</td></tr>
<tr><td>손님</td><td>위치(앱을 쓰는 동안만)</td><td>근처 가게 표시와 추천, 가게에 머문 것을 "간 곳"으로 표시. 위치 자체는 기기 밖에 저장하지 않고, 근처 가게를 찾을 때 좌표를 서버에 보내 결과만 받습니다.</td></tr>
<tr><td>사장님(가입)</td><td>이메일, 비밀번호(복원할 수 없게 변환해 저장), 이름·전화번호(선택)</td><td>로그인, 가게 관리, 연락</td></tr>
<tr><td>사장님</td><td>사업자등록증 사진과 거기서 읽은 사업자등록번호·상호·대표자·개업일·주소</td><td>실제 사업자인지 확인(국세청 조회). 사진은 공개되지 않는 저장소에 둡니다.</td></tr>
<tr><td>사장님(구글·애플·네이버·카카오로 로그인한 경우)</td><td>그 회사가 알려 주는 이메일, 이름(별명), 계정 고유번호</td><td>로그인과 계정 구분. 비밀번호는 받지 않으며, 그 회사에 있는 다른 정보(친구 목록·사진 등)는 요청하지 않습니다.</td></tr>
<tr><td>사장님(제휴 요청)</td><td>가게 이름, 담당자 이름, 전화번호, 남긴 말, 메뉴판 사진(선택)</td><td>제휴 확인과 연락, 메뉴 정보 정리. 사진은 공개되지 않는 저장소에 둡니다.</td></tr>
<tr><td>카메라(사장님이 쓸 때만)</td><td>QR 스티커 읽기, 사업자등록증 촬영</td><td>QR 을 읽는 영상은 저장하거나 보내지 않습니다. 찍은 사진은 직접 올린 것만 보냅니다.</td></tr>
<tr><td>사장님</td><td>결제 내역(상품, 금액, 날짜)</td><td>스폰서 노출 기간 적용, 정산. 카드 번호 등 결제 수단 정보는 결제 대행사(토스페이먼츠)가 처리하며 앱은 받지 않습니다.</td></tr></table>
<p>앱은 전화번호부·광고 식별자를 읽지 않고, 사진첩에서는 직접 고른 사진만 받으며, 광고 추적을 하지 않습니다.</p>
<h2>2. 보관 기간</h2>
<ul><li>손님 기록: 앱의 "내 기록장" 맨 아래 "내 기록 모두 삭제"를 누르면 평가·방문 기록·포인트·성별·나이대·국적이 서버에서 바로 지워집니다. 방문 기록은 하나씩 ✕ 로도 지울 수 있습니다. 앱만 지우면 기기 번호가 사라져 기록이 누구 것인지 연결되지 않지만 서버에는 남으므로, 지우려면 앱을 지우기 전에 위 단추를 눌러 주세요.</li>
<li>사장님 계정: 앱의 "사장님" 탭 맨 아래 "계정 삭제"를 누르면 이메일·비밀번호·이름·전화번호, 등록 신청(사업자등록증·메뉴판 사진 포함), 광고 신청 내용이 바로 지워집니다. 승인돼 지도에 올라간 가게는 남지만 계정과의 연결은 끊깁니다.</li>
<li>결제 내역: 전자상거래법에 따라 5년간 보관합니다.</li>
<li>사업자등록증 사진: 비공개로 보관해 확인에만 쓰고, 계정을 삭제하면 함께 지워집니다.</li><li>요청 수 제한: 부정 사용을 막으려고 접속 주소를 알아볼 수 없게 바꾼 값(해시)과 요청 횟수를 최대 이틀 동안 보관합니다. 주소 자체는 저장하지 않습니다.</li></ul>
<h2>3. 다른 곳에 맡기거나 보내는 경우</h2>
<ul><li>Cloudflare: 서버와 저장소 운영(데이터가 국외 서버에 저장될 수 있습니다).</li>
<li>네이버 클라우드(지도): 지도를 그릴 때 기기가 네이버 지도 서버와 통신합니다.</li>
<li>토스페이먼츠: 스폰서 결제 처리.</li>
<li>국세청(공공데이터포털): 사업자등록 상태·진위 확인을 위해 사업자등록번호·대표자·개업일을 조회합니다.</li></ul>
<p>그 밖에 법에서 요구하는 경우를 빼고 제3자에게 팔거나 넘기지 않습니다.</p>
<h2>4. 이용자의 권리</h2>
<p>내 정보의 열람·정정·삭제를 요청할 수 있습니다. 위치 권한은 기기 설정에서 언제든 끌 수 있고, 꺼도 지도를 직접 움직여 가게를 찾을 수 있습니다.</p>
<h2>5. 어린이</h2><p>앱은 만 14세 미만을 대상으로 하지 않으며, 술을 파는 가게 정보가 들어 있습니다.</p>
<h2>6. 바뀌는 경우</h2><p>이 방침이 바뀌면 이 페이지에 시행일과 함께 올립니다.</p>'''

PRIV_EN = '''<p>Honbap: Table for One (the "app") helps solo diners find places in Korea where one person is welcome. This page explains what data the app handles and why.</p>
<h2>1. Data we handle</h2>
<table><tr><th>Who</th><th>Data</th><th>Purpose</th></tr>
<tr><td>Guests (no sign-up)</td><td>A random device ID created by the app, your ratings and reports, visit history, points</td><td>Your journal, store rating totals, recommendations</td></tr>
<tr><td>All users</td><td>Daily time spent in the app and number of opens (by device ID), country of access (two-letter country code)</td><td>Used only for aggregate usage statistics, never for advertising or tracking. For signed-in owner accounts, the sign-up country and latest country of access are kept with the account. The server records only the country seen on the connection; IP address, city and coordinates are not stored for this purpose.</td></tr>
<tr><td>Guests (optional)</td><td>Gender, age range, nationality</td><td>Recommending places people like you visited, and rating totals by nationality (totals only). The app works without it.</td></tr>
<tr><td>Guests</td><td>Location (only while using the app)</td><td>Showing and recommending nearby places, and marking a place as visited when you stay there. Your location is not stored off the device; coordinates are sent to our server only to look up nearby places.</td></tr>
<tr><td>Owners (account)</td><td>Email, password (stored as a one-way hash), name and phone number (optional)</td><td>Sign-in, store management, contact</td></tr>
<tr><td>Owners</td><td>Photo of the business registration certificate and the registration number, business name, representative, opening date and address read from it</td><td>Verifying the business with the National Tax Service. The photo is kept in private storage.</td></tr>
<tr><td>Owners (signing in with Google, Apple, Naver or Kakao)</td><td>Email, name (nickname) and account identifier provided by that company</td><td>Signing in and telling accounts apart. We never receive your password and request nothing else from that company (no contacts, no photos).</td></tr>
<tr><td>Owners (partner request)</td><td>Store name, contact name, phone number, message, menu photos (optional)</td><td>Reviewing the request, contacting you and preparing menu information. Photos are kept in private storage.</td></tr>
<tr><td>Camera (owners, only while in use)</td><td>Reading QR stickers, photographing the certificate</td><td>Video used to read a QR code is never stored or sent. Only photos you choose to upload are sent.</td></tr>
<tr><td>Owners</td><td>Payment records (product, amount, date)</td><td>Applying sponsored placement and accounting. Card details are handled by the payment processor (Toss Payments) and never reach the app.</td></tr></table>
<p>The app does not read your contacts or advertising identifier, receives only the photos you pick, and does not track you for advertising.</p>
<h2>2. Retention</h2>
<ul><li>Guest records: tap "Delete all my records" at the bottom of My Log to erase your ratings, visits, points, gender, age band and nationality from our server immediately. Single visits can also be removed with ✕. Deleting the app alone removes the device ID, so the records can no longer be linked to you, but they stay on the server — use the button before uninstalling if you want them erased.</li>
<li>Owner accounts: tap "Delete account" at the bottom of the Owner tab. Your email, password, name, phone number, registration requests (including business certificate and menu photos) and ad requests are erased immediately. Approved stores stay on the map but are no longer linked to the account.</li>
<li>Payment records: kept for five years as required by Korean e-commerce law.</li>
<li>Business certificate photos: stored privately, used only for verification, and deleted together with your account.</li><li>Rate limiting: to prevent abuse we keep an irreversible hash of the connecting address and a request count for up to two days. The address itself is not stored.</li></ul>
<h2>3. Processors and recipients</h2>
<ul><li>Cloudflare: servers and storage (data may be stored outside Korea).</li>
<li>NAVER Cloud (maps): your device talks to NAVER map servers to draw the map.</li>
<li>Toss Payments: processing sponsorship payments.</li>
<li>National Tax Service (public data portal): checking business registration status using the registration number, representative and opening date.</li></ul>
<p>We do not sell or hand over your data to anyone else, except where the law requires it.</p>
<h2>4. Your rights</h2>
<p>You can ask to see, correct or delete your data. You can turn off location access in your device settings at any time and still browse the map by hand.</p>
<h2>5. Children</h2><p>The app is not directed at children under 14 and includes information about places that serve alcohol.</p>
<h2>6. Changes</h2><p>If this policy changes, the new version and its effective date will be posted on this page.</p>'''

TERMS_KO = '''<h2>1. 서비스</h2><p>혼술혼밥은 1인 손님이 갈 수 있는 가게 정보를 보여 주고, 손님의 평가와 사장님의 가게 등록·스폰서 신청을 받는 서비스입니다. 손님은 가입 없이 무료로 씁니다.</p>
<h2>2. 가게 정보</h2><p>가게 정보는 공공데이터, 사장님이 낸 정보, 이용자 제보로 만듭니다. 영업 여부·메뉴·가격은 실제와 다를 수 있으니 방문 전에 확인해 주세요. "혼밥 OK" 표시는 인증이 아니라 1인 식사가 일반적인 업종이라는 뜻입니다.</p>
<h2>3. 평가와 신고</h2><p>평가는 직접 가 본 가게에만 남겨 주세요. 거짓 평가, 대가를 받은 평가, 한 사람이 여러 기기로 남긴 평가는 지울 수 있습니다.</p>
<h2>4. 사장님 계정과 인증</h2><p>가게 등록에는 사업자등록증 확인이 필요합니다. 인증 가게는 "자리·상차림·응대" 세 가지 약속을 지켜야 하며, 신고가 쌓이면 다시 심사하고 인증을 거둘 수 있습니다.</p>
<h2>5. 스폰서(광고)</h2><p>결제한 가게는 목록 위에 "스폰서" 표시와 함께 나옵니다. 스폰서 여부는 손님 평점에 영향을 주지 않습니다. 기간·금액은 결제 화면에 표시된 대로이며, 환불은 관련 법령에 따르고 문의처로 요청하시면 처리합니다.</p>
<h2>6. 포인트</h2><p>포인트는 현금으로 바꿀 수 없고, 제휴 쿠폰과 교환하는 용도로 준비 중입니다.</p>
<h2>7. 책임</h2><p>가게에서 생긴 일(음식, 응대, 가격)은 그 가게의 책임입니다. 앱은 정보가 정확하도록 노력하지만 모든 정보의 정확성을 보증하지는 않습니다.</p>
<h2>8. 바뀌는 경우</h2><p>약관이 바뀌면 이 페이지에 시행일과 함께 올립니다.</p>'''

TERMS_EN = '''<h2>1. The service</h2><p>Honbap shows places where solo diners are welcome, collects ratings from guests, and lets store owners register their store and buy sponsored placement. Guests use it free of charge without signing up.</p>
<h2>2. Store information</h2><p>Store information comes from public data, owners and user reports. Opening status, menus and prices may differ from reality, so please check before you go. "Solo OK" is not a certification; it means the type of place normally serves single diners.</p>
<h2>3. Ratings and reports</h2><p>Rate only places you have actually visited. False ratings, paid ratings and duplicate ratings from several devices may be removed.</p>
<h2>4. Owner accounts and certification</h2><p>Registering a store requires verification of the business registration certificate. Certified stores promise three things — seating, serving and attitude — and certification may be reviewed and withdrawn if reports accumulate.</p>
<h2>5. Sponsored placement</h2><p>Stores that pay appear at the top of lists with a "Sponsored" label. Sponsorship does not affect guest ratings. Period and price are as shown on the payment screen. Refunds follow applicable law; contact us to request one.</p>
<h2>6. Points</h2><p>Points cannot be exchanged for cash; exchange for partner coupons is in preparation.</p>
<h2>7. Liability</h2><p>What happens at a store (food, service, price) is that store's responsibility. We work to keep information accurate but do not guarantee the accuracy of every item.</p>
<h2>8. Changes</h2><p>If these terms change, the new version and its effective date will be posted on this page.</p>'''

SUP_KO = '''<h2>자주 묻는 것</h2>
<p><b>가게가 없어졌거나 1인 손님을 받지 않아요.</b><br>가게 상세 화면의 "신고"에서 알려 주세요. 신고가 쌓이면 다시 확인합니다.</p>
<p><b>내 위치가 안 잡혀요.</b><br>기기 설정에서 혼술혼밥의 위치 권한을 "앱을 사용하는 동안"으로 켜 주세요. 지도 오른쪽 아래 "내 위치" 단추를 누르면 다시 잡습니다.</p>
<p><b>사장님 계정을 지우고 싶어요.</b><br>"사장님" 탭 맨 아래 "계정 삭제"를 누르면 바로 지워집니다.</p>
<p><b>우리 가게를 올리고 싶어요.</b><br>앱 첫 화면에서 "사장님"을 고르고 사업자등록증 사진을 올리면 확인 뒤 지도에 나옵니다. 등록은 무료입니다.</p>
<p><b>스폰서 결제를 환불받고 싶어요.</b><br>아래 문의처로 결제한 이메일과 가게 이름을 알려 주세요.</p>'''

SUP_EN = '''<h2>Frequently asked</h2>
<p><b>A place has closed or does not accept solo diners.</b><br>Use "Report" on the store page. We re-check places when reports accumulate.</p>
<p><b>My location is not found.</b><br>Allow location access "While Using the App" for Honbap in your device settings, then tap the "My location" button at the bottom right of the map.</p>
<p><b>I want to delete my owner account.</b><br>Tap "Delete account" at the bottom of the Owner tab. It is erased immediately.</p>
<p><b>I want to list my store.</b><br>Choose "Owner" on the first screen and upload a photo of your business registration certificate. After verification your store appears on the map. Listing is free.</p>
<p><b>I want a refund for a sponsorship payment.</b><br>Contact us below with the email you paid with and the store name.</p>'''

for lang, pk, tk, sk in (('ko', PRIV_KO, TERMS_KO, SUP_KO), ('en', PRIV_EN, TERMS_EN, SUP_EN)):
    ko = lang == 'ko'
    w = who(lang)
    page(lang, '/privacy/', '개인정보 처리방침' if ko else 'Privacy Policy', pk + (f'<h2>{"7. 문의" if ko else "7. Contact"}</h2>' + w if w else ''))
    page(lang, '/terms/', '이용약관' if ko else 'Terms of Use', tk + (f'<h2>{"9. 문의" if ko else "9. Contact"}</h2>' + w if w else ''))
    page(lang, '/support/', '문의·도움말' if ko else 'Support', sk + (f'<h2>{"문의처" if ko else "Contact"}</h2>' + w if w else ''))
print('ok', 'operator' if OPERATOR['ko'] else 'NO operator', 'contact' if CONTACT else 'NO contact')
