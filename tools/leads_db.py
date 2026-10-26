#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""영업 리스트(honbap_leads) — D1 대신 서버 맥(M4) 로컬 SQLite `data/leads.db`.
관리 전용·매주 다시 만들 수 있는 자료라 D1 쓰기 한도를 쓰지 않으려고 뺐다. 백업은 PC D:\\api_db\\honbap\\.
Supabase 시절 액션 이름 그대로: upsert_leads / next_leads / update_lead / lead_stats.
"""
import os, sqlite3

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PATH = os.path.join(ROOT, 'data', 'leads.db')


def conn():
    os.makedirs(os.path.dirname(PATH), exist_ok=True)
    c = sqlite3.connect(PATH)
    c.row_factory = sqlite3.Row
    c.execute('''CREATE TABLE IF NOT EXISTS leads (
        sdsc_id TEXT PRIMARY KEY, name TEXT NOT NULL, category TEXT, category_code TEXT, address TEXT,
        sido TEXT, sigungu TEXT, dong TEXT, lat REAL, lng REAL, priority INTEGER NOT NULL DEFAULT 0, area_rank INTEGER,
        status TEXT NOT NULL DEFAULT 'new', interest_tax INTEGER, assigned_to TEXT, note TEXT, store_id TEXT,
        contacted_at TEXT, updated_at TEXT NOT NULL DEFAULT (datetime('now')))''')
    c.execute('CREATE INDEX IF NOT EXISTS leads_pri ON leads(status, priority DESC)')
    c.execute('CREATE INDEX IF NOT EXISTS leads_area ON leads(sido, sigungu, dong)')
    return c


def rpc(action, rows):
    c = conn()
    try:
        if action == 'upsert_leads':
            c.executemany('''INSERT INTO leads (sdsc_id, name, category, category_code, address, sido, sigungu, dong, lat, lng, priority, area_rank)
                VALUES (:sdsc_id, :name, :category, :category_code, :address, :sido, :sigungu, :dong, :lat, :lng, :priority, :area_rank)
                ON CONFLICT (sdsc_id) DO UPDATE SET name = excluded.name, category = excluded.category, address = excluded.address,
                sido = excluded.sido, sigungu = excluded.sigungu, dong = excluded.dong, lat = excluded.lat, lng = excluded.lng,
                priority = excluded.priority, area_rank = excluded.area_rank, updated_at = datetime('now')''', rows)
            c.commit()
            return {'upserted': len(rows)}
        if action == 'next_leads':
            q = rows or {}
            sql = "SELECT sdsc_id, name, category, address, dong, priority, status FROM leads WHERE status = 'new'"
            args = []
            for k in ('sido', 'sigungu', 'dong'):
                if q.get(k):
                    sql += f' AND {k} = ?'
                    args.append(q[k])
            sql += ' ORDER BY priority DESC, name LIMIT ?'
            args.append(int(q.get('n') or 50))
            return [dict(r) for r in c.execute(sql, args)]
        if action == 'update_lead':
            q = rows
            c.execute('''UPDATE leads SET status = coalesce(?, status), interest_tax = coalesce(?, interest_tax), note = coalesce(?, note),
                assigned_to = coalesce(?, assigned_to), contacted_at = CASE WHEN ? IS NOT NULL THEN datetime('now') ELSE contacted_at END,
                updated_at = datetime('now') WHERE sdsc_id = ?''',
                      (q.get('status'), q.get('interest_tax'), q.get('note'), q.get('assigned_to'), q.get('status'), q['sdsc_id']))
            c.commit()
            return {'updated': c.total_changes}
        if action == 'lead_stats':
            return [dict(r) for r in c.execute('''SELECT sido, sigungu, count(*) AS n, sum(status != 'new') AS done,
                sum(coalesce(interest_tax, 0)) AS tax FROM leads GROUP BY 1, 2 ORDER BY n DESC''')]
        raise SystemExit('unknown action ' + action)
    finally:
        c.close()
