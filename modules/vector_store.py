#!/usr/bin/env python3
import sqlite3, os, sys, json
DB=os.path.expanduser('~/ai-os-vec.db')
def init():
    conn=sqlite3.connect(DB);c=conn.cursor()
    c.execute('CREATE TABLE IF NOT EXISTS mem (id INTEGER PRIMARY KEY, text TEXT, meta TEXT)');conn.commit();conn.close();print('init')
def add(text):
    conn=sqlite3.connect(DB);c=conn.cursor();c.execute('INSERT INTO mem(text,meta) VALUES (?,?)',(text,''));conn.commit();conn.close();print('added')
def query(q):
    conn=sqlite3.connect(DB);c=conn.cursor();rows=c.execute('SELECT id,text FROM mem ORDER BY id DESC LIMIT 10').fetchall();print('\n'.join([r[1] for r in rows]))
if __name__=='__main__':
    cmd=sys.argv[1] if len(sys.argv)>1 else 'help'
    if cmd=='init': init()
    elif cmd=='add': add(' '.join(sys.argv[2:]))
    elif cmd=='query': query(' '.join(sys.argv[2:]))
