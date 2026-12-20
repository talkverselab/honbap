import { asc } from '/Users/talkverse/honbap/tools/asc.mjs';
const APP = '6837973045', VER = 'df7b7b74-7c2e-4390-8886-d65f62522976', INFO = 'b031da98-3bc7-49dc-a9e2-bad7759bb601';
const step = async (name, f) => { try { const r = await f(); console.log('OK ', name, r ?? ''); return true; } catch (e) { console.log('ERR', name, e.message.slice(0, 1800)); return false; } };
await step('age', async () => {
  const a = (await asc('GET', `/v1/appInfos/${INFO}/ageRatingDeclaration`)).data, set = {};
  const B = /^(gambling|unrestrictedWebAccess|lootBox|advertising|parentalControls|ageAssurance|healthOrWellnessTopics|messagingAndChat|userGeneratedContent|datingAndRelationships|sharedLocation|socialMedia|socialMediaAgeRestricted)$/;
  for (const k of Object.keys(a.attributes)) {
    if (/^(kidsAgeBand|ageRatingOverride|koreaAgeRatingOverride|developerAgeRatingInfoUrl|ageRatingOverrideV2|gracRatingClassificationNumber)$/.test(k)) continue;
    set[k] = k === 'alcoholTobaccoOrDrugUseOrReferences' ? 'INFREQUENT_OR_MILD' : B.test(k) ? false : 'NONE';
  }
  await asc('PATCH', `/v1/ageRatingDeclarations/${a.id}`, { data: { type: 'ageRatingDeclarations', id: a.id, attributes: set } });
});
let b;
for (let i = 0; i < 40; i++) {
  b = (await asc('GET', `/v1/builds?filter[app]=${APP}&filter[version]=43`)).data[0];
  if (b && b.attributes.processingState === 'VALID') break;
  await new Promise((r) => setTimeout(r, 20000));
}
console.log('build43', b && b.attributes.processingState);
if (b && b.attributes.processingState === 'VALID')
  await step('select build', () => asc('PATCH', `/v1/appStoreVersions/${VER}/relationships/build`, { data: { type: 'builds', id: b.id } }).then(() => ''));
if (process.argv[2] === 'submit') {
  let sub = (await asc('GET', `/v1/reviewSubmissions?filter[app]=${APP}&filter[state]=READY_FOR_REVIEW`)).data[0];
  if (!sub) sub = (await asc('POST', '/v1/reviewSubmissions', { data: { type: 'reviewSubmissions', attributes: { platform: 'IOS' }, relationships: { app: { data: { type: 'apps', id: APP } } } } })).data;
  const ok = await step('add item', () => asc('POST', '/v1/reviewSubmissionItems', { data: { type: 'reviewSubmissionItems', relationships: { reviewSubmission: { data: { type: 'reviewSubmissions', id: sub.id } }, appStoreVersion: { data: { type: 'appStoreVersions', id: VER } } } } }).then(() => ''));
  if (ok) await step('SUBMIT', () => asc('PATCH', `/v1/reviewSubmissions/${sub.id}`, { data: { type: 'reviewSubmissions', id: sub.id, attributes: { submitted: true } } }).then((r) => r.data.attributes.state));
}
