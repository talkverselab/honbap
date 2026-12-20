import fs from 'node:fs';
import { asc } from '/Users/talkverse/honbap/tools/asc.mjs';
const APP = '6837973045', VER = 'df7b7b74-7c2e-4390-8886-d65f62522976', INFO = 'b031da98-3bc7-49dc-a9e2-bad7759bb601';
const step = async (name, f) => { try { const r = await f(); console.log('OK ', name, r ?? ''); } catch (e) { console.log('ERR', name, e.message.slice(0, 1500)); } };
await step('content rights', () => asc('PATCH', `/v1/apps/${APP}`, { data: { type: 'apps', id: APP, attributes: { contentRightsDeclaration: 'USES_THIRD_PARTY_CONTENT' } } }).then(() => ''));
await step('age', async () => {
  const a = (await asc('GET', `/v1/appInfos/${INFO}/ageRatingDeclaration`)).data;
  const at = {};
  for (const [k, v] of Object.entries(a.attributes)) at[k] = v;
  console.log(JSON.stringify(at));
  const set = {};
  for (const k of Object.keys(at)) {
    if (k === 'alcoholTobaccoOrDrugUseOrReferences') set[k] = 'INFREQUENT_OR_MILD';
    else if (/^(kidsAgeBand|ageRatingOverride|koreaAgeRatingOverride|developerAgeRatingInfoUrl|ageRatingOverrideV2)$/.test(k)) continue;
    else if (typeof at[k] === 'boolean' || /^(gambling|unrestrictedWebAccess|lootBox|advertising|parentalControls|ageAssurance|healthOrWellnessTopics|messagingAndChat|userGeneratedContent|seventeenPlus|socialNetworking)$/.test(k)) set[k] = false;
    else set[k] = 'NONE';
  }
  await asc('PATCH', `/v1/ageRatingDeclarations/${a.id}`, { data: { type: 'ageRatingDeclarations', id: a.id, attributes: set } });
});
await step('price', async () => {
  const cur = await asc('GET', `/v1/apps/${APP}/appPriceSchedule/manualPrices`).catch(() => ({ data: [] }));
  if (cur.data.length) return 'already';
  const pp = (await asc('GET', `/v1/apps/${APP}/appPricePoints?filter[territory]=KOR&limit=5`)).data;
  const free = pp.find((p) => p.attributes.customerPrice === '0.0' || p.attributes.customerPrice === '0');
  await asc('POST', '/v1/appPriceSchedules', { data: { type: 'appPriceSchedules', relationships: { app: { data: { type: 'apps', id: APP } }, baseTerritory: { data: { type: 'territories', id: 'KOR' } }, manualPrices: { data: [{ type: 'appPrices', id: '${p}' }] } } },
    included: [{ type: 'appPrices', id: '${p}', attributes: { startDate: null }, relationships: { appPricePoint: { data: { type: 'appPricePoints', id: free.id } } } }] });
  return 'free';
});
await step('availability', async () => {
  const cur = await asc('GET', `/v1/apps/${APP}/appAvailabilityV2`).catch((e) => e.status);
  if (cur && cur.data) return 'already';
  const ts = (await asc('GET', '/v1/territories?limit=200')).data;
  await asc('POST', '/v2/appAvailabilities', { data: { type: 'appAvailabilities', attributes: { availableInNewTerritories: true }, relationships: { app: { data: { type: 'apps', id: APP } }, territoryAvailabilities: { data: ts.map((t) => ({ type: 'territoryAvailabilities', id: '${' + t.id + '}' })) } } },
    included: ts.map((t) => ({ type: 'territoryAvailabilities', id: '${' + t.id + '}', attributes: { available: true }, relationships: { territory: { data: { type: 'territories', id: t.id } } } })) });
  return ts.length + ' territories';
});
await step('review', async () => {
  const md = fs.readFileSync('/Users/talkverse/honbap/docs/APP_STORE_LISTING.md', 'utf8');
  const notes = md.split('### 심사 메모 (영어, 그대로 붙여 넣기)\n')[1].split('\n## ')[0].trim();
  const at = { demoAccountRequired: true, demoAccountName: 'review@honbob.app', demoAccountPassword: process.env.HONBAP_REVIEW_ACCOUNT_PASSWORD, notes };
  const cur = await asc('GET', `/v1/appStoreVersions/${VER}/appStoreReviewDetail`).catch(() => null);
  if (cur && cur.data) await asc('PATCH', `/v1/appStoreReviewDetails/${cur.data.id}`, { data: { type: 'appStoreReviewDetails', id: cur.data.id, attributes: at } });
  else await asc('POST', '/v1/appStoreReviewDetails', { data: { type: 'appStoreReviewDetails', attributes: at, relationships: { appStoreVersion: { data: { type: 'appStoreVersions', id: VER } } } } });
});
