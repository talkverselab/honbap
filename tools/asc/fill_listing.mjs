import fs from 'node:fs';
import crypto from 'node:crypto';
import { asc } from '/Users/talkverse/honbap/tools/asc.mjs';
const APP = '6837973045', VER = 'df7b7b74-7c2e-4390-8886-d65f62522976', INFO = 'b031da98-3bc7-49dc-a9e2-bad7759bb601';
const md = fs.readFileSync('/Users/talkverse/honbap/docs/APP_STORE_LISTING.md', 'utf8');
const sec = (h) => md.split('## ' + h + '\n')[1].split('\n## ')[0].trim();
const step = async (name, f) => { try { const r = await f(); console.log('OK ', name, r ?? ''); } catch (e) { console.log('ERR', name, e.message.slice(0, 500)); } };
const T = {
  ko: { name: '혼술혼밥', subtitle: '혼자여도 똑같은 손님', desc: sec('설명 (한국어)'), kw: sec('키워드 (한국어)'), promo: '화면 30개 언어, 가게의 대표 음식을 그림과 설명으로 보여 드립니다.' },
  'en-US': { name: 'Honbap: Table for One', subtitle: 'Solo dining in Korea', desc: sec('설명 (영어)'), kw: sec('키워드 (영어, 100자 한도)'), promo: sec('홍보 문구 (170자 한도)') },
};
// 앱 정보(이름·부제·개인정보 주소)
const il = (await asc('GET', `/v1/appInfos/${INFO}/appInfoLocalizations`)).data;
for (const [loc, t] of Object.entries(T)) {
  const attrs = { name: t.name, subtitle: t.subtitle, privacyPolicyUrl: 'https://honbob.app/privacy' };
  const cur = il.find((l) => l.attributes.locale === loc);
  await step('info ' + loc, () => cur
    ? asc('PATCH', `/v1/appInfoLocalizations/${cur.id}`, { data: { type: 'appInfoLocalizations', id: cur.id, attributes: attrs } }).then(() => '')
    : asc('POST', '/v1/appInfoLocalizations', { data: { type: 'appInfoLocalizations', attributes: { locale: loc, ...attrs }, relationships: { appInfo: { data: { type: 'appInfos', id: INFO } } } } }).then(() => 'new'));
}
await step('category', () => asc('PATCH', `/v1/appInfos/${INFO}`, { data: { type: 'appInfos', id: INFO, relationships: {
  primaryCategory: { data: { type: 'appCategories', id: 'FOOD_AND_DRINK' } }, secondaryCategory: { data: { type: 'appCategories', id: 'TRAVEL' } } } } }).then(() => ''));
await step('content rights', () => asc('PATCH', `/v1/apps/${APP}`, { data: { type: 'apps', id: APP, attributes: { contentRightsDeclaration: 'DOES_NOT_USE_THIRD_PARTY_CONTENT' } } }).then(() => ''));
await step('version', () => asc('PATCH', `/v1/appStoreVersions/${VER}`, { data: { type: 'appStoreVersions', id: VER, attributes: { copyright: '2026 Honbap', releaseType: 'MANUAL' } } }).then(() => ''));
// 버전 문구 + 스크린샷
const vl = (await asc('GET', `/v1/appStoreVersions/${VER}/appStoreVersionLocalizations`)).data;
const SHOTS = { APP_IPHONE_67: 'ios-iphone', APP_IPAD_PRO_3GEN_129: 'ios-ipad' };
for (const [loc, t] of Object.entries(T)) {
  const attrs = { description: t.desc, keywords: t.kw, supportUrl: 'https://honbob.app/support', marketingUrl: 'https://honbob.app', promotionalText: t.promo };
  let cur = vl.find((l) => l.attributes.locale === loc);
  await step('text ' + loc, async () => {
    if (cur) await asc('PATCH', `/v1/appStoreVersionLocalizations/${cur.id}`, { data: { type: 'appStoreVersionLocalizations', id: cur.id, attributes: attrs } });
    else cur = (await asc('POST', '/v1/appStoreVersionLocalizations', { data: { type: 'appStoreVersionLocalizations', attributes: { locale: loc, ...attrs }, relationships: { appStoreVersion: { data: { type: 'appStoreVersions', id: VER } } } } })).data;
  });
  if (!cur) continue;
  const sets = (await asc('GET', `/v1/appStoreVersionLocalizations/${cur.id}/appScreenshotSets?include=appScreenshots`)).data;
  for (const [type, dir] of Object.entries(SHOTS)) {
    await step(`shots ${loc} ${type}`, async () => {
      let set = sets.find((s) => s.attributes.screenshotDisplayType === type);
      if (set && (set.relationships.appScreenshots.data || []).length) return 'already';
      if (!set) set = (await asc('POST', '/v1/appScreenshotSets', { data: { type: 'appScreenshotSets', attributes: { screenshotDisplayType: type }, relationships: { appStoreVersionLocalization: { data: { type: 'appStoreVersionLocalizations', id: cur.id } } } } })).data;
      const base = '/Users/talkverse/honbap/docs/screenshots/' + dir + '/';
      let files = fs.readdirSync(base).filter((f) => f.endsWith('.png')).sort();
      // 영어 화면은 영어 캡처를 맨 앞에, 한국어 화면에서는 뺀다
      files = loc === 'ko' ? files.filter((f) => !f.includes('_en')) : [...files.filter((f) => f.includes('_en')), ...files.filter((f) => !f.includes('_en'))];
      for (const f of files) {
        const buf = fs.readFileSync(base + f);
        const s = (await asc('POST', '/v1/appScreenshots', { data: { type: 'appScreenshots', attributes: { fileName: f, fileSize: buf.length }, relationships: { appScreenshotSet: { data: { type: 'appScreenshotSets', id: set.id } } } } })).data;
        for (const op of s.attributes.uploadOperations) {
          const r = await fetch(op.url, { method: op.method, headers: Object.fromEntries(op.requestHeaders.map((h) => [h.name, h.value])), body: buf.subarray(op.offset, op.offset + op.length) });
          if (!r.ok) throw new Error('upload ' + r.status);
        }
        await asc('PATCH', `/v1/appScreenshots/${s.id}`, { data: { type: 'appScreenshots', id: s.id, attributes: { uploaded: true, sourceFileChecksum: crypto.createHash('md5').update(buf).digest('hex') } } });
      }
      return files.length + ' files';
    });
  }
}
