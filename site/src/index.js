// honbob.app: 정적 홈페이지 + /q/<번호>(QR 스티커)는 혼밥 API Worker 로 넘긴다.
export default {
  async fetch(req, env) {
    const u = new URL(req.url);
    if (u.pathname.startsWith('/q/')) return env.API.fetch(new Request('https://honbap-api' + u.pathname, { method: 'GET', headers: req.headers }));
    return env.ASSETS.fetch(req);
  },
};
