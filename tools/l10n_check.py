#!/usr/bin/env python3
"""화면 번역(ARB) 검사: 모든 언어 파일이 읽히고, 한국어(원문)의 키를 빠짐없이 갖고,
자리표시자({name} 등)가 원문과 같은지 본다. 사용: python3 tools/l10n_check.py"""
import glob, json, os, re, sys

D = os.path.join(os.path.dirname(__file__), '..', 'lib', 'l10n')
ko = json.load(open(os.path.join(D, 'app_ko.arb')))
src = {k: set(re.findall(r'\{(\w+)\}', v)) for k, v in ko.items() if not k.startswith('@')}
bad = 0
for f in sorted(glob.glob(os.path.join(D, 'app_*.arb'))):
    name = os.path.basename(f)[4:-4]
    try:
        d = json.load(open(f))
    except Exception as e:
        print(f'{name}: 읽기 실패 {e}'); bad += 1; continue
    errs = []
    if d.get('@@locale') != name:
        errs.append(f"@@locale {d.get('@@locale')}")
    vals = {k: v for k, v in d.items() if not k.startswith('@')}
    errs += [f'빠짐 {k}' for k in src if k not in vals]
    errs += [f'원문에 없음 {k}' for k in vals if k not in src]
    for k, v in vals.items():
        if k not in src:
            continue
        if not isinstance(v, str) or not v.strip():
            errs.append(f'{k}: 비어 있음'); continue
        got = set(re.findall(r'\{(\w+)\}', v))
        # 영어(템플릿)는 일부 배지 문구에서 {kind} 를 일부러 뺐다
        if got - src[k] or (src[k] - got and name != 'en'):
            errs.append(f'{k}: 자리표시자 {sorted(got)} ≠ {sorted(src[k])}')
        rest = re.sub(r'\{\w+\}', '', v)
        if '{' in rest or '}' in rest:
            errs.append(f'{k}: 짝 없는 중괄호')
    if errs:
        bad += 1; print(name, *errs[:20], sep='\n  ')
    else:
        print(f'{name}: OK ({len(vals)})')
sys.exit(1 if bad else 0)
