// 혼술혼밥 API (Supabase RPC·뷰 대체). D1 `honbap-db`, R2 `honbap-biz`(비공개)·`honbap-files`(공개).
// 앱 = 기기 ID(로그인 없음) — 표 직접 접근 없이 아래 경로만. 관리 = 헤더 X-Admin-Key(sha256 이 admin_key 와 같아야 함).
// 대량 적재(가게·키워드·메뉴·폐업)는 M4 도구가 `wrangler d1 execute --file` 로 직접 한다(D1 요청당 쿼리·바인딩 한도 때문).

const CUISINES = ['korean', 'chinese', 'japanese', 'western', 'snack', 'meat', 'chicken', 'burger_pizza', 'asian', 'cafe', 'bar'];
const DRINKS = ['soju', 'beer', 'makgeolli', 'wine', 'whisky', 'sake', 'cocktail'];
const mask = (list, names) => (names || []).reduce((m, n) => (list.indexOf(n) >= 0 ? m | (1 << list.indexOf(n)) : m), 0);

const json = (data, status = 200, extra = {}) =>
  new Response(JSON.stringify(data), {
    status,
    headers: { 'content-type': 'application/json; charset=utf-8', 'access-control-allow-origin': '*', ...extra },
  });
const err = (msg, status = 400) => json({ error: msg }, status);
const todayKst = () => new Date(Date.now() + 9 * 3600e3).toISOString().slice(0, 10);
const DEVICE = /^[0-9a-zA-Z_-]{8,64}$/;

// 뷰 honbap_store_summary 와 같은 모양으로
function storeOut(r) {
  const n = r.n1 + r.n2 + r.n4 + r.n5;
  const sum = r.n1 + 2 * r.n2 + 4 * r.n4 + 5 * r.n5;
  return {
    id: r.id, name: r.name, category: r.category, address: r.address, lat: r.lat, lng: r.lng,
    tier: r.tier, kind: r.kind, cuisines: JSON.parse(r.cuisines || '[]'), drinks: JSON.parse(r.drinks || '[]'),
    solo_price: r.solo_price, menu_photos: JSON.parse(r.menu_photos || '[]'), source_url: r.source_url,
    share_policy: r.share_policy, share_note: r.share_note, solo_note: r.solo_note, naver_place_id: r.naver_place_id,
    brand: r.brand, founding: !!r.founding, joined_at: r.joined_at,
    is_ad: !!(r.ad_until && r.ad_until >= todayKst()),
    rating_count: n, n_two_down: r.n1, n_one_down: r.n2, n_one_up: r.n4, n_two_up: r.n5,
    avg_score: n ? Math.round((sum / n) * 100) / 100 : null,
    rank_score: Math.round(((sum + 3 * 5) / (n + 5)) * 1000) / 1000,
    reports_no_solo: r.reports_no_solo,
  };
}
const rankOf = (r) => (r.n1 + 2 * r.n2 + 4 * r.n4 + 5 * r.n5 + 15) / (r.n1 + r.n2 + r.n4 + r.n5 + 5);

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
const won = (v) => Math.round(v).toLocaleString('en-US') + '원';
const AGE = { '10s': '10대', '20s': '20대', '30s': '30대', '40s': '40대', '50s': '50대', '60s+': '60대 이상' };

async function body(req) {
  try { return await req.json(); } catch { return {}; }
}
async function sha256(s) {
  const b = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(s || ''));
  return [...new Uint8Array(b)].map((x) => x.toString(16).padStart(2, '0')).join('');
}

// ---------- 앱 경로 ----------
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
  results.sort((x, y) => rankOf(y) - rankOf(x));
  return json(results.slice(0, 300).map(storeOut));
}

async function search(env, u) {
  const q = (u.searchParams.get('q') || '').trim().replace(/[%_]/g, '');
  if (!q) return json([]);
  const { results } = await env.DB.prepare(`${PUBLISHED} AND name LIKE ? LIMIT 200`).bind(`%${q}%`).all();
  results.sort((x, y) => rankOf(y) - rankOf(x));
  return json(results.slice(0, 50).map(storeOut));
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
  // 자동 등록·후보 가게는 같은 사유 신고 3건이면 숨김(인증 가게는 사람이 본다)
  if (n >= 3 && ['franchise', 'candidate'].includes(st.tier) && st.status === 'published' && reason !== 'other') {
    if (reason === 'no_solo') await env.DB.prepare(`UPDATE stores SET status = 'draft', updated_at = datetime('now') WHERE id = ?`).bind(store).run();
    else await env.DB.prepare(`UPDATE stores SET status = 'closed', closed_at = ?, updated_at = datetime('now') WHERE id = ?`).bind(todayKst(), store).run();
  }
  return json(n);
}

async function visit(env, b) {
  const { p_device: dev, p_store: store, p_source: source = 'gps', p_removed: removed = false } = b;
  if (!DEVICE.test(dev || '') || !store) return err('bad input');
  await env.DB.prepare(`INSERT INTO visits (device_id, store_id, visited_on, source, removed) VALUES (?, ?, ?, ?, ?)
    ON CONFLICT (device_id, store_id, visited_on) DO UPDATE SET removed = excluded.removed, source = excluded.source`)
    .bind(dev, store, todayKst(), source === 'manual' ? 'manual' : 'gps', removed ? 1 : 0).run();
  // 해제는 그날 기록만이 아니라 그 가게의 모든 기록에
  if (removed) await env.DB.prepare('UPDATE visits SET removed = 1 WHERE device_id = ? AND store_id = ?').bind(dev, store).run();
  return json(null);
}

async function me(env, what, dev) {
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
    return json({ points: p.results[0].v, ratings: n, visits: v.results[0].v,
      badge: n >= 50 ? '혼밥 고수' : n >= 20 ? '혼밥 단골' : n >= 5 ? '혼밥 입문' : null });
  }
  return err('not found', 404);
}

async function profile(env, b) {
  const { p_device: dev, p_gender: g, p_age_band: a } = b;
  if (!DEVICE.test(dev || '')) return err('device');
  await env.DB.prepare(`INSERT INTO profiles (device_id, gender, age_band) VALUES (?, ?, ?)
    ON CONFLICT (device_id) DO UPDATE SET gender = excluded.gender, age_band = excluded.age_band, updated_at = datetime('now')`)
    .bind(dev, ['f', 'm'].includes(g) ? g : null, AGE[a] ? a : null).run();
  return json(null);
}

async function nearest(env, u) {
  const lat = +u.searchParams.get('lat'), lng = +u.searchParams.get('lng'), m = Math.min(+u.searchParams.get('m') || 250, 1000);
  const { results } = await env.DB.prepare(`SELECT id, name, tier, kind, lat, lng FROM stores WHERE status = 'published'
    AND lat BETWEEN ? AND ? AND lng BETWEEN ? AND ?`).bind(lat - 0.01, lat + 0.01, lng - 0.012, lng + 0.012).all();
  const out = results.map((s) => ({ id: s.id, name: s.name, tier: s.tier, kind: s.kind, m: Math.round(km(lat, lng, s.lat, s.lng) * 1000) }))
    .filter((s) => s.m <= m).sort((x, y) => x.m - y.m);
  return json(out.slice(0, +u.searchParams.get('limit') || 5));
}

// 추천: 소비 패턴 3.0 → 거리 2.5 → 평점 2.0 → 간 곳 ±1 → 비슷한 성별·나이대 1.5, 광고 먼저. (Supabase honbap_recommend 와 같은 식)
async function recommend(env, u) {
  const dev = u.searchParams.get('device') || '';
  const lat = +u.searchParams.get('lat'), lng = +u.searchParams.get('lng');
  if (!isFinite(lat) || !isFinite(lng)) return err('lat,lng');
  const cuisines = (u.searchParams.get('cuisines') || '').split(',').filter(Boolean);
  const kind = u.searchParams.get('kind');
  const surprise = u.searchParams.get('surprise') === 'true';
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
  const pool = cand.results.map((s) => ({ s, d: km(lat, lng, s.lat, s.lng) })).filter((x) => x.d <= 3);
  if (!pool.length) return json([]);
  const ids = pool.map((x) => x.s.id);
  // 간 곳·비슷한 이용자 수는 후보에 대해서만(최대 3000 → 100개씩 나눠 조회)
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
    if (myPrice != null && s.solo_price != null && Math.abs(s.solo_price - myPrice) / myPrice < 0.25) reasons.push(`평소 드시는 가격대(${won(myPrice)})와 비슷해요`);
    if (d < 0.4) reasons.push(`걸어서 ${Math.max(1, Math.round((d * 1000) / 70))}분`);
    else if (d < 1.5) reasons.push(`${d.toFixed(1)}km`);
    if (o.rating_count >= 5 && o.n_two_up / o.rating_count >= 0.5) reasons.push(`친구를 데려올 가게 ${Math.round((100 * o.n_two_up) / o.rating_count)}%`);
    if (visited.has(s.id)) reasons.push('전에 가셨던 곳');
    if (simN >= 3) reasons.push(`${AGE[me_.age_band] || ''}${me_.gender === 'f' ? ' 여성' : me_.gender === 'm' ? ' 남성' : ''}이 자주 가요`);
    return { ...o, km: Math.round(d * 1000) / 1000, score: Math.round(score * 1000) / 1000, reasons };
  });
  out.sort((x, y) => (y.is_ad - x.is_ad) || (y.score - x.score));
  return json(out.slice(0, limit));
}

async function register(env, req) {
  const f = await req.formData().catch(() => null);
  if (!f) return err('multipart');
  const dev = f.get('device') || '', name = (f.get('name') || '').trim();
  if (!DEVICE.test(dev) || !name) return err('device·name');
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
  const r = await env.DB.prepare(`INSERT INTO registrations (device_id, biz_doc_key, menu_photo_keys, name, kind, cuisines, drinks, share_policy, share_note, solo_note, phone)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) RETURNING id`).bind(dev, `${dir}/biz.jpg`, JSON.stringify(menuKeys), name.slice(0, 60), kind,
    arr('cuisines', CUISINES), arr('drinks', DRINKS), share, (f.get('share_note') || '').slice(0, 200) || null,
    (f.get('solo_note') || '').slice(0, 200) || null, (f.get('phone') || '').slice(0, 40) || null).first();
  return json(r.id);
}

async function ads(env, b) {
  const { p_device: dev, p_store: store, p_store_name: sn, p_plan: plan, p_months: months, p_contact: contact, p_note: note } = b;
  if (!DEVICE.test(dev || '') || !['top_local', 'top_solo', 'coupon', 'insta'].includes(plan)) return err('bad input');
  const r = await env.DB.prepare(`INSERT INTO ad_requests (device_id, store_id, store_name, plan, months, contact, note) VALUES (?, ?, ?, ?, ?, ?, ?) RETURNING id`)
    .bind(dev, store || null, (sn || '').slice(0, 60), plan, Math.min(Math.max(+months || 1, 1), 12), (contact || '').slice(0, 80), (note || '').slice(0, 500)).first();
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
      registrations_pending: await one(`SELECT count(*) AS c FROM registrations WHERE status = 'pending'`),
      ratings: await one('SELECT count(*) AS c FROM ratings'),
    });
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
        share_policy, share_note, solo_note, biz_no, founding, joined_at, status, menu_photos)
        VALUES (?, ?, ?, ?, ?, ?, 'certified', ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, ?, ?, ?)`).bind(storeId, b.name || reg.name, b.category || null,
        b.address || null, b.lat ?? null, b.lng ?? null, reg.kind, reg.cuisines, mask(CUISINES, cu), reg.drinks, mask(DRINKS, dr),
        reg.share_policy, reg.share_note, reg.solo_note, b.biz_no || null, todayKst(), b.lat == null ? 'draft' : 'published',
        JSON.stringify(b.menu_photos || [])).run();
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
  return err('unknown action', 404);
}

export default {
  async fetch(req, env) {
    const u = new URL(req.url);
    const p = u.pathname.replace(/\/+$/, '') || '/';
    if (req.method === 'OPTIONS')
      return new Response(null, { headers: { 'access-control-allow-origin': '*', 'access-control-allow-methods': 'GET,POST', 'access-control-allow-headers': 'content-type' } });
    try {
      if (req.method === 'GET') {
        if (p === '/') return json({ ok: true, service: 'honbap-api' });
        if (p === '/stores') return storesBbox(env, u);
        if (p === '/stores/search') return search(env, u);
        let m = p.match(/^\/stores\/([0-9a-f-]{8,40})\/menus$/i);
        if (m) return menus(env, m[1]);
        m = p.match(/^\/me\/(ratings|visits|status|registrations)$/);
        if (m) return me(env, m[1], u.searchParams.get('device'));
        if (p === '/nearest') return nearest(env, u);
        if (p === '/recommend') return recommend(env, u);
        if (p === '/places') return places(env, u);
        if (p === '/admin/biz') return admin(env, req, 'biz', u);
      }
      if (req.method === 'POST') {
        if (p === '/rate') return rate(env, await body(req));
        if (p === '/report') return report(env, await body(req));
        if (p === '/visit') return visit(env, await body(req));
        if (p === '/profile') return profile(env, await body(req));
        if (p === '/register') return register(env, req);
        if (p === '/ads') return ads(env, await body(req));
        const m = p.match(/^\/admin\/([a-z_]+)$/);
        if (m) return admin(env, req, m[1], u);
      }
      return err('not found', 404);
    } catch (e) {
      return err(String(e && e.message || e), 500);
    }
  },
};
