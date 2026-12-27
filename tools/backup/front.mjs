// 보조 서버 앞문(M6): 바깥(Tailscale Funnel)에서 오는 요청은 여기(127.0.0.1:8794)만 거친다.
// wrangler dev 는 개발용이라 /cdn-cgi/* 에 사본 DB 를 들여다보는 도구가 열려 있다 → 바깥에서는 절대 닿지 않게 막는다.
// 허용: GET/POST/OPTIONS, 서버가 실제로 쓰는 경로(ALLOW)만. 경로에 % 인코딩·'..'·'//' 가 있으면 404. /cdn-cgi · /backup · /admin 은 닿지 않는다.
import http from 'node:http';
const UP = { host: '127.0.0.1', port: 8793 };
const ALLOW = /^\/((stores|foods|files|geo|me|nearest|recommend|places|q|pay|auth|rate|report|visit|usage|profile|register|ads|qr|partner)(\/[\w.\-\/]*)?)?$/;   // 이 밖의 경로는 전부 404
const MAX = 12 * 1024 * 1024;
http.createServer((req, res) => {
  let path;
  const raw = String(req.url || '').split('?')[0];
  try { path = decodeURIComponent(raw); } catch { path = '!'; }
  if (!ALLOW.test(path) || raw.includes('%') || path.includes('..') || path.includes('//') || !['GET', 'POST', 'OPTIONS'].includes(req.method) || Number(req.headers['content-length'] || 0) > MAX) {
    res.writeHead(404, { 'content-type': 'application/json' }); res.end('{"error":"not found"}'); return;
  }
  const headers = { ...req.headers, host: `localhost:${UP.port}` };
  delete headers['x-backup-key']; delete headers['cf-connecting-ip'];
  const fwd = String(req.headers['x-forwarded-for'] || '').split(',').pop().trim();
  if (/^[0-9a-f.:]{3,45}$/i.test(fwd)) headers['cf-connecting-ip'] = fwd;
  delete headers['authorization'];   // 보조 서버는 로그인이 필요한 일을 하지 않는다
  const up = http.request({ ...UP, method: req.method, path: req.url, headers }, (r) => { res.writeHead(r.statusCode, r.headers); r.pipe(res); });
  up.setTimeout(30000, () => up.destroy());
  up.on('error', () => { if (!res.headersSent) res.writeHead(502, { 'content-type': 'application/json' }); res.end('{"error":"backup down"}'); });
  req.pipe(up);
}).listen(8794, '127.0.0.1');
