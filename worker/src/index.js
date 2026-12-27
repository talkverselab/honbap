import { TRAVELER_DISHES } from './traveler.js';
import { DISH_KEYS } from './dishes.js';
import { EATS } from './eats.js';
import { SRV } from './srv_i18n.js';
import qrcode from './vendor/qrcode.js';
// 혼술혼밥 API (Supabase RPC·뷰 대체). D1 `honbap-db`, R2 `honbap-biz`(비공개)·`honbap-files`(공개).
// 손님 = 기기 ID(로그인 없음), 사장님 = 이메일 계정(owners·sessions, Authorization: Bearer). 관리 = 헤더 X-Admin-Key(sha256 이 admin_key 와 같아야 함).
// 대량 적재(가게·키워드·메뉴·폐업·지명)는 M4 도구가 `wrangler d1 execute --file` 로 직접 한다(D1 요청당 쿼리·바인딩 한도 때문).
// 결제 = 토스페이먼츠(결제창 v2). 키는 env.TOSS_CLIENT_KEY/TOSS_SECRET_KEY(wrangler secret) 또는 D1 config(toss_client_key/toss_secret_key),
// 둘 다 없으면 토스 문서의 공개 테스트 키(실제 청구 없음, 화면에 "테스트" 표시).

const CUISINES = ['korean', 'chinese', 'japanese', 'western', 'snack', 'meat', 'chicken', 'burger_pizza', 'asian', 'cafe', 'bar'];
const DRINKS = ['soju', 'beer', 'makgeolli', 'wine', 'whisky', 'sake', 'cocktail'];
const mask = (list, names) => (names || []).reduce((m, n) => (list.indexOf(n) >= 0 ? m | (1 << list.indexOf(n)) : m), 0);
// 검색어 → 음식·술 분류(한국어·영어 라벨과 흔한 별칭)
const CUISINE_WORDS = {
  korean: ['한식', '한국', 'korean', '국밥', '백반', '찌개', '비빔밥'], chinese: ['중식', '중국', 'chinese', '짜장', '짬뽕', '중화'],
  japanese: ['일식', '일본', 'japanese', '초밥', '스시', '라멘', '돈가스', '돈까스', '이자카야', 'sushi', 'ramen'],
  western: ['양식', 'western', '파스타', '스테이크', 'pasta', 'steak'], snack: ['분식', '떡볶이', '김밥', 'snack', 'tteokbokki', 'kimbap'],
  meat: ['고기', '구이', '삼겹살', '갈비', 'bbq', 'meat', 'barbecue'], chicken: ['치킨', 'chicken', '닭'],
  burger_pizza: ['버거', '햄버거', '피자', 'burger', 'pizza'], asian: ['아시안', '쌀국수', '태국', '베트남', 'asian', 'pho', 'thai'],
  cafe: ['카페', '디저트', '커피', 'cafe', 'coffee', 'dessert'], bar: ['술집', '주점', '바', 'bar', 'pub'],
};
const DRINK_WORDS = { soju: ['소주', 'soju'], beer: ['맥주', 'beer', '생맥'], makgeolli: ['막걸리', 'makgeolli'], wine: ['와인', 'wine'],
  whisky: ['양주', '위스키', 'whisky', 'whiskey'], sake: ['사케', 'sake'], cocktail: ['칵테일', 'cocktail'] };
const wordMask = (dict, list, q) => mask(list, Object.keys(dict).filter((k) => dict[k].some((w) => q.toLowerCase().includes(w))));

const json = (data, status = 200, extra = {}) =>
  new Response(JSON.stringify(data), {
    status,
    headers: { 'content-type': 'application/json; charset=utf-8', 'access-control-allow-origin': '*', ...extra },
  });
const html = (s, status = 200) => new Response(s, { status, headers: { 'content-type': 'text/html; charset=utf-8' } });
const err = (msg, status = 400) => json({ error: msg }, status);
const todayKst = () => new Date(Date.now() + 9 * 3600e3).toISOString().slice(0, 10);
const DEVICE = /^[0-9a-zA-Z_-]{8,64}$/;
const isEn = (u) => (u.searchParams.get('lang') || '').startsWith('en');
// 한국어가 아닌 화면(lang=en)에서 화면 언어(dl)가 같이 오면 서버 문구도 그 언어로(tools/srv_i18n.py). 번역이 없으면 영어 그대로.
const srvT = (u) => {
  const S = isEn(u) && u.searchParams.get('dl') ? SRV[dishLang(u)] : null;
  const t = (k, v, fb) => { const x = S && S.ui[k]; return x ? x.replace(/\{(\w+)\}/g, (m, a) => (v && v[a] != null ? v[a] : m)) : fb; };
  t.why = (x) => (S && S.why[x]) || x;
  t.area = (x) => (S && S.area[x]) || x;
  // 음식 이름은 고른 언어에서 실제로 부르는 이름(만두 → 餃子·饺子)
  t.dish = (d) => (S && S.dish[d.ko]) || (isEn(u) && SRV.en && SRV.en.dish[d.ko]) || d.en;
  return t;
};
const AGE_N = { '10s': '10–19', '20s': '20–29', '30s': '30–39', '40s': '40–49', '50s': '50–59', '60s+': '60+' };

// 지금(한국 시각) 영업 중인지: hours = 7칸(월~일)의 [[여는 분, 닫는 분]…]. 모르면 null.
function openNow(hours) {
  if (!hours) return null;
  let h;
  try { h = JSON.parse(hours); } catch { return null; }
  if (!Array.isArray(h) || h.length !== 7) return null;
  const k = new Date(Date.now() + 9 * 3600e3);
  const day = (k.getUTCDay() + 6) % 7, min = k.getUTCHours() * 60 + k.getUTCMinutes();
  const hit = (d, m) => (h[d] || []).some(([a, b]) => m >= a && m < b);
  return hit(day, min) || hit((day + 6) % 7, min + 1440);   // 어제 문 열어 자정을 넘긴 경우
}
// 뷰 honbap_store_summary 와 같은 모양으로
function storeOut(r) {
  const n = r.n1 + r.n2 + r.n4 + r.n5;
  const sum = r.n1 + 2 * r.n2 + 4 * r.n4 + 5 * r.n5;
  return {
    id: r.id, name: r.name, category: r.category, address: r.address, lat: r.lat, lng: r.lng,
    tier: r.tier, kind: r.kind, cuisines: JSON.parse(r.cuisines || '[]'), drinks: JSON.parse(r.drinks || '[]'),
    solo_price: r.solo_price, menu_photos: JSON.parse(r.menu_photos || '[]'), source_url: r.source_url,
    share_policy: r.share_policy, share_note: r.share_note, solo_note: r.solo_note, naver_place_id: r.naver_place_id,
    brand: r.brand, founding: !!r.founding, joined_at: r.joined_at, owner_id: r.owner_id || null, ad_until: r.ad_until || null,
    is_ad: !!(r.ad_until && r.ad_until >= todayKst()),
    open_now: openNow(r.hours),
    rating_count: n, n_two_down: r.n1, n_one_down: r.n2, n_one_up: r.n4, n_two_up: r.n5,
    avg_score: n ? Math.round((sum / n) * 100) / 100 : null,
    rank_score: Math.round(((sum + 3 * 5) / (n + 5)) * 1000) / 1000,
    reports_no_solo: r.reports_no_solo, matched_menu: r.matched_menu || null,
  };
}
const rankOf = (r) => (r.n1 + 2 * r.n2 + 4 * r.n4 + 5 * r.n5 + 15) / (r.n1 + r.n2 + r.n4 + r.n5 + 5);
const isAd = (r) => (r.ad_until && r.ad_until >= todayKst() ? 1 : 0);
// 스폰서(광고 기간) 먼저, 그다음 보정 평점
const sortStores = (rows) => rows.sort((x, y) => isAd(y) - isAd(x) || rankOf(y) - rankOf(x));

function km(lat1, lng1, lat2, lng2) {
  const R = 6371, d = Math.PI / 180;
  const a = Math.sin(((lat2 - lat1) * d) / 2) ** 2 + Math.cos(lat1 * d) * Math.cos(lat2 * d) * Math.sin(((lng2 - lng1) * d) / 2) ** 2;
  return 2 * R * Math.asin(Math.min(1, Math.sqrt(a)));
}
const median = (a) => {
  if (!a.length) return null;
  const s = [...a].sort((x, y) => x - y), m = s.length >> 1;
  return s.length % 2 ? s[m] : (s[m - 1] + s[m]) / 2;
};
const won = (v, en) => (en ? '₩' + Math.round(v).toLocaleString('en-US') : Math.round(v).toLocaleString('en-US') + '원');
const AGE = { '10s': '10대', '20s': '20대', '30s': '30대', '40s': '40대', '50s': '50대', '60s+': '60대 이상' };
const AGE_EN = { '10s': 'teens', '20s': '20s', '30s': '30s', '40s': '40s', '50s': '50s', '60s+': '60+' };

async function body(req) {
  try { return await req.json(); } catch { return {}; }
}
const hex = (b) => [...new Uint8Array(b)].map((x) => x.toString(16).padStart(2, '0')).join('');
async function sha256(s) {
  return hex(await crypto.subtle.digest('SHA-256', new TextEncoder().encode(s || '')));
}
const randomHex = (n) => hex(crypto.getRandomValues(new Uint8Array(n)));
async function pbkdf2(pw, saltHex) {
  const key = await crypto.subtle.importKey('raw', new TextEncoder().encode(pw), 'PBKDF2', false, ['deriveBits']);
  const salt = new Uint8Array(saltHex.match(/../g).map((h) => parseInt(h, 16)));
  return hex(await crypto.subtle.deriveBits({ name: 'PBKDF2', hash: 'SHA-256', salt, iterations: 100000 }, key, 256));
}
const inScript = (v) => JSON.stringify(v).replace(/</g, '\\u003c').replace(/\u2028|\u2029/g, '');
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]);

// 요청 수 제한: 같은 주소(해시)에서 시간 창마다 max 번까지. 기기 번호는 지어낼 수 있어서 주소 기준으로 센다.
async function limited(env, req, what, max, per = 'day', who = null) {
  const now = new Date().toISOString();
  const win = per === 'hour' ? now.slice(0, 13) : now.slice(0, 10);
  const k = what + ':' + (await sha256((who ?? req.headers.get('cf-connecting-ip') ?? '0') + '|honbap')).slice(0, 24);
  const r = await env.DB.prepare('INSERT INTO rate_limits (k, win, n) VALUES (?, ?, 1) ON CONFLICT (k, win) DO UPDATE SET n = n + 1 RETURNING n').bind(k, win).first();
  if (Math.random() < 0.01) await env.DB.prepare('DELETE FROM rate_limits WHERE win < ?').bind(new Date(Date.now() - 2 * 86400e3).toISOString().slice(0, 10)).run();
  return r.n > max;
}
const tooMany = () => err('too many requests', 429);

// ---------- 앱 경로(손님) ----------
const PUBLISHED = `SELECT * FROM stores WHERE status = 'published'`;

async function storesBbox(env, u) {
  const ids = u.searchParams.get('ids');
  if (ids) {
    const list = ids.split(',').filter((x) => /^[0-9a-f-]{8,40}$/i.test(x)).slice(0, 100);
    if (!list.length) return json([]);
    const { results } = await env.DB.prepare(`${PUBLISHED} AND id IN (${list.map(() => '?').join(',')})`).bind(...list).all();
    return json(results.map(storeOut));
  }
  const b = (u.searchParams.get('bbox') || '').split(',').map(Number);
  if (b.length !== 4 || b.some((x) => !isFinite(x))) return err('bbox=s,w,n,e');
  const [s, w, n, e] = b;
  if (n - s > 0.5 || e - w > 0.6) return err('bbox too large');
  const { results } = await env.DB.prepare(`${PUBLISHED} AND lat BETWEEN ? AND ? AND lng BETWEEN ? AND ? LIMIT 2000`).bind(s, n, w, e).all();
  sortStores(results);
  let out = results.slice(0, 300);
  // 이 기기가 간 곳·평가한 곳은 300개 밖에 있어도 꼭 넣는다(앱이 "전에 먹은 곳"을 위로 올림)
  const dev = u.searchParams.get('device');
  if (dev && DEVICE.test(dev) && results.length > 300) {
    const have = new Set(out.map((r) => r.id));
    const { results: mine } = await env.DB.prepare(`SELECT store_id FROM visits WHERE device_id = ? AND removed = 0
      UNION SELECT store_id FROM ratings WHERE device_id = ?`).bind(dev, dev).all();
    const ids2 = new Set(mine.map((r) => r.store_id));
    out = out.concat(results.filter((r) => ids2.has(r.id) && !have.has(r.id)));
  }
  return json(out.map(storeOut));
}

// 가게 이름·분류·메뉴 이름·음식/술 분류로 찾기. bbox 가 있으면 그 주변(±0.15°)만, 없으면 전국.
async function search(env, u) {
  const q = (u.searchParams.get('q') || '').trim().replace(/[%_]/g, '').slice(0, 40);
  if (!q) return json([]);
  const cm = wordMask(CUISINE_WORDS, CUISINES, q), dm = wordMask(DRINK_WORDS, DRINKS, q);
  const like = `%${q}%`;
  const binds = [like];   // LEFT JOIN 의 메뉴 이름 LIKE 가 먼저
  let where = `s.status = 'published' AND (s.name LIKE ? OR s.category LIKE ? OR s.brand LIKE ? OR m.name IS NOT NULL`;
  binds.push(like, like, like);
  if (cm) { where += ' OR (s.cuisine_mask & ?) != 0'; binds.push(cm); }
  if (dm) { where += ' OR (s.drink_mask & ?) != 0'; binds.push(dm); }
  where += ')';
  const b = (u.searchParams.get('bbox') || '').split(',').map(Number);
  const near = b.length === 4 && b.every(isFinite);
  if (near) { where += ' AND s.lat BETWEEN ? AND ? AND s.lng BETWEEN ? AND ?'; binds.push(b[0] - 0.15, b[2] + 0.15, b[1] - 0.18, b[3] + 0.18); }
  const sql = `SELECT s.*, min(m.name) AS matched_menu FROM stores s
    LEFT JOIN menus m ON (m.store_id = s.id OR (m.store_id IS NULL AND m.brand IS NOT NULL AND m.brand = s.brand)) AND m.name LIKE ?
    WHERE ${where} GROUP BY s.id LIMIT 400`;
  const { results } = await env.DB.prepare(sql).bind(...binds).all();
  sortStores(results);
  if (near) {
    // 화면 중심에 가까운 순으로 한 번 더(스폰서는 그대로 맨 위)
    const clat = (b[0] + b[2]) / 2, clng = (b[1] + b[3]) / 2;
    results.sort((x, y) => isAd(y) - isAd(x) || km(clat, clng, x.lat, x.lng) - km(clat, clng, y.lat, y.lng));
  }
  return json(results.slice(0, 80).map(storeOut));
}

// 영어판 검색어 → 한국어 지명(흔한 로마자 표기만; 나머지는 한글 입력)
const EN_PLACES = { seoul: '서울', busan: '부산', daegu: '대구', incheon: '인천', gwangju: '광주', daejeon: '대전', ulsan: '울산', jeju: '제주', suwon: '수원',
  gangnam: '강남', hongdae: '홍대입구', itaewon: '이태원', myeongdong: '명동', insadong: '인사동', sinchon: '신촌', jamsil: '잠실', yeouido: '여의도',
  haeundae: '해운대', seomyeon: '서면', nampo: '남포', gwangalli: '광안리', 'pusan national university': '부산대', pnu: '부산대', centum: '센텀시티',
  dongdaemun: '동대문', jongno: '종로', mapo: '마포', seongsu: '성수', yongsan: '용산', 'seoul station': '서울', 'busan station': '부산' };

// 지역·주소·역 이름 → 좌표. 지명 사전(gazetteer) → 가게 주소 평균 → (키가 있으면) 네이버 지오코딩
async function geoSearch(env, u) {
  let q = (u.searchParams.get('q') || '').trim().replace(/[%_]/g, '').slice(0, 60);
  if (!q) return json([]);
  const en = isEn(u), T = srvT(u);
  const out = [];
  const enKey = q.toLowerCase().replace(/\s*(station|-gu|-dong|-si)$/g, '').trim();
  if (EN_PLACES[enKey]) q = EN_PLACES[enKey] + (/station$/i.test(q) ? '역' : '');
  const base = q.replace(/역$/, '').replace(/\s*station$/i, '');
  const wantStation = /역$/.test(q) || /station$/i.test(q);
  const { results } = await env.DB.prepare(`SELECT kind, name, alias, sido, sigungu, line, lat, lng FROM gazetteer
    WHERE name LIKE ? OR alias LIKE ? ORDER BY length(name) LIMIT 60`).bind(`${base}%`, `%${base}%`).all();
  // 이름이 정확히 같은 것 → (역 이름을 쳤으면 역) → 역 → 동 → 시군구 → 시도. 같은 이름의 동이 전국에 여럿이면 역이 먼저.
  const pri = { station: 0, dong: 1, sigungu: wantStation ? 3 : 1, sido: 2 };
  const exact = (r) => (r.name === base || r.name === q || r.alias === q || r.alias === base ? 0 : 1);
  results.sort((x, y) => exact(x) - exact(y) || (pri[x.kind] ?? 5) - (pri[y.kind] ?? 5) || x.name.length - y.name.length);
  const seen = new Set();
  for (const r of results) {
    const key = `${r.kind}:${r.name}:${r.sigungu}`;
    if (seen.has(key)) continue;
    seen.add(key);
    const kindLabel = { station: en ? T('station', null, 'Station') : '지하철역', dong: en ? T('dong', null, 'Neighborhood') : '동', sigungu: en ? T('sigungu', null, 'District') : '시·군·구', sido: en ? T('sido', null, 'Region') : '시·도' }[r.kind] || r.kind;
    out.push({ kind: r.kind, name: r.kind === 'station' && !/역$/.test(r.name) ? r.name + '역' : r.name,
      sub: [kindLabel, r.line, r.sido, r.sigungu].filter(Boolean).join(' · '), lat: r.lat, lng: r.lng, zoom: r.kind === 'station' ? 15 : r.kind === 'dong' ? 14 : 12 });
    if (out.length >= 8) break;
  }
  if (!out.length) {
    const a = await env.DB.prepare(`SELECT avg(lat) AS lat, avg(lng) AS lng, count(*) AS n FROM stores WHERE status = 'published' AND address LIKE ?`).bind(`%${q}%`).first();
    if (a && a.n >= 3) out.push({ kind: 'area', name: q, sub: en ? T('area_near', { n: a.n }, `${a.n} stores near this address`) : `주소에 "${q}" 가 들어간 가게 ${a.n}곳 주변`, lat: a.lat, lng: a.lng, zoom: a.n > 200 ? 12 : 14 });
  }
  if (!out.length && env.NAVER_MAP_CLIENT_SECRET && env.NAVER_MAP_CLIENT_ID && /\d/.test(q)) {
    try {
      const r = await fetch('https://maps.apigw.ntruss.com/map-geocode/v2/geocode?query=' + encodeURIComponent(q),
        { headers: { 'x-ncp-apigw-api-key-id': env.NAVER_MAP_CLIENT_ID, 'x-ncp-apigw-api-key': env.NAVER_MAP_CLIENT_SECRET } });
      const d = await r.json();
      for (const a of (d.addresses || []).slice(0, 3))
        out.push({ kind: 'address', name: a.roadAddress || a.jibunAddress || q, sub: en ? T('address', null, 'Address') : '주소', lat: +a.y, lng: +a.x, zoom: 16 });
    } catch {}
  }
  return json(out);
}

async function menus(env, id) {
  const st = await env.DB.prepare('SELECT brand FROM stores WHERE id = ?').bind(id).first();
  if (!st) return json([]);
  let { results } = await env.DB.prepare('SELECT name, price, is_solo_main, is_side, source FROM menus WHERE store_id = ? ORDER BY is_solo_main DESC, is_side, price').bind(id).all();
  if (!results.length && st.brand)
    ({ results } = await env.DB.prepare('SELECT name, price, is_solo_main, is_side, source FROM menus WHERE store_id IS NULL AND brand = ? ORDER BY is_solo_main DESC, is_side, price').bind(st.brand).all());
  return json(results.map((m) => ({ ...m, is_solo_main: !!m.is_solo_main, is_side: !!m.is_side })));
}

async function rate(env, b) {
  const { p_store: store, p_device: dev, p_score: score } = b;
  if (![1, 2, 4, 5].includes(score) || !DEVICE.test(dev || '')) return err('bad input');
  const st = await env.DB.prepare(`SELECT id FROM stores WHERE id = ? AND status = 'published'`).bind(store).first();
  if (!st) return err('store not found', 404);
  const prev = await env.DB.prepare('SELECT score FROM ratings WHERE store_id = ? AND device_id = ?').bind(store, dev).first();
  const col = (s) => ({ 1: 'n1', 2: 'n2', 4: 'n4', 5: 'n5' })[s];
  const stmts = [
    env.DB.prepare(`INSERT INTO ratings (store_id, device_id, score) VALUES (?, ?, ?)
      ON CONFLICT (store_id, device_id) DO UPDATE SET score = excluded.score, updated_at = datetime('now')`).bind(store, dev, score),
  ];
  if (!prev) {
    stmts.push(env.DB.prepare(`UPDATE stores SET ${col(score)} = ${col(score)} + 1 WHERE id = ?`).bind(store));
    stmts.push(env.DB.prepare(`INSERT INTO points (device_id, points, reason, store_id) VALUES (?, 100, 'rating', ?)`).bind(dev, store));
  } else if (prev.score !== score) {
    stmts.push(env.DB.prepare(`UPDATE stores SET ${col(prev.score)} = max(0, ${col(prev.score)} - 1), ${col(score)} = ${col(score)} + 1 WHERE id = ?`).bind(store));
  }
  await env.DB.batch(stmts);
  if (!prev) {
    const c = await env.DB.prepare('SELECT count(*) AS c FROM ratings WHERE device_id = ?').bind(dev).first();
    if ([5, 20, 50].includes(c.c))
      await env.DB.prepare(`INSERT INTO points (device_id, points, reason) VALUES (?, ?, 'badge')`).bind(dev, c.c * 20).run();
  }
  return json(storeOut(await env.DB.prepare('SELECT * FROM stores WHERE id = ?').bind(store).first()));
}

async function report(env, b) {
  const { p_store: store, p_device: dev, p_reason: reason, p_note: note } = b;
  if (!['no_solo', 'closed', 'moved', 'other'].includes(reason) || !DEVICE.test(dev || '')) return err('bad input');
  const st = await env.DB.prepare('SELECT tier, status FROM stores WHERE id = ?').bind(store).first();
  if (!st) return err('store not found', 404);
  const had = await env.DB.prepare('SELECT 1 FROM reports WHERE store_id = ? AND device_id = ? AND reason = ?').bind(store, dev, reason).first();
  const stmts = [
    env.DB.prepare(`INSERT INTO reports (store_id, device_id, reason, note) VALUES (?, ?, ?, ?)
      ON CONFLICT (store_id, device_id, reason) DO UPDATE SET note = excluded.note`).bind(store, dev, reason, (note || '').slice(0, 300) || null),
  ];
  if (!had && reason === 'no_solo') stmts.push(env.DB.prepare('UPDATE stores SET reports_no_solo = reports_no_solo + 1 WHERE id = ?').bind(store));
  await env.DB.batch(stmts);
  const { n } = await env.DB.prepare('SELECT count(DISTINCT device_id) AS n FROM reports WHERE store_id = ? AND reason = ?').bind(store, reason).first();
  // 신고는 쌓기만 한다. 숨김·폐업 처리는 사람이 /admin/reports 를 보고 한다(기기 번호는 지어낼 수 있어 자동 숨김은 악용됨).
  return json(n);
}

async function visit(env, b) {
  const { p_device: dev, p_store: store, p_source: source = 'gps', p_removed: removed = false } = b;
  if (!DEVICE.test(dev || '') || !store) return err('bad input');
  // 해제는 그 가게의 내 방문 기록을 전부 지운다(숨김 표시가 아니라 삭제)
  if (removed) await env.DB.prepare('DELETE FROM visits WHERE device_id = ? AND store_id = ?').bind(dev, store).run();
  else await env.DB.prepare(`INSERT INTO visits (device_id, store_id, visited_on, source, removed) VALUES (?, ?, ?, ?, 0)
    ON CONFLICT (device_id, store_id, visited_on) DO UPDATE SET removed = 0, source = excluded.source`)
    .bind(dev, store, todayKst(), source === 'manual' ? 'manual' : 'gps').run();
  return json(null);
}

// 손님 기록 모두 삭제: 평가(가게 집계에서도 뺌)·방문·포인트·성별/나이대·신고·사용 현황
async function deleteMine(env, b) {
  const dev = b.p_device;
  if (!DEVICE.test(dev || '')) return err('bad input');
  const dec = [1, 2, 4, 5].map((n) => `n${n} = max(0, n${n} - (SELECT count(*) FROM ratings r WHERE r.store_id = stores.id AND r.device_id = ?1 AND r.score = ${n}))`).join(', ');
  await env.DB.batch([
    env.DB.prepare(`UPDATE stores SET ${dec} WHERE id IN (SELECT store_id FROM ratings WHERE device_id = ?1)`).bind(dev),
    ...['ratings', 'visits', 'points', 'profiles', 'reports', 'usage_daily', 'devices'].map((t) => env.DB.prepare(`DELETE FROM ${t} WHERE device_id = ?`).bind(dev)),
  ]);
  return json({ deleted: true });
}

// 사용 현황: 앱이 1분마다(그리고 뒤로 갈 때) 그동안 머문 초를 보낸다. 국가는 Cloudflare 가 알려 주는 두 글자 코드만 남긴다.
const countryOf = (req) => { const c = (req.cf && req.cf.country) || ''; return /^[A-Z]{2}$/.test(c) ? c : null; };
async function usage(env, req, b) {
  const dev = b.p_device, sec = Math.max(0, Math.min(300, Math.round(+b.p_seconds || 0))), opened = b.p_opened ? 1 : 0;
  if (!DEVICE.test(dev || '')) return err('bad input');
  const c = countryOf(req);
  await env.DB.batch([
    env.DB.prepare(`INSERT INTO usage_daily (device_id, day, seconds, opens) VALUES (?, ?, ?, ?)
      ON CONFLICT (device_id, day) DO UPDATE SET seconds = seconds + excluded.seconds, opens = opens + excluded.opens`).bind(dev, todayKst(), sec, opened),
    env.DB.prepare(`INSERT INTO devices (device_id, first_country, last_country) VALUES (?, ?, ?)
      ON CONFLICT (device_id) DO UPDATE SET last_country = coalesce(excluded.last_country, last_country), last_seen = datetime('now')`).bind(dev, c, c),
  ]);
  return json(null);
}

const badgeOf = (n, en, T = (k, v, fb) => fb) => (n >= 50 ? (en ? T('badge50', null, 'Solo Master') : '혼밥 고수') : n >= 20 ? (en ? T('badge20', null, 'Solo Regular') : '혼밥 단골') : n >= 5 ? (en ? T('badge5', null, 'Solo Starter') : '혼밥 입문') : null);

async function me(env, what, u) {
  const dev = u.searchParams.get('device');
  if (!DEVICE.test(dev || '')) return err('device');
  if (what === 'ratings') return json((await env.DB.prepare('SELECT store_id, score FROM ratings WHERE device_id = ?').bind(dev).all()).results);
  if (what === 'visits')
    return json((await env.DB.prepare('SELECT store_id, visited_on, source FROM visits WHERE device_id = ? AND removed = 0 ORDER BY visited_on DESC LIMIT 500').bind(dev).all()).results);
  if (what === 'registrations')
    return json((await env.DB.prepare('SELECT id, name, status, reject_reason, store_id, created_at FROM registrations WHERE device_id = ? ORDER BY created_at DESC').bind(dev).all()).results);
  if (what === 'status') {
    const [p, r, v] = await env.DB.batch([
      env.DB.prepare('SELECT coalesce(sum(points), 0) AS v FROM points WHERE device_id = ?').bind(dev),
      env.DB.prepare('SELECT count(*) AS v FROM ratings WHERE device_id = ?').bind(dev),
      env.DB.prepare('SELECT count(*) AS v FROM visits WHERE device_id = ? AND removed = 0').bind(dev),
    ]);
    const n = r.results[0].v;
    return json({ points: p.results[0].v, ratings: n, visits: v.results[0].v, badge: badgeOf(n, isEn(u), srvT(u)) });
  }
  return err('not found', 404);
}

async function profile(env, b) {
  const { p_device: dev, p_gender: g, p_age_band: a, p_country: c } = b;
  if (!DEVICE.test(dev || '')) return err('device');
  const country = /^[A-Z]{2}$/.test(c || '') ? c : null;
  await env.DB.prepare(`INSERT INTO profiles (device_id, gender, age_band, country) VALUES (?, ?, ?, ?)
    ON CONFLICT (device_id) DO UPDATE SET gender = excluded.gender, age_band = excluded.age_band,
      country = coalesce(excluded.country, profiles.country), updated_at = datetime('now')`)
    .bind(dev, ['f', 'm'].includes(g) ? g : null, AGE[a] ? a : null, country).run();
  return json(null);
}

// GET /stores/<id>/ratings/countries: 평가를 국적별로 묶은 수(국적을 고른 사람의 평가만). 개인은 드러나지 않는다.
async function ratingsByCountry(env, id) {
  const { results } = await env.DB.prepare(`SELECT p.country AS country, count(*) AS n,
      sum(r.score = 1) AS n1, sum(r.score = 2) AS n2, sum(r.score = 4) AS n4, sum(r.score = 5) AS n5, round(avg(r.score), 2) AS avg
    FROM ratings r JOIN profiles p ON p.device_id = r.device_id WHERE r.store_id = ? AND p.country IS NOT NULL
    GROUP BY p.country ORDER BY n DESC, country LIMIT 30`).bind(id).all();
  return json(results);
}

async function nearest(env, u) {
  const lat = +u.searchParams.get('lat'), lng = +u.searchParams.get('lng'), m = Math.min(+u.searchParams.get('m') || 250, 1000);
  const { results } = await env.DB.prepare(`SELECT id, name, tier, kind, lat, lng FROM stores WHERE status = 'published'
    AND lat BETWEEN ? AND ? AND lng BETWEEN ? AND ?`).bind(lat - 0.01, lat + 0.01, lng - 0.012, lng + 0.012).all();
  const out = results.map((s) => ({ id: s.id, name: s.name, tier: s.tier, kind: s.kind, m: Math.round(km(lat, lng, s.lat, s.lng) * 1000) }))
    .filter((s) => s.m <= m).sort((x, y) => x.m - y.m);
  return json(out.slice(0, +u.searchParams.get('limit') || 5));
}

// 추천: 소비 패턴 3.0 → 거리 2.5 → 평점 2.0 → 간 곳 ±1 → 비슷한 성별·나이대 1.5, 스폰서 먼저. (Supabase honbap_recommend 와 같은 식)
const _trRe = new Map(), _trReg = new Map();
const TR_RE = (t) => _trRe.get(t.re) || (_trRe.set(t.re, new RegExp(t.re)), _trRe.get(t.re));
const TR_REG = (t) => _trReg.get(t.region) || (_trReg.set(t.region, new RegExp(t.region)), _trReg.get(t.region));

async function recommend(env, u) {
  const dev = u.searchParams.get('device') || '';
  const en = isEn(u), T = srvT(u);
  const lat = +u.searchParams.get('lat'), lng = +u.searchParams.get('lng');
  if (!isFinite(lat) || !isFinite(lng)) return err('lat,lng');
  const cuisines = (u.searchParams.get('cuisines') || '').split(',').filter(Boolean);
  const kind = u.searchParams.get('kind');
  const surprise = u.searchParams.get('surprise') === 'true';
  const traveler = u.searchParams.get('traveler') === '1';   // 트래블러 모드: 그 지역 대표 음식 > 블로그에 많이 소개된 한국 음식
  const limit = Math.min(+u.searchParams.get('limit') || 15, 50);
  const cm = mask(CUISINES, cuisines);

  let sql = `${PUBLISHED} AND lat BETWEEN ? AND ? AND lng BETWEEN ? AND ?`;
  const args = [lat - 0.03, lat + 0.03, lng - 0.035, lng + 0.035];
  if (cm) { sql += ' AND (cuisine_mask & ?) != 0'; args.push(cm); }
  if (kind === 'honbap' || kind === 'honsul') { sql += ` AND kind IN (?, 'both')`; args.push(kind); }
  const [cand, mine, myRatings, prof] = await env.DB.batch([
    env.DB.prepare(sql + ' LIMIT 3000').bind(...args),
    env.DB.prepare(`SELECT s.solo_price FROM stores s WHERE s.solo_price IS NOT NULL AND s.id IN (
      SELECT store_id FROM visits WHERE device_id = ? AND removed = 0 UNION SELECT store_id FROM ratings WHERE device_id = ? AND score >= 4)`).bind(dev, dev),
    env.DB.prepare('SELECT store_id, score FROM ratings WHERE device_id = ?').bind(dev),
    env.DB.prepare('SELECT gender, age_band FROM profiles WHERE device_id = ?').bind(dev),
  ]);
  const myPrice = median(mine.results.map((r) => r.solo_price));
  const myScore = Object.fromEntries(myRatings.results.map((r) => [r.store_id, r.score]));
  const me_ = prof.results[0] || {};
  const teen = me_.age_band === '10s';   // 10대에게는 혼술 가게·술집을 추천하지 않는다
  const barBit = mask(CUISINES, ['bar']);
  const TR_SKIP = mask(CUISINES, ['burger_pizza', 'cafe']);
  const pool = cand.results.map((s) => ({ s, d: km(lat, lng, s.lat, s.lng) })).filter((x) => x.d <= 3)
    .filter((x) => !teen || (x.s.kind !== 'honsul' && !(x.s.cuisine_mask & barBit)));
  if (!pool.length) return json([]);
  const ids = pool.map((x) => x.s.id);
  // 간 곳·비슷한 이용자 수는 후보에 대해서만(최대 3000 → 90개씩 나눠 조회)
  const visited = new Set(), sim = {};
  for (let i = 0; i < ids.length; i += 90) {
    const chunk = ids.slice(i, i + 90), ph = chunk.map(() => '?').join(',');
    const qs = [env.DB.prepare(`SELECT DISTINCT store_id FROM visits WHERE device_id = ? AND removed = 0 AND store_id IN (${ph})`).bind(dev, ...chunk)];
    if (me_.gender && me_.age_band)
      qs.push(env.DB.prepare(`SELECT v.store_id, count(DISTINCT v.device_id) AS n FROM visits v JOIN profiles p ON p.device_id = v.device_id
        WHERE v.removed = 0 AND v.device_id != ? AND p.gender = ? AND p.age_band = ? AND v.store_id IN (${ph}) GROUP BY v.store_id`)
        .bind(dev, me_.gender, me_.age_band, ...chunk));
    const rs = await env.DB.batch(qs);
    rs[0].results.forEach((r) => visited.add(r.store_id));
    if (rs[1]) rs[1].results.forEach((r) => (sim[r.store_id] = r.n));
  }
  const out = pool.map(({ s, d }) => {
    const o = storeOut(s);
    const my = myScore[s.id];
    const simN = sim[s.id] || 0;
    const score =
      3.0 * (myPrice == null || s.solo_price == null ? 0.5 : Math.max(0, 1 - Math.abs(s.solo_price - myPrice) / myPrice)) +
      2.5 * Math.max(0, 1 - d / 1.5) +
      (2.0 * (o.rank_score - 3)) / 2 +
      (visited.has(s.id) && (my ?? 4) >= 4 ? 1.0 : (my ?? 4) <= 2 ? -1.0 : 0) +
      1.5 * Math.min(1, Math.log(1 + simN) / Math.log(11)) +
      (surprise ? Math.random() * 2.0 : 0);
    const reasons = [];
    let tScore = 0, dish = null;
    if (traveler) {
      const text = `${s.name} ${s.category || ''}`;
      for (const t of TRAVELER_DISHES) {
        if (!TR_RE(t).test(text)) continue;
        const local = t.region && TR_REG(t).test(s.address || '');
        if (t.region && !local) continue;
        const v = local ? 5.0 + 1.5 * t.pop : 2.0 + 2.0 * t.pop;
        if (v > tScore) { tScore = v; dish = { ...t, local }; }
      }
      if (s.cuisine_mask & TR_SKIP) tScore -= 3.0;   // 버거·피자·치킨 체인, 카페는 여행자에게 뒤로
      if (dish) {
        reasons.push(dish.local
          ? (en ? T('local_dish', { area: T.area(dish.area_en), dish: T.dish(dish), why: T.why(dish.why) }, `${dish.area_en} specialty: ${T.dish(dish)} — ${dish.why}`) : `${dish.area} 대표 음식: ${dish.ko}`)
          : (en ? `${T.dish(dish)} — ${T.why(dish.why)}` : `한국 대표 음식: ${dish.ko}`));
        if (dish.pop >= 0.7) reasons.push(en ? T('blog', null, 'Often featured on Korean food blogs') : '블로그에 많이 소개된 음식');
      }
    }
    if (myPrice != null && s.solo_price != null && Math.abs(s.solo_price - myPrice) / myPrice < 0.25)
      reasons.push(en ? T('price_near', { price: won(myPrice, true) }, `Around your usual price (${won(myPrice, true)})`) : `평소 드시는 가격대(${won(myPrice)})와 비슷해요`);
    if (d < 0.4) { const min = Math.max(1, Math.round((d * 1000) / 70)); reasons.push(en ? T('walk', { min }, `${min} min walk`) : `걸어서 ${min}분`); }
    else reasons.push(`${d.toFixed(1)}km`);
    if (s.solo_price != null && !reasons.some((r) => r.includes('₩') || r.includes('원')))
      reasons.push(en ? T('solo_price', { price: won(s.solo_price, true) }, `Solo meal about ${won(s.solo_price, true)}`) : `1인 대표 메뉴 약 ${won(s.solo_price)}`);
    if (o.rating_count >= 1 && o.rating_count < 5) reasons.push(en ? T('ratings', { n: o.rating_count }, `${o.rating_count} rating${o.rating_count > 1 ? 's' : ''}`) : `평가 ${o.rating_count}건`);
    if (o.rating_count >= 5 && o.n_two_up / o.rating_count >= 0.5) {
      const pct = Math.round((100 * o.n_two_up) / o.rating_count);
      reasons.push(en ? T('friend', { pct }, `${pct}% would bring a friend`) : `친구를 데려올 가게 ${pct}%`);
    }
    if (visited.has(s.id)) reasons.push(en ? T('visited', null, 'You have been here') : '전에 가셨던 곳');
    if (simN >= 3) {
      const g = me_.gender === 'f' ? (en ? 'women' : ' 여성') : me_.gender === 'm' ? (en ? 'men' : ' 남성') : '';
      const popEn = `Popular with ${g} in their ${AGE_EN[me_.age_band] || ''}`;
      reasons.push(en ? (AGE_N[me_.age_band] ? T(me_.gender === 'f' ? 'pop_f' : me_.gender === 'm' ? 'pop_m' : 'pop_any', { age: AGE_N[me_.age_band] }, popEn) : popEn) : `${AGE[me_.age_band] || ''}${g}이 자주 가요`);
    }
    return { ...o, km: Math.round(d * 1000) / 1000, score: Math.round((score + tScore) * 1000) / 1000, reasons,
      ...(dish ? { dish: { ko: dish.ko, en: en ? T.dish(dish) : dish.en, local: !!dish.local } } : {}) };
  });
  out.sort((x, y) => (y.is_ad - x.is_ad) || (y.score - x.score));
  return json(out.slice(0, limit));
}

async function register(env, req) {
  const f = await req.formData().catch(() => null);
  if (!f) return err('multipart');
  const dev = f.get('device') || '', name = (f.get('name') || '').trim();
  if (!DEVICE.test(dev) || !name) return err('device·name');
  const own = await ownerOf(env, req);
  if (!own) return err('login required', 401);
  const biz = f.get('biz');
  const okImg = (x) => x && typeof x === 'object' && x.size > 0 && x.size <= 10 * 1024 * 1024 && /^image\/(jpeg|png|webp)$/.test(x.type || 'image/jpeg');
  if (!okImg(biz)) return err('사업자등록증 사진(10MB 이하 jpeg/png/webp)');
  const dir = `reg/${dev}/${Date.now()}`;
  await env.BIZ.put(`${dir}/biz.jpg`, biz.stream(), { httpMetadata: { contentType: biz.type || 'image/jpeg' } });
  const menuKeys = [];
  let i = 0;
  for (const m of f.getAll('menu')) {
    if (!okImg(m) || i >= 10) continue;
    const k = `${dir}/menu_${i++}.jpg`;
    await env.BIZ.put(k, m.stream(), { httpMetadata: { contentType: m.type || 'image/jpeg' } });
    menuKeys.push(k);
  }
  const arr = (k, list) => JSON.stringify((f.get(k) || '').split(',').filter((x) => list.includes(x)));
  const kind = ['honbap', 'honsul', 'both'].includes(f.get('kind')) ? f.get('kind') : 'honbap';
  const share = ['never', 'busy_hours', 'sometimes'].includes(f.get('share_policy')) ? f.get('share_policy') : 'never';
  const r = await env.DB.prepare(`INSERT INTO registrations (device_id, owner_id, biz_doc_key, menu_photo_keys, name, kind, cuisines, drinks, share_policy, share_note, solo_note, phone)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) RETURNING id`).bind(dev, own.id, `${dir}/biz.jpg`, JSON.stringify(menuKeys), name.slice(0, 60), kind,
    arr('cuisines', CUISINES), arr('drinks', DRINKS), share, (f.get('share_note') || '').slice(0, 200) || null,
    (f.get('solo_note') || '').slice(0, 200) || null, (f.get('phone') || '').slice(0, 40) || null).first();
  return json(r.id);
}

async function ads(env, req, b) {
  const { p_device: dev, p_store: store, p_store_name: sn, p_plan: plan, p_months: months, p_contact: contact, p_note: note } = b;
  if (!DEVICE.test(dev || '') || !['top_local', 'top_solo', 'coupon', 'insta'].includes(plan)) return err('bad input');
  const own = await ownerOf(env, req);
  if (!own) return err('login required', 401);
  const r = await env.DB.prepare(`INSERT INTO ad_requests (device_id, owner_id, store_id, store_name, plan, months, contact, note) VALUES (?, ?, ?, ?, ?, ?, ?, ?) RETURNING id`)
    .bind(dev, own.id, store || null, (sn || '').slice(0, 60), plan, Math.min(Math.max(+months || 1, 1), 12), (contact || '').slice(0, 80), (note || '').slice(0, 500)).first();
  return json(r.id);
}

// 다른 앱(외국인·할랄)도 읽는 키워드 장소 — 공개 읽기
async function places(env, u) {
  const kw = u.searchParams.get('keyword');
  const b = (u.searchParams.get('bbox') || '').split(',').map(Number);
  let sql = 'SELECT keyword, source, source_id, name, category, address, road_address, phone, lat, lng, url, sido, sigungu, dong FROM place_keywords WHERE 1=1';
  const args = [];
  if (kw) { sql += ' AND keyword = ?'; args.push(kw); }
  if (b.length === 4 && b.every(isFinite)) { sql += ' AND lat BETWEEN ? AND ? AND lng BETWEEN ? AND ?'; args.push(b[0], b[2], b[1], b[3]); }
  const sgg = u.searchParams.get('sigungu');
  if (sgg) { sql += ' AND sigungu = ?'; args.push(sgg); }
  sql += ' LIMIT ?'; args.push(Math.min(+u.searchParams.get('limit') || 500, 2000));
  return json((await env.DB.prepare(sql).bind(...args).all()).results, 200, { 'cache-control': 'public, max-age=3600' });
}

// ---------- 사장님 계정 ----------
const EMAIL = /^[^\s@]{1,64}@[^\s@]{1,128}\.[a-zA-Z]{2,}$/;
const ownerOut = (o) => ({ id: o.id, email: o.email, name: o.name, phone: o.phone, created_at: o.created_at });

async function ownerOf(env, req) {
  const m = (req.headers.get('authorization') || '').match(/^Bearer\s+([0-9a-f]{32,96})$/i);
  if (!m) return null;
  return env.DB.prepare(`SELECT o.* FROM sessions s JOIN owners o ON o.id = s.owner_id WHERE s.token = ? AND s.expires_at > datetime('now')`).bind(m[1]).first();
}

async function newSession(env, ownerId) {
  const token = randomHex(32);
  await env.DB.prepare(`INSERT INTO sessions (token, owner_id, expires_at) VALUES (?, ?, datetime('now', '+180 days'))`).bind(token, ownerId).run();
  return token;
}

async function signup(env, b, req) {
  const email = (b.email || '').trim().toLowerCase(), pw = b.password || '';
  if (!EMAIL.test(email)) return err('email');
  if (pw.length < 8) return err('password: 8+ chars');
  if (await env.DB.prepare('SELECT 1 FROM owners WHERE email = ?').bind(email).first()) return err('email exists', 409);
  const id = crypto.randomUUID(), salt = randomHex(16);
  await env.DB.prepare('INSERT INTO owners (id, email, pw_hash, salt, name, phone) VALUES (?, ?, ?, ?, ?, ?)')
    .bind(id, email, await pbkdf2(pw, salt), salt, (b.name || '').slice(0, 40) || null, (b.phone || '').slice(0, 40) || null).run();
  const c = countryOf(req);
  if (c) await env.DB.prepare('UPDATE owners SET signup_country = ?, last_country = ? WHERE id = ?').bind(c, c, id).run();
  const own = await env.DB.prepare('SELECT * FROM owners WHERE id = ?').bind(id).first();
  return json({ token: await newSession(env, id), owner: ownerOut(own) });
}

async function login(env, b, req) {
  const email = (b.email || '').trim().toLowerCase(), pw = b.password || '';
  const own = await env.DB.prepare('SELECT * FROM owners WHERE email = ?').bind(email).first();
  if (!own || own.pw_hash === '-' || (await pbkdf2(pw, own.salt)) !== own.pw_hash) return err('wrong email or password', 401);
  const c = countryOf(req);
  if (c) await env.DB.prepare('UPDATE owners SET last_country = ? WHERE id = ?').bind(c, own.id).run();
  return json({ token: await newSession(env, own.id), owner: ownerOut(own) });
}

// 구글·애플 로그인: 앱이 받은 ID 토큰(JWT)을 각 회사 공개 키로 검증한다. 받는 쪽(aud)이 우리 앱이 아니면 거절.
const SOCIAL = {
  google: { jwks: 'https://www.googleapis.com/oauth2/v3/certs', iss: ['https://accounts.google.com', 'accounts.google.com'], col: 'google_sub' },
  apple: { jwks: 'https://appleid.apple.com/auth/keys', iss: ['https://appleid.apple.com'], col: 'apple_sub' },
};
const jwksCache = {};
const b64u = (t) => Uint8Array.from(atob(t.replace(/-/g, '+').replace(/_/g, '/')), (c) => c.charCodeAt(0));
async function verifyIdToken(env, provider, token) {
  const cfg = SOCIAL[provider], parts = String(token || '').split('.');
  if (!cfg || parts.length !== 3) return null;
  let head, pay;
  try { head = JSON.parse(new TextDecoder().decode(b64u(parts[0]))); pay = JSON.parse(new TextDecoder().decode(b64u(parts[1]))); } catch { return null; }
  if (head.alg !== 'RS256') return null;
  const auds = ((provider === 'google' ? env.GOOGLE_CLIENT_IDS : env.APPLE_AUDIENCES || 'com.talkverse.honbap') || '').split(',').map((x) => x.trim()).filter(Boolean);
  if (!auds.length || !auds.includes(pay.aud) || !cfg.iss.includes(pay.iss)) return null;
  if (!pay.sub || !(pay.exp * 1000 > Date.now())) return null;
  let c = jwksCache[provider];
  if (!c || c.at < Date.now() - 3600e3 || !c.keys.some((k) => k.kid === head.kid)) {
    const r = await fetch(cfg.jwks);
    if (!r.ok) return null;
    c = jwksCache[provider] = { at: Date.now(), keys: (await r.json()).keys };
  }
  const jwk = c.keys.find((k) => k.kid === head.kid);
  if (!jwk) return null;
  const key = await crypto.subtle.importKey('jwk', jwk, { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['verify']);
  const ok = await crypto.subtle.verify('RSASSA-PKCS1-v1_5', key, b64u(parts[2]), new TextEncoder().encode(parts[0] + '.' + parts[1]));
  return ok ? pay : null;
}

// 회사가 알려 준 이용자(sub)로 계정을 찾거나 만든다. 확인된 이메일이 같은 기존 계정이 있으면 거기에 붙인다.
const SUB_COL = { google: 'google_sub', apple: 'apple_sub', kakao: 'kakao_sub', naver: 'naver_sub' };
async function ownerFromIdentity(env, req, provider, who) {
  const col = SUB_COL[provider], sub = String(who.sub);
  const email = EMAIL.test(who.email || '') ? who.email.toLowerCase() : null;
  let own = await env.DB.prepare(`SELECT * FROM owners WHERE ${col} = ?`).bind(sub).first();
  if (!own && email && who.verified) {
    own = await env.DB.prepare('SELECT * FROM owners WHERE email = ?').bind(email).first();
    if (own) {
      // 이메일 가입은 주소 확인이 없다 → 확인된 이메일로 처음 붙는 순간 옛 비밀번호와 열려 있던 로그인을 모두 없앤다
      // (누군가 남의 주소로 먼저 가입해 두었더라도 그 사람은 더 들어오지 못한다)
      const fresh = !own.apple_sub && !own.google_sub && !own.kakao_sub && !own.naver_sub;
      await env.DB.batch([
        env.DB.prepare(`UPDATE owners SET ${col} = ?${fresh ? ", pw_hash = '-'" : ''} WHERE id = ?`).bind(sub, own.id),
        ...(fresh ? [env.DB.prepare('DELETE FROM sessions WHERE owner_id = ?').bind(own.id)] : []),
      ]);
    }
  }
  if (!own) {
    const id = crypto.randomUUID(), name = String(who.name || '').slice(0, 40) || null;
    // 이메일이 없거나, 확인 안 된 이메일이 이미 다른 계정에 있으면 자리표시 주소를 쓴다(남의 계정에 붙지 않게)
    const taken = email && (await env.DB.prepare('SELECT 1 FROM owners WHERE email = ?').bind(email).first());
    const mail = email && !taken ? email : `${provider}-${sub}@login.honbob.app`.toLowerCase();
    await env.DB.prepare(`INSERT INTO owners (id, email, pw_hash, salt, name, ${col}) VALUES (?, ?, '-', ?, ?, ?)`).bind(id, mail, randomHex(16), name, sub).run();
    const c0 = countryOf(req);
    if (c0) await env.DB.prepare('UPDATE owners SET signup_country = ? WHERE id = ?').bind(c0, id).run();
    own = await env.DB.prepare('SELECT * FROM owners WHERE id = ?').bind(id).first();
  }
  const c = countryOf(req);
  if (c) await env.DB.prepare('UPDATE owners SET last_country = ? WHERE id = ?').bind(c, own.id).run();
  return own;
}

// POST /auth/social {provider: 'apple'|'google', id_token, name?} — 앱 안에서 받은 ID 토큰으로 로그인(아이폰의 애플 로그인)
async function socialLogin(env, b, req) {
  if (!SOCIAL[b.provider]) return err('provider');
  const pay = await verifyIdToken(env, b.provider, b.id_token);
  if (!pay) return err('invalid token', 401);
  const own = await ownerFromIdentity(env, req, b.provider, { sub: pay.sub, email: pay.email, verified: pay.email_verified === true || pay.email_verified === 'true', name: b.name || pay.name });
  return json({ token: await newSession(env, own.id), owner: ownerOut(own) });
}

// ---------- 웹 로그인(구글·카카오·네이버) ----------
// 앱 → GET /auth/oauth/<회사>/start?ch=<비밀 값의 SHA-256> → 회사 로그인 → /auth/oauth/<회사>/callback → honbap://auth?code=… → 앱이 POST /auth/oauth/finish {code, verifier}
// 키는 D1 config: <회사>_client_id, <회사>_client_secret (운영자가 /admin/set_config 로 넣음). 없으면 그 회사 단추는 앱에 안 보인다.
const OAUTH = {
  google: { auth: 'https://accounts.google.com/o/oauth2/v2/auth', token: 'https://oauth2.googleapis.com/token', me: 'https://openidconnect.googleapis.com/v1/userinfo', scope: 'openid email profile',
    who: (j) => ({ sub: j.sub, email: j.email, verified: j.email_verified === true, name: j.name }) },
  kakao: { auth: 'https://kauth.kakao.com/oauth/authorize', token: 'https://kauth.kakao.com/oauth/token', me: 'https://kapi.kakao.com/v2/user/me',
    who: (j) => ({ sub: j.id, email: j.kakao_account?.email, verified: !!(j.kakao_account?.is_email_valid && j.kakao_account?.is_email_verified), name: j.kakao_account?.profile?.nickname }) },
  naver: { auth: 'https://nid.naver.com/oauth2.0/authorize', token: 'https://nid.naver.com/oauth2.0/token', me: 'https://openapi.naver.com/v1/nid/me',
    who: (j) => ({ sub: j.response?.id, email: j.response?.email, verified: false, name: j.response?.name || j.response?.nickname }) },
};
const APP_SCHEME = 'honbap';
const oauthRedirect = (u, provider) => `${/^(localhost|127\.)/.test(u.hostname) ? u.origin : `https://${u.host}`}/auth/oauth/${provider}/callback`;
const backToApp = (q) => new Response(null, { status: 302, headers: { location: `${APP_SCHEME}://auth?${q}` } });

async function authProviders(env) {
  const out = ['apple'];
  for (const k of Object.keys(OAUTH)) if (await cfg(env, `${k}_client_id`)) out.push(k);
  return json(out);
}

async function oauthStart(env, u, provider) {
  const o = OAUTH[provider], ch = u.searchParams.get('ch') || '';
  if (!o || !/^[0-9a-f]{64}$/.test(ch)) return err('bad input');
  const id = await cfg(env, `${provider}_client_id`);
  if (!id) return err('not configured', 503);
  const state = randomHex(24);
  await env.DB.batch([
    env.DB.prepare("DELETE FROM oauth_flow WHERE created_at < datetime('now', '-15 minutes')"),
    env.DB.prepare("INSERT INTO oauth_flow (k, kind, provider, challenge) VALUES (?, 'state', ?, ?)").bind(state, provider, ch),
  ]);
  const q = new URLSearchParams({ response_type: 'code', client_id: id, redirect_uri: oauthRedirect(u, provider), state });
  if (o.scope) q.set('scope', o.scope);
  return new Response(null, { status: 302, headers: { location: `${o.auth}?${q}` } });
}

async function oauthCallback(env, u, provider, req) {
  const o = OAUTH[provider], state = u.searchParams.get('state') || '', code = u.searchParams.get('code') || '';
  if (!o) return err('provider');
  const st = /^[0-9a-f]{48}$/.test(state) ? await env.DB.prepare("DELETE FROM oauth_flow WHERE k = ? AND kind = 'state' AND provider = ? AND created_at > datetime('now', '-15 minutes') RETURNING challenge").bind(state, provider).first() : null;
  if (!st) return backToApp('error=expired');
  if (!code) return backToApp('error=cancelled');
  try {
    const form = new URLSearchParams({ grant_type: 'authorization_code', code, state, client_id: await cfg(env, `${provider}_client_id`), redirect_uri: oauthRedirect(u, provider) });
    const secret = await cfg(env, `${provider}_client_secret`);
    if (secret) form.set('client_secret', secret);
    const tr = await fetch(o.token, { method: 'POST', headers: { 'content-type': 'application/x-www-form-urlencoded' }, body: form });
    const tok = await tr.json();
    if (!tok.access_token) return backToApp('error=token');
    const who = o.who(await (await fetch(o.me, { headers: { authorization: `Bearer ${tok.access_token}` } })).json());
    if (!who.sub) return backToApp('error=profile');
    const own = await ownerFromIdentity(env, req, provider, who);
    const once = randomHex(24);
    await env.DB.prepare("INSERT INTO oauth_flow (k, kind, provider, challenge, owner_id) VALUES (?, 'code', ?, ?, ?)").bind(once, provider, st.challenge, own.id).run();
    return backToApp(`code=${once}`);
  } catch (e) {
    return backToApp('error=server');
  }
}

async function oauthFinish(env, b) {
  if (!/^[0-9a-f]{48}$/.test(b.code || '') || typeof b.verifier !== 'string' || b.verifier.length < 32 || b.verifier.length > 128) return err('bad input');
  const r = await env.DB.prepare("DELETE FROM oauth_flow WHERE k = ? AND kind = 'code' AND created_at > datetime('now', '-5 minutes') RETURNING challenge, owner_id").bind(b.code).first();
  if (!r || (await sha256(b.verifier)) !== r.challenge) return err('invalid code', 401);
  const own = await env.DB.prepare('SELECT * FROM owners WHERE id = ?').bind(r.owner_id).first();
  if (!own) return err('invalid code', 401);
  return json({ token: await newSession(env, own.id), owner: ownerOut(own) });
}

async function logout(env, req) {
  const m = (req.headers.get('authorization') || '').match(/^Bearer\s+([0-9a-f]{32,96})$/i);
  if (m) await env.DB.prepare('DELETE FROM sessions WHERE token = ?').bind(m[1]).run();
  return json(null);
}

// 계정 삭제(앱스토어 심사 요건): 로그인 정보·이름·전화, 등록 신청(사업자등록증·메뉴판 사진 원본 포함), 광고 신청(연락처)을 지운다.
// 승인돼 지도에 올라간 가게는 남기고 계정과의 연결만 끊는다. 결제 내역은 법정 보관 때문에 남기되 누구 것인지는 알 수 없게 된다.
async function deleteAccount(env, req) {
  const own = await ownerOf(env, req);
  if (!own) return err('login required', 401);
  const { results } = await env.DB.prepare('SELECT biz_doc_key, menu_photo_keys FROM registrations WHERE owner_id = ?').bind(own.id).all();
  const pk = (await env.DB.prepare('SELECT biz_doc_key, menu_keys FROM partner_requests WHERE owner_id = ?').bind(own.id).all()).results.flatMap((r) => [r.biz_doc_key, ...JSON.parse(r.menu_keys || '[]')]);
  const keys = [...results.flatMap((r) => [r.biz_doc_key, ...JSON.parse(r.menu_photo_keys || '[]')]), ...pk].filter(Boolean);
  for (let i = 0; i < keys.length; i += 500) await env.BIZ.delete(keys.slice(i, i + 500));
  await env.DB.batch([
    env.DB.prepare('DELETE FROM sessions WHERE owner_id = ?').bind(own.id),
    env.DB.prepare('UPDATE qr_codes SET store_id = NULL, owner_id = NULL, label = NULL, linked_at = NULL WHERE owner_id = ?').bind(own.id),
    env.DB.prepare('UPDATE stores SET owner_id = NULL WHERE owner_id = ?').bind(own.id),
    env.DB.prepare('DELETE FROM registrations WHERE owner_id = ?').bind(own.id),
    env.DB.prepare('DELETE FROM ad_requests WHERE owner_id = ?').bind(own.id),
    env.DB.prepare('DELETE FROM partner_requests WHERE owner_id = ?').bind(own.id),
    env.DB.prepare('DELETE FROM owners WHERE id = ?').bind(own.id),
  ]);
  return json({ deleted: true });
}

// ---------- 제휴 요청(상품 없음, 운영자가 직접 승인) ----------
// 필요한 서류는 사업자등록증 사진 하나. 요청 번호 = HB-YYMMDD-일련번호(4자리). 사장님 로그인·세 가지 원칙 동의 필수.
// 가게 이름·주소는 운영자 쪽에서 등록증을 읽어 채운다(tools/partner.py).
async function partnerRequest(env, own, req) {
  const f = await req.formData().catch(() => null);
  if (!f) return err('multipart');
  if (f.get('agreed') !== '1') return err('세 가지 원칙에 동의해 주세요');
  // 사업자등록증은 나중에 붙여도 된다. 없으면 가게 이름이 있어야 한다.
  const biz = f.get('biz'), hasBiz = biz && typeof biz === 'object' && biz.size > 0;
  if (hasBiz && !imgOk(biz)) return err('사업자등록증 사진(10MB 이하 jpeg/png/webp)');
  const storeName = String(f.get('store_name') || '').trim().slice(0, 80);
  if (!hasBiz && storeName.length < 2) return err('가게 이름을 적어 주세요');
  const open = await env.DB.prepare(`SELECT count(*) AS c FROM partner_requests WHERE owner_id = ? AND status = 'pending'`).bind(own.id).first();
  if (open.c >= 5) return err('확인을 기다리는 요청이 이미 5건 있습니다');
  const key = hasBiz ? `partner/${own.id}/${Date.now()}/biz.jpg` : null;
  if (hasBiz) await env.BIZ.put(key, biz.stream(), { httpMetadata: { contentType: biz.type || 'image/jpeg' } });
  const kind = ['honbap', 'honsul', 'both'].includes(f.get('kind')) ? f.get('kind') : 'honbap';
  const cut = (k, n) => String(f.get(k) || '').trim().slice(0, n) || null;
  const dev = f.get('device') || '';
  const r = await env.DB.prepare(`INSERT INTO partner_requests (owner_id, device_id, biz_doc_key, store_name, address, phone, contact_name, kind, note, agreed)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 1) RETURNING id`).bind(own.id, DEVICE.test(dev) ? dev : null, key, storeName || null, cut('address', 200), cut('phone', 40), cut('contact_name', 40), kind, cut('note', 500)).first();
  const no = `HB-${todayKst().replaceAll('-', '').slice(2)}-${String(r.id).padStart(4, '0')}`;
  await env.DB.prepare('UPDATE partner_requests SET no = ? WHERE id = ?').bind(no, r.id).run();
  return json({ id: r.id, no, status: 'pending' });
}

const imgOk = (x) => x && typeof x === 'object' && x.size > 0 && x.size <= 10 * 1024 * 1024 && /^image\/(jpeg|png|webp)$/.test(x.type || 'image/jpeg');
// POST /partner/attach (multipart: no, biz?, menu? 여러 장): 요청 뒤에 사업자등록증·메뉴판 사진을 붙인다.
async function partnerAttach(env, own, req) {
  const f = await req.formData().catch(() => null);
  if (!f) return err('multipart');
  const pr = await env.DB.prepare('SELECT id, biz_doc_key, menu_keys FROM partner_requests WHERE no = ? AND owner_id = ?').bind(String(f.get('no') || ''), own.id).first();
  if (!pr) return err('요청을 찾지 못했습니다', 404);
  const biz = f.get('biz'), menus = f.getAll('menu').filter((x) => x && typeof x === 'object' && x.size > 0);
  if ((biz && typeof biz === 'object' && biz.size > 0 && !imgOk(biz)) || menus.some((m) => !imgOk(m))) return err('사진은 10MB 이하 jpeg/png/webp');
  let bizKey = pr.biz_doc_key; const keys = JSON.parse(pr.menu_keys || '[]');
  if (keys.length + menus.length > 12) return err('메뉴판 사진은 12장까지입니다');
  if (imgOk(biz)) {
    if (bizKey) await env.BIZ.delete(bizKey);
    bizKey = `partner/${own.id}/${Date.now()}/biz.jpg`;
    await env.BIZ.put(bizKey, biz.stream(), { httpMetadata: { contentType: biz.type || 'image/jpeg' } });
  }
  for (const [i, m] of menus.entries()) {
    const k = `partner/${own.id}/${Date.now()}/menu-${i}.jpg`;
    await env.BIZ.put(k, m.stream(), { httpMetadata: { contentType: m.type || 'image/jpeg' } });
    keys.push(k);
  }
  await env.DB.prepare('UPDATE partner_requests SET biz_doc_key = ?, menu_keys = ? WHERE id = ?').bind(bizKey, JSON.stringify(keys), pr.id).run();
  return json({ ok: true, has_biz: !!bizKey, menus: keys.length });
}

// ---------- 번호 QR 스티커 ----------
const QR_CODE = /^[A-HJ-NP-Z2-9]{6}$/;
const qrPage = (title, bodyHtml) => html(`<!doctype html><html lang="ko"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex"><title>${esc(title)} · 혼술혼밥</title><style>
body{margin:0;font-family:-apple-system,"Apple SD Gothic Neo","Noto Sans KR",sans-serif;background:#F5F6F8;color:#1F2937}
.c{max-width:480px;margin:0 auto;padding:28px 20px}.k{background:#fff;border:1px solid #E5E7EB;border-radius:18px;padding:22px}
h1{font-size:24px;margin:0 0 6px}.s{color:#6B7280;font-size:14px;margin:2px 0}.b{display:inline-block;background:#F4801C;color:#fff;border-radius:999px;padding:4px 12px;font-size:13px;font-weight:700;margin-bottom:12px}
a.btn{display:block;text-align:center;background:#F4801C;color:#fff;text-decoration:none;font-weight:800;border-radius:14px;padding:14px;margin-top:14px}
a.btn.o{background:#fff;color:#C25E00;border:2px solid #F4801C}.n{font-size:13px;color:#6B7280;margin-top:18px;line-height:1.6}
</style><div class="c"><div class="k">${bodyHtml}</div><p class="n">혼술혼밥 · Honbap: Table for One — <a href="https://honbob.app/">honbob.app</a></p></div></html>`);

const qrLinkForm = (code, inner) => `<form method="post" action="/q/${esc(code)}/link" style="margin-top:16px;border-top:1px solid #E5E7EB;padding-top:14px">
<style>label{display:block;font-size:13px;color:#6B7280;margin:10px 0 4px}input,select{width:100%;box-sizing:border-box;font-size:16px;padding:10px;border:1px solid #D1D5DB;border-radius:10px}
button{width:100%;margin-top:14px;font-size:16px;font-weight:800;color:#fff;background:#1F2937;border:0;border-radius:14px;padding:13px}.r{display:flex;gap:8px;align-items:flex-start;padding:8px 0;border-bottom:1px solid #F3F4F6}.r input{width:auto;margin-top:4px}</style>${inner}</form>`;
const qrUnlinkedPage = (code, msg = '', v = {}) => qrPage('연결 전 스티커', `<span class="b">${esc(code)}</span><h1>아직 가게에 연결되지 않은 스티커입니다</h1>
<p class="s">사장님: 혼술혼밥 앱 → 사장님 → 내 가게 → 「QR 스티커 연결」에서 이 QR 을 찍어 주세요.</p>
<p class="s">This sticker is not linked to a store yet.</p><a class="btn" href="https://honbob.app/?r=qr">혼술혼밥 앱 알아보기</a>
${qrLinkForm(code, `<p class="s"><b>운영자 연결</b>${msg ? ` — <span style="color:#B91C1C">${esc(msg)}</span>` : ''}</p>
<label>연결 암호</label><input name="pin" type="password" inputmode="numeric" autocomplete="off" value="${esc(v.pin || '')}">
<label>가게 이름(일부만 넣어도 됩니다)</label><input name="q" value="${esc(v.q || '')}">
<label>붙인 자리</label><select name="label"><option value="door">문</option>${Array.from({ length: 30 }, (_, i) => `<option value="${i + 1}"${v.label === String(i + 1) ? ' selected' : ''}>테이블 ${i + 1}</option>`).join('')}</select>
<button>가게 찾기</button>`)}`);

// POST /q/<번호>/link (폼): 운영자가 현장에서 앱 없이 연결. 연결 암호 = D1 config 'qr_pin_hash'(값은 Doppler HONBAP_QR_PIN).
async function qrWebLink(env, req, code) {
  if (!QR_CODE.test(code)) return err('code');
  const f = await req.formData().catch(() => null);
  if (!f) return err('form');
  const v = { pin: String(f.get('pin') || ''), q: String(f.get('q') || '').trim().slice(0, 40), label: String(f.get('label') || 'door').slice(0, 12) };
  const q = await env.DB.prepare('SELECT code, store_id FROM qr_codes WHERE code = ?').bind(code).first();
  if (!q) return err('등록되지 않은 스티커 번호입니다', 404);
  if (q.store_id) return Response.redirect(`https://honbob.app/q/${code}`, 303);
  const want = await cfg(env, 'qr_pin_hash');
  if (!want || (await sha256(v.pin)) !== want) return qrUnlinkedPage(code, '연결 암호가 맞지 않습니다', { q: v.q, label: v.label });
  const sid = String(f.get('store_id') || '');
  if (sid) {
    const st = await env.DB.prepare(`SELECT id, name, owner_id FROM stores WHERE id = ? AND status != 'closed'`).bind(sid).first();
    if (!st) return qrUnlinkedPage(code, '가게를 찾지 못했습니다', v);
    await env.DB.prepare(`UPDATE qr_codes SET store_id = ?, owner_id = ?, label = ?, linked_at = datetime('now') WHERE code = ?`).bind(st.id, st.owner_id || null, v.label, code).run();
    return qrPage('연결됨', `<span class="b">${esc(code)}</span><h1>연결했습니다</h1><p class="s">${esc(st.name)} · ${v.label === 'door' ? '문' : `테이블 ${esc(v.label)}`}</p>
<a class="btn" href="/q/${esc(code)}">손님 화면 보기</a>`);
  }
  if (v.q.length < 2) return qrUnlinkedPage(code, '가게 이름을 두 글자 이상 넣어 주세요', v);
  const { results } = await env.DB.prepare(`SELECT id, name, address FROM stores WHERE status = 'published' AND name LIKE ? ORDER BY (tier = 'certified') DESC, name LIMIT 20`).bind(`%${v.q}%`).all();
  if (!results.length) return qrUnlinkedPage(code, '그 이름의 가게가 없습니다(제휴 승인 뒤에 지도에 올라갑니다)', v);
  return qrPage('가게 고르기', `<span class="b">${esc(code)}</span><h1>가게를 고르세요</h1>${qrLinkForm(code, `<input type="hidden" name="pin" value="${esc(v.pin)}"><input type="hidden" name="label" value="${esc(v.label)}"><input type="hidden" name="q" value="${esc(v.q)}">
${results.map((r, i) => `<label class="r"><input type="radio" name="store_id" value="${esc(r.id)}"${i ? '' : ' checked'}><span><b style="color:#1F2937;font-size:15px">${esc(r.name)}</b><br>${esc(r.address || '')}</span></label>`).join('')}
<button>${v.label === 'door' ? '문' : `테이블 ${esc(v.label)}`} 스티커로 연결</button>`)}`);
}

// GET /q/<번호>: 손님이 스티커를 찍으면 열리는 화면. 연결된 가게면 가게 소개(외국어 메뉴가 생기면 이 자리), 아니면 안내.
async function qrOpen(env, code, req, u) {
  if (!QR_CODE.test(code)) return Response.redirect('https://honbob.app/', 302);
  const q = await env.DB.prepare('SELECT code, store_id, label FROM qr_codes WHERE code = ?').bind(code).first();
  if (!q) return Response.redirect('https://honbob.app/', 302);
  if (!q.store_id) return qrUnlinkedPage(code);
  const st = await env.DB.prepare(`SELECT id, name, category, address, lat, lng, tier FROM stores WHERE id = ? AND status != 'closed'`).bind(q.store_id).first();
  if (!st) return Response.redirect('https://honbob.app/', 302);
  await env.DB.batch([
    env.DB.prepare('UPDATE qr_codes SET scans = scans + 1 WHERE code = ?').bind(code),
    env.DB.prepare('INSERT INTO qr_scan_days (code, day, n) VALUES (?, ?, 1) ON CONFLICT(code, day) DO UPDATE SET n = n + 1').bind(code, todayKst()),
  ]);
  if (req && u) {
    const lang = menuReqLangs(req, u)[0];
    const items = await menuView(env, pubOrigin(env, u), st.id, [lang]);
    if (items.length) return menuPage(code, st, q.label, items, lang);
  }
  const map = `https://map.naver.com/p/search/${encodeURIComponent(st.name)}?c=${st.lng},${st.lat},17,0,0,0,dh`;
  return qrPage(st.name, `${st.tier === 'certified' ? '<span class="b">1인 손님 환영 · Solo diners welcome</span>' : ''}<h1>${esc(st.name)}</h1>
${q.label && q.label !== 'door' ? `<p class="s"><b>테이블 ${esc(q.label)} · Table ${esc(q.label)}</b></p>` : ''}<p class="s">${esc(st.category || '')}</p><p class="s">${esc(st.address || '')}</p>
<p class="s" style="margin-top:14px">외국어 메뉴판을 준비하고 있습니다 · English / 中文 / 日本語 menu coming soon</p>
<a class="btn" href="https://honbob.app/?r=qr">혼술혼밥 앱에서 보기 · Open in app</a><a class="btn o" href="${map}">지도에서 보기 · Map</a>`);
}

// POST /qr/link {code, store_id, label}: label = 'door' 또는 테이블 번호(스티커마다 번호가 달라 자리를 서버가 안다 → 손님이 테이블을 고를 필요 없음).
// 사장님이 자기 가게에 스티커를 연결(다른 계정에 이미 연결된 번호는 거절, 자기 가게끼리는 옮길 수 있다).
async function qrLink(env, own, b) {
  const code = String(b.code || '').replace(/^.*\/q\//i, '').toUpperCase().replace(/[^A-Z0-9]/g, '');
  if (!QR_CODE.test(code)) return err('스티커 번호를 읽지 못했습니다');
  const st = await env.DB.prepare(`SELECT id, name FROM stores WHERE id = ? AND owner_id = ? AND status != 'closed'`).bind(String(b.store_id || ''), own.id).first();
  if (!st) return err('내 가게가 아닙니다', 403);
  const q = await env.DB.prepare('SELECT code, owner_id, store_id FROM qr_codes WHERE code = ?').bind(code).first();
  if (!q) return err('등록되지 않은 스티커 번호입니다', 404);
  if ((q.owner_id && q.owner_id !== own.id) || (!q.owner_id && q.store_id && q.store_id !== st.id)) return err('이미 다른 가게에 연결된 스티커입니다', 409);
  const label = String(b.label || 'door').trim().slice(0, 12) || 'door';
  await env.DB.prepare(`UPDATE qr_codes SET store_id = ?, owner_id = ?, label = ?, linked_at = datetime('now') WHERE code = ?`).bind(st.id, own.id, label, code).run();
  return json({ code, store_id: st.id, store_name: st.name, label });
}

// ---------- 사장님 메뉴(상품)·외국어 메뉴판 ----------
// 메뉴 이름 → 음식 사전(foods)에서 찾아 30개 언어 이름·설명·그림을 붙인다. 사전에 없으면 사장님이 넣은 영어 이름, 그것도 없으면 로마자 표기.
// 재료·알레르기·할랄 같은 말은 만들어 내지 않는다(사전 설명만 그대로).
const MENU_LANG_NAMES = { ko: '한국어', en: 'English', zh: '简体中文', zh_tw: '繁體中文', ja: '日本語', vi: 'Tiếng Việt', th: 'ไทย', id: 'Bahasa Indonesia', es: 'Español', fr: 'Français', ru: 'Русский', ar: 'العربية', ms: 'Bahasa Melayu', fil: 'Filipino', my: 'မြန်မာ', km: 'ខ្មែរ', lo: 'ລາວ', hi: 'हिन्दी', uz: 'Oʻzbekcha', kk: 'Қазақша', mn: 'Монгол', tr: 'Türkçe', fa: 'فارسی', pt: 'Português', it: 'Italiano', de: 'Deutsch', nl: 'Nederlands', pl: 'Polski', hu: 'Magyar', el: 'Ελληνικά' };
const MENU_WORD = { ko: '메뉴', en: 'Menu', zh: '菜单', zh_tw: '菜單', ja: 'メニュー', vi: 'Thực đơn', th: 'เมนู', id: 'Menu', es: 'Menú', fr: 'Menu', ru: 'Меню', ar: 'قائمة الطعام', ms: 'Menu', fil: 'Menu', my: 'မီနူး', km: 'ម៉ឺនុយ', lo: 'ເມນູ', hi: 'मेन्यू', uz: 'Menyu', kk: 'Мәзір', mn: 'Цэс', tr: 'Menü', fa: 'منو', pt: 'Menu', it: 'Menù', de: 'Speisekarte', nl: 'Menu', pl: 'Menu', hu: 'Étlap', el: 'Μενού' };
const MENU_SOLO = { ko: '1인 OK', ja: '1名様OK', zh: '可1人份', zh_tw: '可1人份' };   // 그 밖의 언어는 'Solo OK'
const MENU_BAN = /보신탕|개고기|영양탕|사철탕|개소주|멍멍탕/;   // 앱에 올리지 않는 음식
const MENU_MAX = 150, QR_PER_STORE = 60;
const RR_L = ['g', 'kk', 'n', 'd', 'tt', 'r', 'm', 'b', 'pp', 's', 'ss', '', 'j', 'jj', 'ch', 'k', 't', 'p', 'h'];
const RR_V = ['a', 'ae', 'ya', 'yae', 'eo', 'e', 'yeo', 'ye', 'o', 'wa', 'wae', 'oe', 'yo', 'u', 'wo', 'we', 'wi', 'yu', 'eu', 'ui', 'i'];
const RR_T = ['', 'k', 'k', 'k', 'n', 'n', 'n', 't', 'l', 'k', 'm', 'l', 'l', 'l', 'p', 'l', 'm', 'p', 'p', 't', 't', 'ng', 't', 't', 'k', 't', 'p', 't'];
// 글자마다 옮기는 간단한 로마자 표기(소리 바뀜 규칙 없음) — 사전에 없는 메뉴의 마지막 수단
function menuRoman(s) {
  let o = '';
  for (const ch of String(s)) {
    const c = ch.charCodeAt(0) - 0xAC00;
    o += c < 0 || c > 11171 ? ch : RR_L[Math.floor(c / 588)] + RR_V[Math.floor((c % 588) / 28)] + RR_T[c % 28];
  }
  return o.replace(/(^|[\s(])([a-z])/g, (m, a, b) => a + b.toUpperCase());
}
const menuKey = (s) => String(s || '').replace(/\s+/g, '').slice(0, 40);
const menuLangOf = (v) => {
  const l = String(v || '').replace(/-/g, '_').toLowerCase();
  if (/^zh_(hant|tw|hk|mo)(_|$)/.test(l)) return 'zh_tw';
  const b = l.split('_')[0];
  return b === 'ko' ? 'ko' : (DISH_LANGS.includes(b) ? b : null);
};
// 메뉴 이름들 → {이름: [사전 음식, 'dict'|'part']}
async function menuMatch(env, names) {
  const keys = [...new Set(names.map(menuKey).filter(Boolean))], exact = Object.create(null);
  for (let i = 0; i < keys.length; i += 80) {
    const part = keys.slice(i, i + 80);
    const { results } = await env.DB.prepare(`SELECT key, main FROM foods WHERE key IN (${part.map(() => '?').join(',')})`).bind(...part).all();
    for (const r of results) exact[r.key] = r.main;
  }
  const out = Object.create(null);
  for (const n of names) {
    const k = menuKey(n);
    // 같은 음식으로 묶어 둔 다른 이름(해물파전 → 파전)은 뜻이 빠질 수 있다 → 사장님이 확인하도록 'part'
    if (exact[k]) out[n] = [exact[k], menuKey(exact[k]) === k ? 'dict' : 'part'];
    else { const f = findDishes(k, 1)[0]; out[n] = f ? [f, 'part'] : [null, null]; }
  }
  return out;
}
// 가게 메뉴 + 언어별 이름. langs[0] 이 주 언어(설명·how 기준)
async function menuView(env, origin, storeId, langs) {
  const { results } = await env.DB.prepare('SELECT id, name, price, is_solo_main, is_side, source, names, dish, how, note FROM menus WHERE store_id = ? ORDER BY sort, id').bind(storeId).all();
  const dn = [...new Set(results.map((r) => r.dish).filter(Boolean))], food = {};
  for (let i = 0; i < dn.length; i += 80) {
    const part = dn.slice(i, i + 80);
    const q = await env.DB.prepare(`SELECT name, img, data FROM foods WHERE name IN (${part.map(() => '?').join(',')})`).bind(...part).all();
    for (const r of q.results) if (r.data) food[r.name] = { img: r.img, d: JSON.parse(r.data) };
  }
  return results.map((r) => {
    let own = {};
    try { own = JSON.parse(r.names || '{}') || {}; } catch {}
    const f = r.dish ? food[r.dish] : null, local = {}, hows = {};
    let how = 'roman';
    langs.forEach((l, i) => {
      let v, h;
      if (l === 'ko') { v = r.name; h = 'ko'; }
      else if (own[l]) { v = own[l]; h = 'owner'; }
      else if (f && r.how === 'dict') { v = f.d.names[l] || f.d.names.en; h = 'dict'; }
      else if (own.en) { v = own.en; h = 'owner'; }
      else if (f) { v = f.d.names[l] || f.d.names.en; h = 'part'; }
      else { v = menuRoman(r.name); h = 'roman'; }
      local[l] = v; hows[l] = h;
      if (!i) how = h;
    });
    const l0 = langs[0];
    return {
      id: r.id, name: r.name, price: r.price, is_solo_main: !!r.is_solo_main, is_side: !!r.is_side, source: r.source, names: own, note: r.note || null,
      dish: r.dish || null, how, local, hows, gloss: f && f.d.gloss ? f.d.gloss : null,
      summary: f && l0 !== 'ko' && (r.how === 'dict' || how === 'part') ? (f.d.sums[l0] || f.d.sums.en || null) : null,
      img: f && f.img ? `${origin}/foods/img/${f.img}.jpg` : null,
    };
  });
}
// honbob.app 이 서비스 연결로 넘긴 요청은 주소가 honbap-api 로 보인다 → 그림 주소는 바깥 주소로
const pubOrigin = (env, u) => (u.hostname === 'honbap-api' ? new URL(env.FILES_BASE).origin : u.origin);
const ownStore = (env, own, id) => env.DB.prepare(`SELECT id, name FROM stores WHERE id = ? AND owner_id = ? AND status != 'closed'`).bind(String(id || ''), own.id).first();

// GET /owner/menus?store=<id>&dl=<언어>: 내 가게 메뉴 + 그 언어로 어떻게 보이는지 + 이 가게의 QR 번호
async function ownerMenus(env, own, u) {
  const st = await ownStore(env, own, u.searchParams.get('store'));
  if (!st) return err('내 가게가 아닙니다', 403);
  const l = menuLangOf(u.searchParams.get('dl')) || 'en';
  const { results: codes } = await env.DB.prepare('SELECT code, label, scans FROM qr_codes WHERE store_id = ? ORDER BY linked_at').bind(st.id).all();
  return json({ store_id: st.id, lang: l, items: await menuView(env, u.origin, st.id, [l === 'ko' ? 'en' : l]), codes });
}
// POST /owner/menus {store_id, items:[{name, price, is_solo_main, is_side, names:{en}, note}]}: 가게 메뉴를 이 목록으로 바꾼다(순서 = 보낸 순서)
async function ownerMenusSave(env, own, b, u) {
  const st = await ownStore(env, own, b.store_id);
  if (!st) return err('내 가게가 아닙니다', 403);
  if (!Array.isArray(b.items) || b.items.length > MENU_MAX) return err(`메뉴는 ${MENU_MAX}개까지 넣을 수 있습니다`);
  const items = [];
  for (const x of b.items) {
    const name = String((x && x.name) || '').replace(/\s+/g, ' ').trim().slice(0, 40);
    const price = Math.round(Number(x && x.price));
    if (!name) continue;
    if (MENU_BAN.test(menuKey(name))) return err(`등록할 수 없는 메뉴입니다: ${name}`);
    if (!Number.isFinite(price) || price < 0 || price > 10000000) return err(`가격을 확인해 주세요: ${name}`);
    const names = {};
    for (const [k, v] of Object.entries((x.names && typeof x.names === 'object' && x.names) || {})) {
      const l = menuLangOf(k), t = String(v || '').replace(/\s+/g, ' ').trim().slice(0, 60);
      if (l && l !== 'ko' && t) names[l] = t;
    }
    items.push({ name, price, solo: x.is_solo_main ? 1 : 0, side: x.is_side ? 1 : 0, names, note: String(x.note || '').replace(/\s+/g, ' ').trim().slice(0, 80) || null });
  }
  const match = await menuMatch(env, items.map((i) => i.name));
  const stmts = [env.DB.prepare('DELETE FROM menus WHERE store_id = ?').bind(st.id)];
  items.forEach((it, i) => stmts.push(env.DB.prepare(`INSERT INTO menus (store_id, name, price, is_solo_main, is_side, source, names, dish, how, sort, note) VALUES (?, ?, ?, ?, ?, 'owner', ?, ?, ?, ?, ?)`)
    .bind(st.id, it.name, it.price, it.solo, it.side, Object.keys(it.names).length ? JSON.stringify(it.names) : null, match[it.name][0], match[it.name][1], i, it.note)));
  const mains = items.filter((i) => i.solo && !i.side).map((i) => i.price).sort((a, c) => a - c);
  stmts.push(env.DB.prepare('UPDATE stores SET solo_price = ? WHERE id = ?').bind(mains.length ? mains[Math.floor((mains.length - 1) / 2)] : null, st.id));
  await env.DB.batch(stmts);
  u.searchParams.set('store', st.id);
  if (b.dl) u.searchParams.set('dl', String(b.dl));
  return ownerMenus(env, own, u);
}
// POST /qr/create {store_id, label}: 스티커 없이 내 가게 QR 번호를 새로 만든다(사장님이 직접 인쇄)
async function qrCreate(env, own, b) {
  const st = await ownStore(env, own, b.store_id);
  if (!st) return err('내 가게가 아닙니다', 403);
  const label = String(b.label || 'door').trim().slice(0, 12) || 'door';
  const n = await env.DB.prepare('SELECT count(*) AS n FROM qr_codes WHERE store_id = ?').bind(st.id).first();
  if (n.n >= QR_PER_STORE) return err(`QR 은 가게마다 ${QR_PER_STORE}개까지 만들 수 있습니다`);
  const A = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  for (let t = 0; t < 6; t++) {
    const r = crypto.getRandomValues(new Uint8Array(6)), code = [...r].map((x) => A[x % A.length]).join('');
    const ins = await env.DB.prepare(`INSERT OR IGNORE INTO qr_codes (code, batch, store_id, owner_id, label, linked_at) VALUES (?, 'owner', ?, ?, ?, datetime('now'))`).bind(code, st.id, own.id, label).run();
    if (ins.meta.changes) return json({ code, store_id: st.id, store_name: st.name, label, url: `https://honbob.app/q/${code}` });
  }
  return err('잠시 뒤 다시 해 주세요', 503);
}
function qrSvg(text) {
  const q = qrcode(0, 'M');
  q.addData(text); q.make();
  return q.createSvgTag({ cellSize: 8, margin: 32, scalable: true });
}
const menuWon = (n) => `₩${Number(n || 0).toLocaleString('en-US')}`;
// 요청 언어: ?l= → Accept-Language → 영어
function menuReqLangs(req, u) {
  const asked = u.searchParams.getAll('l').flatMap((x) => x.split(',')).map(menuLangOf).filter(Boolean);
  if (asked.length) return [...new Set(asked)];
  for (const part of (req.headers.get('accept-language') || '').split(',')) {
    const l = menuLangOf(part.split(';')[0].trim());
    if (l) return [l];
  }
  return ['en'];
}
// 손님 화면: 외국어 메뉴판
function menuPage(code, st, label, items, lang) {
  const rtl = lang === 'ar' || lang === 'fa';
  const row = (m) => `<div class="m">${m.img ? `<img src="${esc(m.img)}" alt="" loading="lazy">` : ''}<div class="t"><div class="l">${esc(m.local[lang])}${m.is_solo_main ? ` <span class="so">${MENU_SOLO[lang] || 'Solo OK'}</span>` : ''}</div>
${lang === 'ko' ? '' : `<div class="ko">${esc(m.name)}</div>`}${m.summary ? `<div class="d">${esc(m.summary)}</div>` : (lang === 'ko' && m.note ? `<div class="d">${esc(m.note)}</div>` : '')}</div><div class="p">${m.price ? menuWon(m.price) : ''}</div></div>`;
  const mains = items.filter((m) => !m.is_side), sides = items.filter((m) => m.is_side);
  const map = `https://map.naver.com/p/search/${encodeURIComponent(st.name)}?c=${st.lng},${st.lat},17,0,0,0,dh`;
  return html(`<!doctype html><html lang="${esc(lang.replace('_tw', '-Hant'))}"${rtl ? ' dir="rtl"' : ''}><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex"><title>${esc(st.name)} · ${esc(MENU_WORD[lang])}</title><style>
body{margin:0;font-family:-apple-system,"Apple SD Gothic Neo","Noto Sans KR","Noto Sans",sans-serif;background:#F5F6F8;color:#1F2937}
.c{max-width:560px;margin:0 auto;padding:20px 16px 40px}.h{background:#fff;border:1px solid #E5E7EB;border-radius:18px;padding:18px}
h1{font-size:22px;margin:0 0 4px}.s{color:#6B7280;font-size:13px;margin:2px 0}.b{display:inline-block;background:#F4801C;color:#fff;border-radius:999px;padding:3px 11px;font-size:12px;font-weight:700;margin-bottom:8px}
select{font-size:16px;padding:9px 10px;border:1px solid #D1D5DB;border-radius:10px;background:#fff;margin-top:12px;width:100%}
h2{font-size:15px;color:#6B7280;margin:22px 4px 8px}.k{background:#fff;border:1px solid #E5E7EB;border-radius:18px;padding:4px 14px}
.m{display:flex;gap:12px;align-items:flex-start;padding:13px 0;border-bottom:1px solid #F3F4F6}.m:last-child{border-bottom:0}
.m img{width:64px;height:64px;border-radius:12px;object-fit:cover;flex:none}.t{flex:1;min-width:0}.l{font-size:16px;font-weight:700;line-height:1.3}
.ko{font-size:13px;color:#6B7280;margin-top:2px}.d{font-size:13px;color:#4B5563;margin-top:5px;line-height:1.45}.p{font-weight:800;white-space:nowrap;font-size:15px}
.so{display:inline-block;font-size:11px;font-weight:700;color:#C25E00;border:1px solid #F4801C;border-radius:999px;padding:0 7px;vertical-align:middle}
.n{font-size:12px;color:#6B7280;margin-top:18px;line-height:1.6}.a{display:flex;gap:8px;margin-top:14px}.a a{flex:1;text-align:center;text-decoration:none;font-weight:800;border-radius:12px;padding:11px;font-size:14px;background:#fff;color:#C25E00;border:2px solid #F4801C}
</style><div class="c"><div class="h">${st.tier === 'certified' ? '<span class="b">1인 손님 환영 · Solo diners welcome</span>' : ''}<h1>${esc(st.name)}</h1>${lang !== 'ko' && /[가-힣]/.test(st.name) ? `<p class="s">${esc(menuRoman(st.name))}</p>` : ''}
${label && label !== 'door' ? `<p class="s"><b>${lang === 'ko' ? '테이블' : 'Table'} ${esc(label)}</b></p>` : ''}<p class="s">${esc(st.address || '')}</p>
<form method="get"><select name="l" onchange="this.form.submit()" aria-label="Language">${Object.entries(MENU_LANG_NAMES).map(([k, v]) => `<option value="${k}"${k === lang ? ' selected' : ''}>${esc(v)}</option>`).join('')}</select></form></div>
<h2>${esc(MENU_WORD[lang])}</h2><div class="k">${mains.map(row).join('')}</div>
${sides.length ? `<h2>+</h2><div class="k">${sides.map(row).join('')}</div>` : ''}
<div class="a"><a href="${map}">지도 · Map</a><a href="https://honbob.app/?r=qr">혼술혼밥 · App</a></div>
<p class="n">Menu names are translated for reference. Please ask the staff about ingredients. · 번역은 참고용입니다. 재료는 직원에게 물어봐 주세요.<br>혼술혼밥 · Honbap: Table for One — <a href="https://honbob.app/">honbob.app</a></p></div></html>`);
}
// 인쇄용 메뉴판(A4, 한국어 + 고른 언어 3개까지) — 브라우저 인쇄에서 PDF 로 저장한다
function menuPrintPage(code, st, items, langs) {
  const ls = langs.filter((l) => l !== 'ko').slice(0, 3);
  const row = (m) => `<tr><td><div class="ko">${esc(m.name)}${m.is_solo_main ? ' <span class="so">1인 OK · Solo OK</span>' : ''}</div>${ls.filter((l, i) => ls.findIndex((x) => m.local[x] === m.local[l]) === i).map((l) => `<div class="f"${l === 'ar' || l === 'fa' ? ' dir="rtl"' : ''}>${esc(m.local[l])}${l === 'en' && m.gloss && (m.hows.en === 'dict' || m.hows.en === 'part') && m.gloss.toLowerCase() !== String(m.local.en).toLowerCase() ? ` <span class="g">— ${esc(m.gloss)}</span>` : ''}</div>`).join('')}</td><td class="p">${m.price ? menuWon(m.price) : ''}</td></tr>`;
  const mains = items.filter((m) => !m.is_side), sides = items.filter((m) => m.is_side);
  return html(`<!doctype html><html lang="ko"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex">
<title>${esc(st.name)} 메뉴판</title><style>
@page{size:A4;margin:14mm}body{margin:0;font-family:-apple-system,"Apple SD Gothic Neo","Noto Sans KR","Noto Sans",sans-serif;color:#111}
.w{max-width:182mm;margin:0 auto;padding:12px}.top{display:flex;justify-content:space-between;align-items:flex-start;gap:16px;border-bottom:3px solid #F4801C;padding-bottom:10px}
h1{font-size:30px;margin:0}.sub{color:#555;font-size:13px;margin-top:6px}.qr{width:30mm;text-align:center;font-size:10px;color:#555;flex:none}.qr svg{width:30mm;height:30mm}
table{width:100%;border-collapse:collapse;margin-top:8px}td{padding:9px 2px;border-bottom:1px solid #ddd;vertical-align:top}tr{break-inside:avoid}
.ko{font-size:18px;font-weight:800}.f{font-size:13px;color:#333;margin-top:2px}.g{color:#666}.p{text-align:right;font-size:17px;font-weight:800;white-space:nowrap;width:28mm}
.so{font-size:10px;font-weight:700;color:#C25E00;border:1px solid #F4801C;border-radius:999px;padding:0 6px;vertical-align:middle}h2{font-size:13px;color:#777;margin:16px 0 0}
.foot{font-size:10px;color:#777;margin-top:12px}.bar{background:#1F2937;color:#fff;padding:10px 14px;display:flex;gap:10px;align-items:center;font-size:14px}
.bar button{font-size:15px;font-weight:800;border:0;border-radius:10px;padding:9px 16px;background:#F4801C;color:#fff}@media print{.bar{display:none}.w{padding:0}}
</style><div class="bar"><button onclick="window.print()">인쇄 · PDF로 저장</button><span>인쇄 창에서 “PDF로 저장”을 고르면 파일로 받을 수 있습니다.</span></div>
<div class="w"><div class="top"><div><h1>${esc(st.name)}</h1><div class="sub">${esc(['한국어', ...ls.map((l) => MENU_LANG_NAMES[l])].join(' · '))}</div></div>
<div class="qr">${qrSvg(`https://honbob.app/q/${code}`)}More languages</div></div>
<table>${mains.map(row).join('')}</table>${sides.length ? `<h2>+</h2><table>${sides.map(row).join('')}</table>` : ''}
<div class="foot">Menu names are translated for reference. Please ask the staff about ingredients. · honbob.app/q/${esc(code)}</div></div></html>`);
}
// GET /q/<번호>/qr.svg · /q/<번호>/print
async function qrSub(env, req, u, code, sub) {
  if (!QR_CODE.test(code)) return err('not found', 404);
  const q = await env.DB.prepare('SELECT code, store_id, label FROM qr_codes WHERE code = ?').bind(code).first();
  if (!q) return err('not found', 404);
  if (sub === 'qr.svg') return new Response(qrSvg(`https://honbob.app/q/${code}`), { headers: { 'content-type': 'image/svg+xml', 'cache-control': 'public, max-age=86400', 'access-control-allow-origin': '*' } });
  if (sub !== 'print' || !q.store_id) return err('not found', 404);
  const st = await env.DB.prepare(`SELECT id, name FROM stores WHERE id = ? AND status != 'closed'`).bind(q.store_id).first();
  if (!st) return err('not found', 404);
  const asked = menuReqLangs(req, u).filter((l) => l !== 'ko');
  const langs = asked.length && u.searchParams.has('l') ? asked : ['en', 'zh', 'ja'];
  return menuPrintPage(code, st, await menuView(env, pubOrigin(env, u), st.id, langs), langs);
}

// 내 가게·등록 요청·주문 한 번에
async function ownerMe(env, own) {
  const [stores, regs, orders, partners, qrs] = await env.DB.batch([
    env.DB.prepare(`SELECT * FROM stores WHERE owner_id = ? AND status != 'closed' ORDER BY created_at DESC`).bind(own.id),
    env.DB.prepare('SELECT id, name, status, reject_reason, store_id, created_at FROM registrations WHERE owner_id = ? ORDER BY created_at DESC LIMIT 50').bind(own.id),
    env.DB.prepare(`SELECT o.*, p.name AS product_name, p.name_en AS product_name_en, s.name AS store_name FROM orders o
      JOIN products p ON p.id = o.product_id LEFT JOIN stores s ON s.id = o.store_id WHERE o.owner_id = ? ORDER BY o.created_at DESC LIMIT 50`).bind(own.id),
    env.DB.prepare(`SELECT id, no, store_name, status, reason, created_at, decided_at, biz_doc_key IS NOT NULL AS has_biz, json_array_length(coalesce(menu_keys, '[]')) AS menus FROM partner_requests WHERE owner_id = ? ORDER BY created_at DESC LIMIT 50`).bind(own.id),
    env.DB.prepare(`SELECT q.code, q.store_id, q.label, q.scans, q.linked_at, coalesce((SELECT sum(n) FROM qr_scan_days d WHERE d.code = q.code AND d.day >= date('now', '+9 hours', '-30 days')), 0) AS scans_30
      FROM qr_codes q WHERE q.owner_id = ? ORDER BY q.linked_at`).bind(own.id),
  ]);
  return json({ owner: ownerOut(own), stores: stores.results.map(storeOut), registrations: regs.results, orders: orders.results, partners: partners.results, qrs: qrs.results });
}

// ---------- 결제(토스페이먼츠) ----------
const TOSS_TEST_CLIENT = 'test_ck_D5GePWvyJnrK0W0k6q8gLzN97Eoq';   // 토스 문서 공개 테스트 키(실제 청구 없음)
const TOSS_TEST_SECRET = 'test_sk_zXLkKEypNArWmo50nX3lmeaxYG5R';

async function cfg(env, k) {
  const r = await env.DB.prepare('SELECT v FROM config WHERE k = ?').bind(k).first();
  return r ? r.v : null;
}
// 실제 키(secret 또는 D1 config)가 없으면 결제는 닫혀 있다. 공개 시험 키는 PAY_TEST=1 일 때만(개발용) 쓴다.
async function tossKeys(env) {
  let client = env.TOSS_CLIENT_KEY || (await cfg(env, 'toss_client_key'));
  let secret = env.TOSS_SECRET_KEY || (await cfg(env, 'toss_secret_key'));
  if ((!client || !secret) && env.PAY_TEST === '1') { client = TOSS_TEST_CLIENT; secret = TOSS_TEST_SECRET; }
  if (!client || !secret) return null;
  return { client, secret, test: client.startsWith('test_') };
}
const payClosed = () => err('payments are not open yet', 503);

async function productsOut(env) {
  return json((await env.DB.prepare('SELECT * FROM products WHERE active = 1 ORDER BY sort').all()).results);
}

async function createOrder(env, own, b, u) {
  if (!(await tossKeys(env))) return payClosed();
  const p = await env.DB.prepare('SELECT * FROM products WHERE id = ? AND active = 1').bind(b.product_id || '').first();
  if (!p) return err('product');
  const months = p.per_month ? Math.min(Math.max(+b.months || 1, 1), 12) : 1;
  let storeId = null;
  if (p.kind === 'ad') {
    const s = await env.DB.prepare('SELECT id FROM stores WHERE id = ? AND owner_id = ?').bind(b.store_id || '', own.id).first();
    if (!s) return err('store (not yours)', 403);
    storeId = s.id;
  }
  if (!p.price) return err('price on request — use /ads', 400);
  const id = crypto.randomUUID();
  const amount = p.price * months;
  await env.DB.prepare('INSERT INTO orders (id, owner_id, store_id, product_id, amount, months, pg) VALUES (?, ?, ?, ?, ?, ?, ?)')
    .bind(id, own.id, storeId, p.id, amount, months, 'toss').run();
  return json({ id, amount, months, product: p, checkout_url: `${u.origin}/pay/checkout/${id}${isEn(u) ? '?lang=en' : ''}` });
}

async function orderOut(env, own, id) {
  const o = await env.DB.prepare(`SELECT o.*, p.name AS product_name, p.name_en AS product_name_en, s.name AS store_name, s.ad_until FROM orders o
    JOIN products p ON p.id = o.product_id LEFT JOIN stores s ON s.id = o.store_id WHERE o.id = ? AND o.owner_id = ?`).bind(id, own.id).first();
  return o ? json(o) : err('order', 404);
}

// 결제 뒤 적용: 광고는 ad_until 을 (지금 남은 기간 끝 또는 오늘)부터 N개월 연장
async function applyPaid(env, o) {
  if (o.store_id) {
    await env.DB.prepare(`UPDATE stores SET ad_until = date(max(coalesce(ad_until, ?), ?), '+' || ? || ' months'), updated_at = datetime('now') WHERE id = ?`)
      .bind(todayKst(), todayKst(), o.months, o.store_id).run();
  }
}

const page = (title, bodyHtml, en) => `<!doctype html><html lang="${en ? 'en' : 'ko'}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>${esc(title)}</title><style>body{font-family:-apple-system,system-ui,sans-serif;margin:0;background:#FFF7EF;color:#333}main{max-width:480px;margin:0 auto;padding:28px 20px}
h1{font-size:22px;margin:0 0 6px}p{line-height:1.5}.card{background:#fff;border-radius:14px;padding:18px;box-shadow:0 2px 10px rgba(0,0,0,.06);margin:16px 0}
.btn{display:block;width:100%;padding:14px;border:0;border-radius:12px;background:#E8833A;color:#fff;font-size:17px;font-weight:600}.muted{color:#777;font-size:13px}
.tag{display:inline-block;background:#FFE3CC;color:#9A4A0F;border-radius:6px;padding:2px 8px;font-size:12px;margin-bottom:8px}</style></head><body><main>${bodyHtml}</main></body></html>`;

async function checkout(env, u, id) {
  const en = isEn(u);
  const o = await env.DB.prepare(`SELECT o.*, p.name AS product_name, p.name_en AS product_name_en, s.name AS store_name FROM orders o
    JOIN products p ON p.id = o.product_id LEFT JOIN stores s ON s.id = o.store_id WHERE o.id = ?`).bind(id).first();
  if (!o) return html(page('Not found', '<h1>주문을 찾을 수 없어요</h1>', en), 404);
  if (o.status === 'paid') return html(page(en ? 'Paid' : '결제 완료', `<h1>${en ? 'Already paid' : '이미 결제된 주문이에요'}</h1><p class="muted">${en ? 'You can close this page and return to the app.' : '이 창을 닫고 앱으로 돌아가세요.'}</p>`, en));
  const tk = await tossKeys(env);
  if (!tk) return html(page('Closed', `<h1>${en ? 'Payments are not open yet' : '결제는 아직 준비 중이에요'}</h1>`, en), 503);
  const { client, test } = tk;
  const name = (en ? o.product_name_en : o.product_name) + (o.store_name ? ` · ${o.store_name}` : '') + (o.months > 1 ? ` × ${o.months}${en ? ' mo' : '개월'}` : '');
  const b = `<span class="tag">${test ? (en ? 'TEST — no real charge' : '테스트 결제 · 실제 청구 없음') : (en ? 'Secure payment' : '안전 결제')}</span>
<h1>${esc(name)}</h1><p><b>${o.amount.toLocaleString('en-US')}${en ? ' KRW' : '원'}</b></p>
<div class="card"><p class="muted">${en ? 'Press the button to open the Toss Payments window. After paying, return to the app.' : '아래 버튼을 누르면 토스페이먼츠 결제창이 열려요. 결제가 끝나면 앱으로 돌아가세요.'}</p>
<button class="btn" id="pay">${en ? 'Pay now' : '결제하기'}</button><p id="msg" class="muted"></p></div>
<script src="https://js.tosspayments.com/v2/standard"></script>
<script>
const o=${inScript({ id: o.id, amount: o.amount, name, customerKey: o.owner_id.replace(/-/g, '').slice(0, 50) })};
const tp=TossPayments(${inScript(client)});const payment=tp.payment({customerKey:o.customerKey});
document.getElementById('pay').onclick=async()=>{try{await payment.requestPayment({method:'CARD',amount:{currency:'KRW',value:o.amount},orderId:o.id,orderName:o.name.slice(0,100),
successUrl:location.origin+'/pay/success${en ? '?lang=en' : ''}',failUrl:location.origin+'/pay/fail${en ? '?lang=en' : ''}',
card:{useEscrow:false,flowMode:'DEFAULT',useCardPoint:false,useAppCardOnly:false}});}catch(e){document.getElementById('msg').textContent=e.message||String(e);}};
</script>`;
  return html(page(name, b, en));
}

async function paySuccess(env, u) {
  const en = isEn(u);
  const paymentKey = u.searchParams.get('paymentKey'), orderId = u.searchParams.get('orderId'), amount = +u.searchParams.get('amount');
  const o = await env.DB.prepare('SELECT * FROM orders WHERE id = ?').bind(orderId || '').first();
  if (!o) return html(page('Error', '<h1>주문을 찾을 수 없어요</h1>', en), 404);
  if (o.status === 'paid') return html(page(en ? 'Paid' : '결제 완료', `<h1>✅ ${en ? 'Payment complete' : '결제가 끝났어요'}</h1><p class="muted">${en ? 'Return to the app.' : '앱으로 돌아가세요.'}</p>`, en));
  if (amount !== o.amount) return html(page('Error', `<h1>${en ? 'Amount mismatch' : '금액이 달라요'}</h1>`, en), 400);
  const tk = await tossKeys(env);
  if (!tk) return html(page('Closed', `<h1>${en ? 'Payments are not open yet' : '결제는 아직 준비 중이에요'}</h1>`, en), 503);
  const { secret, test } = tk;
  const r = await fetch('https://api.tosspayments.com/v1/payments/confirm', {
    method: 'POST', headers: { authorization: 'Basic ' + btoa(secret + ':'), 'content-type': 'application/json' },
    body: JSON.stringify({ paymentKey, orderId, amount }),
  });
  const d = await r.json().catch(() => ({}));
  if (!r.ok) {
    await env.DB.prepare(`UPDATE orders SET status = 'failed', fail_reason = ?, updated_at = datetime('now') WHERE id = ?`).bind((d.message || d.code || 'confirm failed').slice(0, 200), orderId).run();
    return html(page('Error', `<h1>${en ? 'Payment failed' : '결제에 실패했어요'}</h1><p class="muted">${esc(d.message || d.code || '')}</p>`, en), 400);
  }
  await env.DB.prepare(`UPDATE orders SET status = 'paid', payment_key = ?, paid_at = datetime('now'), updated_at = datetime('now') WHERE id = ?`).bind(paymentKey, orderId).run();
  await applyPaid(env, o);
  return html(page(en ? 'Paid' : '결제 완료', `<h1>✅ ${en ? 'Payment complete' : '결제가 끝났어요'}</h1>
<p>${o.amount.toLocaleString('en-US')}${en ? ' KRW' : '원'}${test ? (en ? ' (test, no charge)' : ' (테스트, 실제 청구 없음)') : ''}</p>
<p class="muted">${en ? 'Your sponsored slot is active. Return to the app.' : '스폰서 노출이 바로 시작돼요. 앱으로 돌아가세요.'}</p>`, en));
}

async function payFail(env, u) {
  const en = isEn(u);
  const id = u.searchParams.get('orderId'), msg = u.searchParams.get('message') || u.searchParams.get('code') || '';
  if (id) await env.DB.prepare(`UPDATE orders SET status = 'failed', fail_reason = ?, updated_at = datetime('now') WHERE id = ? AND status = 'pending'`).bind(msg.slice(0, 200), id).run();
  return html(page('Failed', `<h1>${en ? 'Payment cancelled' : '결제가 취소됐어요'}</h1><p class="muted">${esc(msg)}</p><p class="muted">${en ? 'Return to the app to try again.' : '앱으로 돌아가 다시 시도할 수 있어요.'}</p>`, en));
}

// ---------- 관리 경로(M4 도구) ----------
async function admin(env, req, action, u) {
  const key = req.headers.get('x-admin-key');
  const row = await env.DB.prepare('SELECT sha256 FROM admin_key WHERE id = 1').first();
  if (!row || (await sha256(key)) !== row.sha256) return err('bad key', 401);
  if (action === 'stats') {
    const { results } = await env.DB.prepare(`SELECT tier || '/' || status AS k, count(*) AS c FROM stores GROUP BY 1`).all();
    const one = async (q) => (await env.DB.prepare(q).first()).c;
    return json({
      ...Object.fromEntries(results.map((r) => [r.k, r.c])),
      with_solo_price: await one('SELECT count(*) AS c FROM stores WHERE solo_price IS NOT NULL'),
      keywords: await one('SELECT count(*) AS c FROM place_keywords'),
      gazetteer: await one('SELECT count(*) AS c FROM gazetteer'),
      owners: await one('SELECT count(*) AS c FROM owners'),
      orders_paid: await one(`SELECT count(*) AS c FROM orders WHERE status = 'paid'`),
      registrations_pending: await one(`SELECT count(*) AS c FROM registrations WHERE status = 'pending'`),
      ratings: await one('SELECT count(*) AS c FROM ratings'),
    });
  }
  if (action === 'usage') {  // 어플관리 수집기용 합계(개별 기기 줄은 내보내지 않는다). ?days=30
    const days = Math.max(1, Math.min(365, +u.searchParams.get('days') || 30));
    const since = new Date(Date.now() + 9 * 3600e3 - (days - 1) * 86400e3).toISOString().slice(0, 10);
    const all = async (q, ...a) => (await env.DB.prepare(q).bind(...a).all()).results;
    const tot = (await all('SELECT count(*) AS devices FROM devices'))[0];
    const win = (await all('SELECT count(DISTINCT device_id) AS active_devices, coalesce(sum(seconds), 0) AS seconds, coalesce(sum(opens), 0) AS opens, count(*) AS device_days FROM usage_daily WHERE day >= ?', since))[0];
    return json({
      app: 'honbap', generated_at: new Date().toISOString(), days, since,
      devices_total: tot.devices, owners_total: (await all('SELECT count(*) AS c FROM owners'))[0].c,
      active_devices: win.active_devices, seconds_total: win.seconds, opens_total: win.opens,
      avg_seconds_per_device_day: win.device_days ? Math.round(win.seconds / win.device_days) : 0,
      avg_seconds_per_active_device: win.active_devices ? Math.round(win.seconds / win.active_devices) : 0,
      devices_by_first_country: await all(`SELECT coalesce(first_country, '??') AS country, count(*) AS devices FROM devices GROUP BY 1 ORDER BY 2 DESC`),
      devices_by_last_country: await all(`SELECT coalesce(last_country, '??') AS country, count(*) AS devices FROM devices GROUP BY 1 ORDER BY 2 DESC`),
      owners_by_signup_country: await all(`SELECT coalesce(signup_country, '??') AS country, count(*) AS owners FROM owners GROUP BY 1 ORDER BY 2 DESC`),
      daily: await all('SELECT day, count(*) AS devices, sum(seconds) AS seconds, sum(opens) AS opens FROM usage_daily WHERE day >= ? GROUP BY day ORDER BY day', since),
    });
  }
  if (action === 'partners') {   // ?status=pending(기본)|approved|rejected|all
    const st = u.searchParams.get('status') || 'pending';
    const { results } = await env.DB.prepare(`SELECT p.*, o.email AS owner_email, s.name AS matched_store, s.tier AS matched_tier FROM partner_requests p
      JOIN owners o ON o.id = p.owner_id LEFT JOIN stores s ON s.id = p.store_id WHERE ? = 'all' OR p.status = ? ORDER BY p.created_at LIMIT 200`).bind(st, st).all();
    return json(results);
  }
  if (action === 'qr_make') {
    // {count(≤2000), batch}: 새 스티커 번호를 만든다(헷갈리는 글자 I·O·0·1 제외 6자리).
    const b = await body(req); const n = Math.min(Math.max(parseInt(b.count) || 0, 1), 2000);
    const A = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789', out = [];
    while (out.length < n) {
      const r = crypto.getRandomValues(new Uint8Array(6)); const c = [...r].map((x) => A[x % 32]).join('');
      const ok = await env.DB.prepare('INSERT OR IGNORE INTO qr_codes (code, batch) VALUES (?, ?)').bind(c, String(b.batch || todayKst())).run();
      if (ok.meta.changes) out.push(c);
    }
    return json(out);
  }
  if (action === 'qrs') {
    const { results } = await env.DB.prepare(`SELECT q.*, s.name AS store_name FROM qr_codes q LEFT JOIN stores s ON s.id = q.store_id
      ${u.searchParams.get('linked') ? 'WHERE q.store_id IS NOT NULL' : ''} ORDER BY q.created_at DESC LIMIT 2000`).all();
    return json(results);
  }
  if (action === 'qr_unlink') {
    const b = await body(req);
    await env.DB.prepare('UPDATE qr_codes SET store_id = NULL, owner_id = NULL, label = NULL, linked_at = NULL WHERE code = ?').bind(String(b.code || '')).run();
    return json(null);
  }
  if (action === 'set_partner') {
    // {no, status: approved|rejected|pending, reason?, extracted?, store_id?, name?, address?, lat?, lng?, biz_no?, category?}
    // 승인: store_id 가 있으면 그 가게를 혼밥 인증으로 올리고, 없으면 name·lat·lng 로 새 가게를 만든다(좌표가 없으면 승인만 기록).
    const b = await body(req);
    if (!['approved', 'rejected', 'pending'].includes(b.status)) return err('status');
    const pr = await env.DB.prepare('SELECT * FROM partner_requests WHERE no = ?').bind(String(b.no || '')).first();
    if (!pr) return err('request not found', 404);
    let storeId = b.store_id || pr.store_id || null;
    if (b.status === 'approved') {
      if (storeId) {
        if (!(await env.DB.prepare('SELECT id FROM stores WHERE id = ?').bind(storeId).first())) return err('store not found', 404);
        await env.DB.prepare(`UPDATE stores SET tier = 'certified', owner_id = ?, kind = ?, biz_no = coalesce(?, biz_no), joined_at = coalesce(joined_at, ?), status = 'published' WHERE id = ?`)
          .bind(pr.owner_id, pr.kind, b.biz_no || null, todayKst(), storeId).run();
      } else if (b.name && b.lat != null && b.lng != null) {
        storeId = crypto.randomUUID();
        await env.DB.prepare(`INSERT INTO stores (id, name, category, address, lat, lng, tier, kind, biz_no, founding, joined_at, status, owner_id)
          VALUES (?, ?, ?, ?, ?, ?, 'certified', ?, ?, 1, ?, 'published', ?)`).bind(storeId, String(b.name).slice(0, 60), b.category || null, b.address || null,
          b.lat, b.lng, pr.kind, b.biz_no || null, todayKst(), pr.owner_id).run();
      }
    }
    await env.DB.prepare(`UPDATE partner_requests SET status = ?, reason = ?, store_id = ?, store_name = coalesce(?, store_name), address = coalesce(?, address),
      extracted = coalesce(?, extracted), decided_at = datetime('now') WHERE id = ?`).bind(b.status, b.reason ? String(b.reason).slice(0, 200) : null, storeId,
      b.name || null, b.address || null, b.extracted ? JSON.stringify(b.extracted) : null, pr.id).run();
    return json({ no: pr.no, status: b.status, store_id: storeId });
  }
  if (action === 'reports')
    return json((await env.DB.prepare(`SELECT r.store_id, s.name, r.reason, count(*) AS n FROM reports r JOIN stores s ON s.id = r.store_id GROUP BY 1, 2, 3 ORDER BY n DESC`).all()).results);
  if (action === 'pending_registrations') {
    const { results } = await env.DB.prepare(`SELECT * FROM registrations WHERE status IN ('pending', 'error') ORDER BY created_at LIMIT 20`).all();
    return json(results.map((r) => ({ ...r, biz_doc_path: r.biz_doc_key, menu_photo_paths: JSON.parse(r.menu_photo_keys || '[]'),
      cuisines: JSON.parse(r.cuisines || '[]'), drinks: JSON.parse(r.drinks || '[]') })));
  }
  if (action === 'set_registration') {
    const b = await body(req);
    const reg = await env.DB.prepare('SELECT * FROM registrations WHERE id = ?').bind(b.id).first();
    if (!reg) return err('registration not found', 404);
    let storeId = null;
    if (b.status === 'approved') {
      storeId = crypto.randomUUID();
      const cu = JSON.parse(reg.cuisines || '[]'), dr = JSON.parse(reg.drinks || '[]');
      await env.DB.prepare(`INSERT INTO stores (id, name, category, address, lat, lng, tier, kind, cuisines, cuisine_mask, drinks, drink_mask,
        share_policy, share_note, solo_note, biz_no, founding, joined_at, status, menu_photos, owner_id)
        VALUES (?, ?, ?, ?, ?, ?, 'certified', ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, ?, ?, ?, ?)`).bind(storeId, b.name || reg.name, b.category || null,
        b.address || null, b.lat ?? null, b.lng ?? null, reg.kind, reg.cuisines, mask(CUISINES, cu), reg.drinks, mask(DRINKS, dr),
        reg.share_policy, reg.share_note, reg.solo_note, b.biz_no || null, todayKst(), b.lat == null ? 'draft' : 'published',
        JSON.stringify(b.menu_photos || []), reg.owner_id || null).run();
    }
    await env.DB.prepare(`UPDATE registrations SET status = ?, extracted = coalesce(?, extracted), nts_result = coalesce(?, nts_result),
      reject_reason = ?, store_id = coalesce(?, store_id), updated_at = datetime('now') WHERE id = ?`).bind(b.status,
      b.extracted ? JSON.stringify(b.extracted) : null, b.nts_result ? JSON.stringify(b.nts_result) : null, b.reject_reason || null, storeId, b.id).run();
    return json({ id: b.id, status: b.status, store_id: storeId });
  }
  if (action === 'biz') {
    // GET /admin/biz?key=reg/… → 비공개 사진 원본
    const obj = await env.BIZ.get(u.searchParams.get('key') || '');
    if (!obj) return err('not found', 404);
    return new Response(obj.body, { headers: { 'content-type': obj.httpMetadata?.contentType || 'image/jpeg' } });
  }
  if (action === 'publish_menu') {
    // {src: 'reg/…/menu_0.jpg', dst: '<사업자번호>/menu_0.jpg'} → 공개 버킷으로 복사, 공개 URL 반환
    const b = await body(req);
    const obj = await env.BIZ.get(b.src || '');
    if (!obj || !/^[0-9a-zA-Z/_.-]{3,120}$/.test(b.dst || '')) return err('bad src/dst');
    await env.FILES.put(`menus/${b.dst}`, obj.body, { httpMetadata: { contentType: obj.httpMetadata?.contentType || 'image/jpeg' } });
    return json({ url: `${env.FILES_BASE}/menus/${b.dst}` });
  }
  if (action === 'set_config') {
    // {k, v} — 토스 키(toss_client_key/toss_secret_key) 등. v 가 빈 문자열이면 삭제
    const b = await body(req);
    if (!/^[a-z_]{2,40}$/.test(b.k || '')) return err('k');
    if (b.v) await env.DB.prepare('INSERT INTO config (k, v) VALUES (?, ?) ON CONFLICT (k) DO UPDATE SET v = excluded.v').bind(b.k, String(b.v)).run();
    else await env.DB.prepare('DELETE FROM config WHERE k = ?').bind(b.k).run();
    return json({ k: b.k, set: !!b.v });
  }
  if (action === 'set_product') {
    const b = await body(req);
    const r = await env.DB.prepare('UPDATE products SET price = coalesce(?, price), active = coalesce(?, active), name = coalesce(?, name), name_en = coalesce(?, name_en) WHERE id = ?')
      .bind(b.price ?? null, b.active == null ? null : b.active ? 1 : 0, b.name || null, b.name_en || null, b.id).run();
    return json({ changed: r.meta.changes });
  }
  if (action === 'orders')
    return json((await env.DB.prepare(`SELECT o.*, w.email, s.name AS store_name FROM orders o JOIN owners w ON w.id = o.owner_id LEFT JOIN stores s ON s.id = o.store_id ORDER BY o.created_at DESC LIMIT 200`).all()).results);
  return err('unknown action', 404);
}

// ───── 음식 사전: 가게 이름·업종에서 음식을 찾아 그림과 설명을 준다(같은 음식의 다른 표기는 대표 이름으로 묶음) ─────
const DISH_LANGS = ['en', 'zh', 'zh_tw', 'ja', 'vi', 'th', 'id', 'es', 'fr', 'ru', 'ar', 'ms', 'fil', 'my', 'km', 'lo', 'hi', 'uz', 'kk', 'mn', 'tr', 'fa', 'pt', 'it', 'de', 'nl', 'pl', 'hu', 'el'];
function dishLang(u) {
  const l = (u.searchParams.get('dl') || u.searchParams.get('lang') || 'en').replace('-', '_').toLowerCase();
  if (l === 'zh_hant' || l === 'zh_tw' || l === 'zh_hk') return 'zh_tw';
  const b = l.split('_')[0];
  return b === 'ko' ? 'ko' : (DISH_LANGS.includes(b) ? b : 'en');
}
function findDishes(text, max, out = []) {
  let t = String(text || '').replace(/[\s·\/(),]+/g, '');
  for (const [k, m] of DISH_KEYS) {
    if (out.length >= max) break;
    const i = t.indexOf(k);
    if (i < 0) continue;
    t = t.slice(0, i) + '\u0000'.repeat(k.length) + t.slice(i + k.length);   // 긴 이름이 잡은 자리는 짧은 이름이 다시 못 잡게
    if (m && !out.includes(m)) out.push(m);   // m 이 null = 막는 표기(route_block.txt)
  }
  return out;
}
async function dishRows(env, u, names) {
  if (!names.length) return [];
  const lang = dishLang(u);
  const { results } = await env.DB.prepare(`SELECT name, img, data FROM foods WHERE name IN (${names.map(() => '?').join(',')})`).bind(...names).all();
  const by = Object.fromEntries(results.map((r) => [r.name, r]));
  return names.filter((n) => by[n] && by[n].data).map((n) => {
    const r = by[n], d = JSON.parse(r.data);
    return {
      name: n,
      local: lang === 'ko' ? n : (d.names[lang] || d.names.en),
      summary: d.sums[lang] || d.sums.en,
      img: r.img ? `${u.origin}/foods/img/${r.img}.jpg` : null,
      scene: EATS[n] ? `${u.origin}/files/foods/eat/${EATS[n]}.jpg` : null,
    };
  });
}
// GET /stores/<id>/dishes?dl=<언어>: 그 가게의 대표 음식(이름·업종에서 찾은 것, 3개까지)
async function storeDishes(env, u, id) {
  const s = await env.DB.prepare('SELECT name, category FROM stores WHERE id = ?').bind(id).first();
  if (!s) return json([]);
  const names = findDishes(s.name, 3);
  if (names.length < 3) findDishes(s.category, 3, names);
  return json(await dishRows(env, u, names), 200, { 'cache-control': 'public, max-age=3600' });
}
// GET /foods?q=<음식 이름>&dl=<언어>: 사전에서 한 음식(다른 표기도 받음)
async function foodLookup(env, u) {
  const q = (u.searchParams.get('q') || '').replace(/\s+/g, '').slice(0, 40);
  if (!q) return json([]);
  const r = await env.DB.prepare('SELECT main FROM foods WHERE key = ? LIMIT 1').bind(q).first();
  const names = r ? [r.main] : findDishes(q, 1);
  return json(await dishRows(env, u, names), 200, { 'cache-control': 'public, max-age=3600' });
}
// GET /files/<menus|foods>/…: 공개 버킷(honbap-files)의 파일
async function publicFile(env, key) {
  const o = await env.FILES.get(key);
  if (!o) return new Response('not found', { status: 404 });
  return new Response(o.body, { headers: { 'content-type': o.httpMetadata?.contentType || 'image/jpeg', 'cache-control': 'public, max-age=86400', 'access-control-allow-origin': '*' } });
}
async function foodImage(env, no) {
  const o = await env.FILES.get(`foods/${no}.jpg`);
  if (!o) return new Response('not found', { status: 404 });
  return new Response(o.body, { headers: { 'content-type': 'image/jpeg', 'cache-control': 'public, max-age=2592000', 'access-control-allow-origin': '*' } });
}

// ── 보조 서버(M6, Cloudflare 가 안 될 때만 쓰는 사본 — tools/backup/README.md) ──────────────────
// wrangler.backup.toml 의 BACKUP="1" 일 때만 동작한다. 본 서버(BACKUP 없음)에서는 아무 일도 하지 않는다.
// 읽기는 전부 그대로, 쓰기는 기기 ID 로 하는 가벼운 것 5가지만 받아 사본 DB 에 넣고 backup_journal 에 적어 둔다
// (본 서버가 돌아오면 tools/backup/sync.sh 가 그대로 다시 보낸다). 로그인·가입·결제·사진 올리기·관리는 받지 않는다.
const BACKUP_WRITES = new Set(['/rate', '/report', '/visit', '/usage', '/profile']);
async function backupGate(req, env, u, p) {
  const keyOk = env.BACKUP_KEY && req.headers.get('x-backup-key') === env.BACKUP_KEY;
  if (p.startsWith('/backup/')) {
    if (!keyOk) return err('not found', 404);
    if (req.method === 'PUT' && p === '/backup/file') {   // 그림 사본 넣기(sync.sh)
      const key = u.searchParams.get('key') || '';
      if (!/^(foods|menus)\/[\w.\/-]{1,200}$/.test(key) || key.includes('..')) return err('bad key', 400);
      await env.FILES.put(key, await req.arrayBuffer(), { httpMetadata: { contentType: req.headers.get('content-type') || 'image/jpeg' } });
      return json({ ok: true });
    }
    if (req.method === 'GET' && p === '/backup/has') return json({ has: !!(await env.FILES.head(u.searchParams.get('key') || '')) });
    if (req.method === 'GET' && p === '/backup/journal')
      return json((await env.DB.prepare('SELECT id, path, body, at FROM backup_journal ORDER BY id LIMIT 500').all()).results);
    if (req.method === 'POST' && p === '/backup/journal/done') {
      const b = await body(req);
      await env.DB.prepare('DELETE FROM backup_journal WHERE id <= ?').bind(Number(b.upto) || 0).run();
      return json({ ok: true });
    }
    return err('not found', 404);
  }
  if (p.startsWith('/admin')) return err('not found', 404);
  if (req.method === 'POST') {
    if (!BACKUP_WRITES.has(p)) return err('backup_readonly', 503);
    const text = await req.clone().text();
    if (text.length > 20000) return err('too large', 413);
    await env.DB.prepare('CREATE TABLE IF NOT EXISTS backup_journal (id INTEGER PRIMARY KEY AUTOINCREMENT, path TEXT NOT NULL, body TEXT NOT NULL, at TEXT NOT NULL)').run();
    await env.DB.prepare('INSERT INTO backup_journal (path, body, at) VALUES (?, ?, ?)').bind(p, text, new Date().toISOString()).run();
  }
  return null;
}

export default {
  async fetch(req, env) {
    const u = new URL(req.url);
    const p = u.pathname.replace(/\/+$/, '') || '/';
    if (env.BACKUP === '1') {
      if (env.PUBLIC_BASE) { const pb = new URL(env.PUBLIC_BASE); u.protocol = pb.protocol; u.host = pb.host; u.port = pb.port; }   // 그림 주소가 바깥 주소로 나가게
      try { const r = await backupGate(req, env, u, p); if (r) return r; } catch (e) { return err(String(e && e.message || e), 500); }
    }
    if (req.method === 'OPTIONS')
      return new Response(null, { headers: { 'access-control-allow-origin': '*', 'access-control-allow-methods': 'GET,POST', 'access-control-allow-headers': 'content-type,authorization' } });
    try {
      if (req.method === 'GET') {
        if (p === '/') return json({ ok: true, service: 'honbap-api', ...(env.BACKUP === '1' ? { backup: true } : {}) });
        if (p === '/stores') return storesBbox(env, u);
        if (/^\/stores\/[^/]+\/ratings\/countries$/.test(p)) return ratingsByCountry(env, p.split('/')[2]);
        if (p === '/stores/search') return search(env, u);
        if (/^\/stores\/[^/]+\/dishes$/.test(p)) return storeDishes(env, u, p.split('/')[2]);
        if (p === '/foods') return foodLookup(env, u);
        if (/^\/files\/(menus|foods)\/[\w.\/-]{1,200}$/.test(p) && !p.includes('..')) return publicFile(env, p.slice(7));
        if (/^\/foods\/img\/\d+\.jpg$/.test(p)) return foodImage(env, p.split('/')[3].replace('.jpg', ''));
        if (p === '/geo/search') return geoSearch(env, u);
        let m = p.match(/^\/stores\/([0-9a-f-]{8,40})\/menus$/i);
        if (m) return menus(env, m[1]);
        m = p.match(/^\/me\/(ratings|visits|status|registrations)$/);
        if (m) return me(env, m[1], u);
        if (p === '/nearest') return nearest(env, u);
        if (p === '/recommend') return recommend(env, u);
        if (p === '/places') return places(env, u);
        m = p.match(/^\/q\/([^/]+)\/(qr\.svg|print)$/i);
        if (m) return qrSub(env, req, u, m[1].toUpperCase(), m[2].toLowerCase());
        if (/^\/q\//i.test(p)) return qrOpen(env, p.slice(3).replace(/\/$/, '').toUpperCase(), req, u);
        if (p === '/admin/biz') return admin(env, req, 'biz', u);
        if (p === '/pay/products') return productsOut(env);
        if (p === '/auth/providers') return authProviders(env);
        m = p.match(/^\/auth\/oauth\/(google|kakao|naver)\/(start|callback)$/);
        if (m) return m[2] === 'start' ? ((await limited(env, req, 'login', 20, 'hour')) ? tooMany() : oauthStart(env, u, m[1])) : oauthCallback(env, u, m[1], req);
        m = p.match(/^\/pay\/checkout\/([0-9a-f-]{36})$/);
        if (m) return checkout(env, u, m[1]);
        if (p === '/pay/success') return paySuccess(env, u);
        if (p === '/pay/fail') return payFail(env, u);
        if (p === '/auth/me' || p === '/owner/menus' || p.startsWith('/pay/order/')) {
          const own = await ownerOf(env, req);
          if (!own) return err('login required', 401);
          if (p === '/auth/me') return ownerMe(env, own);
          if (p === '/owner/menus') return ownerMenus(env, own, u);
          m = p.match(/^\/pay\/order\/([0-9a-f-]{36})$/);
          if (m) return orderOut(env, own, m[1]);
        }
      }
      if (req.method === 'POST') {
        if (p === '/rate') return (await limited(env, req, 'rate', 60)) ? tooMany() : rate(env, await body(req));
        if (p === '/report') return (await limited(env, req, 'report', 10)) ? tooMany() : report(env, await body(req));
        if (p === '/visit') return (await limited(env, req, 'visit', 200)) ? tooMany() : visit(env, await body(req));
        if (p === '/me/delete') return (await limited(env, req, 'medel', 10)) ? tooMany() : deleteMine(env, await body(req));
        if (p === '/usage') return usage(env, req, await body(req));
        if (p === '/profile') return profile(env, await body(req));
        if (p === '/register') return (await limited(env, req, 'register', 10)) ? tooMany() : register(env, req);
        if (p === '/ads') return (await limited(env, req, 'ads', 10)) ? tooMany() : ads(env, req, await body(req));
        if (p === '/auth/signup') return (await limited(env, req, 'signup', 5)) ? tooMany() : signup(env, await body(req), req);
        if (p === '/auth/login') {
          const b = await body(req);   // 주소당 시간에 20번, 계정당 시간에 10번까지
          if ((await limited(env, req, 'login', 20, 'hour')) || (await limited(env, req, 'loginid', 10, 'hour', String(b.email || '').trim().toLowerCase()))) return tooMany();
          return login(env, b, req);
        }
        if (p === '/auth/social') return (await limited(env, req, 'login', 20)) ? tooMany() : socialLogin(env, await body(req), req);
        if (p === '/auth/oauth/finish') return oauthFinish(env, await body(req));
        if (p === '/auth/logout') return logout(env, req);
        if (p === '/auth/delete') return deleteAccount(env, req);
        if (/^\/q\/[^/]+\/link$/i.test(p)) return (await limited(env, req, 'qrpin', 40)) ? tooMany() : qrWebLink(env, req, p.split('/')[2].toUpperCase());
        if (p === '/qr/link') {
          const own = await ownerOf(env, req);
          if (!own) return err('login required', 401);
          return (await limited(env, req, 'qrlink', 60)) ? tooMany() : qrLink(env, own, await body(req));
        }
        if (p === '/qr/create' || p === '/owner/menus') {
          const own = await ownerOf(env, req);
          if (!own) return err('login required', 401);
          if (p === '/qr/create') return (await limited(env, req, 'qrmake', 60)) ? tooMany() : qrCreate(env, own, await body(req));
          return (await limited(env, req, 'menusave', 200)) ? tooMany() : ownerMenusSave(env, own, await body(req), u);
        }
        if (p === '/partner/attach') {
          const own = await ownerOf(env, req);
          if (!own) return err('login required', 401);
          return (await limited(env, req, 'partner', 30)) ? tooMany() : partnerAttach(env, own, req);
        }
        if (p === '/partner/request') {
          const own = await ownerOf(env, req);
          if (!own) return err('login required', 401);
          return (await limited(env, req, 'partner', 10)) ? tooMany() : partnerRequest(env, own, req);
        }
        if (p === '/pay/order') {
          const own = await ownerOf(env, req);
          if (!own) return err('login required', 401);
          return createOrder(env, own, await body(req), u);
        }
        const m = p.match(/^\/admin\/([a-z_]+)$/);
        if (m) return admin(env, req, m[1], u);
      }
      return err('not found', 404);
    } catch (e) {
      console.error(p, e && e.stack || e);
      return err('server error', 500);
    }
  },
};
