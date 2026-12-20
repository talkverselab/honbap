// App Store Connect API 호출 도구. 키는 Doppler keys/prd 의 ASC_API_* (값을 화면에 내지 않는다).
//   doppler run -p keys -c prd --no-check-version -- node tools/asc.mjs GET /v1/apps
//   … node tools/asc.mjs POST /v1/x '<json>'   (PATCH·DELETE 도 같음)
import crypto from 'node:crypto';
const { ASC_API_KEY_ID: kid, ASC_API_ISSUER_ID: iss, ASC_API_P8_B64: p8 } = process.env;
const b64 = (o) => Buffer.from(JSON.stringify(o)).toString('base64url');
export function token() {
  const now = Math.floor(Date.now() / 1000);
  const head = b64({ alg: 'ES256', kid, typ: 'JWT' }) + '.' + b64({ iss, iat: now, exp: now + 900, aud: 'appstoreconnect-v1' });
  const sig = crypto.sign('sha256', Buffer.from(head), { key: Buffer.from(p8, 'base64').toString(), dsaEncoding: 'ieee-p1363' });
  return head + '.' + sig.toString('base64url');
}
export async function asc(method, path, body) {
  const r = await fetch(path.startsWith('http') ? path : 'https://api.appstoreconnect.apple.com' + path, {
    method, headers: { authorization: 'Bearer ' + token(), 'content-type': 'application/json' }, body: body ? JSON.stringify(body) : undefined });
  const t = await r.text();
  let j; try { j = t ? JSON.parse(t) : {}; } catch { j = { raw: t }; }
  if (!r.ok) throw Object.assign(new Error(method + ' ' + path + ' ' + r.status + ' ' + JSON.stringify(j.errors?.map((e) => e.detail + (e.source ? ' ' + JSON.stringify(e.source) : '')) ?? j).slice(0, 900)), { status: r.status });
  return j;
}
if (import.meta.url === 'file://' + process.argv[1]) {
  const [, , m, p, b] = process.argv;
  asc(m, p, b && JSON.parse(b)).then((j) => console.log(JSON.stringify(j, null, 1).slice(0, 6000)), (e) => { console.error(e.message); process.exit(1); });
}
