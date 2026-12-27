// 심사 대기 중인 제출을 취소하고 다른 빌드로 다시 낸다: node tools/asc/resubmit.mjs <빌드번호>
import { asc } from '/Users/talkverse/honbap/tools/asc.mjs';
const APP = '6837973045', VER = 'df7b7b74-7c2e-4390-8886-d65f62522976', N = process.argv[2];
const sleep = (s) => new Promise((r) => setTimeout(r, s * 1000));
const b = (await asc('GET', `/v1/builds?filter[app]=${APP}&filter[version]=${N}`)).data[0];
if (!b || b.attributes.processingState !== 'VALID') { console.log('빌드 없음/처리 중', N); process.exit(1); }
for (const st of ['WAITING_FOR_REVIEW', 'READY_FOR_REVIEW']) {
  for (const s of (await asc('GET', `/v1/reviewSubmissions?filter[app]=${APP}&filter[state]=${st}`)).data) {
    await asc('PATCH', `/v1/reviewSubmissions/${s.id}`, { data: { type: 'reviewSubmissions', id: s.id, attributes: { canceled: true } } });
    console.log('취소', s.id, st);
  }
}
let state;
for (let i = 0; i < 30; i++) {
  state = (await asc('GET', `/v1/appStoreVersions/${VER}?fields[appStoreVersions]=appVersionState`)).data.attributes.appVersionState;
  if (!/WAITING|IN_REVIEW/.test(state)) break;
  await sleep(10);
}
console.log('버전 상태', state);
await asc('PATCH', `/v1/appStoreVersions/${VER}/relationships/build`, { data: { type: 'builds', id: b.id } });
console.log('빌드 선택', N);
let sub;
for (let i = 0; i < 12; i++) {
  try {
    sub = (await asc('POST', '/v1/reviewSubmissions', { data: { type: 'reviewSubmissions', attributes: { platform: 'IOS' }, relationships: { app: { data: { type: 'apps', id: APP } } } } })).data;
    await asc('POST', '/v1/reviewSubmissionItems', { data: { type: 'reviewSubmissionItems', relationships: { reviewSubmission: { data: { type: 'reviewSubmissions', id: sub.id } }, appStoreVersion: { data: { type: 'appStoreVersions', id: VER } } } } });
    break;
  } catch (e) { console.log('다시 시도', e.message.slice(0, 300)); sub = null; await sleep(15); }
}
if (!sub) process.exit(2);
const r = await asc('PATCH', `/v1/reviewSubmissions/${sub.id}`, { data: { type: 'reviewSubmissions', id: sub.id, attributes: { submitted: true } } });
console.log('제출', r.data.attributes.state);
