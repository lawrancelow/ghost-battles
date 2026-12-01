#!/usr/bin/env python3
"""韓文第三批 part3 組裝＋核對。python3 build.py → 由 t_*.txt 組 story_p3.json 再核對"""
import json,re,glob,os,collections,sys
B=os.path.dirname(os.path.abspath(__file__))
I='/home/claude/ghost-battles/i18n/'
src=json.load(open(I+'batch3/in_3.json',encoding='utf-8'))
OUT=I+'ko/batch3/story_p3.json'
tr={}
for f in sorted(glob.glob(B+'/t_*.txt')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('|||',1); i=int(i)
        if i in tr: sys.exit(f'重覆 index {i} {f}')
        tr[i]=t.replace('\\n','\n')
out={}
for i,x in enumerate(src):
    if i in tr: out[x['key']]=tr[i]
json.dump(out,open(OUT,'w',encoding='utf-8'),ensure_ascii=False,indent=1)
PRINTF=re.compile(r'%(?:\d+\$)?[sd]'); NAMED=re.compile(r'\{[A-Za-z_][A-Za-z0-9_]*\}')
TAG=re.compile(r'\[/?[a-z]+(?:=[^\]]*)?\]'); HAN=re.compile(r'[一-鿿㐀-䶿]'); OP=re.compile(r'[（(]')
keys=[x['key'] for x in src]; probs=collections.defaultdict(list)
for i,x in enumerate(src):
    k,zh=x['key'],x['zh']; t=out.get(k)
    if t is None: continue
    if PRINTF.findall(zh)!=PRINTF.findall(t): probs['printf'].append(i)
    if sorted(NAMED.findall(zh))!=sorted(NAMED.findall(t)): probs['named'].append(i)
    if TAG.findall(zh)!=TAG.findall(t): probs['tag'].append(i)
    if zh.count('\n')!=t.count('\n'): probs['newline'].append(i)
    tp=re.sub(r'\([一-鿿]+\)','',t)  # 漢字注音
    if len(OP.findall(zh))!=len(OP.findall(tp)): probs['paren'].append(i)
    h=HAN.findall(tp) if x['zh']!=t else []  # 內部鍵照原文保留
    if h: probs['han'].append(f'{i}:{"".join(h)}')
    if not t.strip(): probs['empty'].append(i)
    if t!=t.strip() or '  ' in t: probs['space'].append(i)
missing=[i for i,x in enumerate(src) if x['key'] not in out]
print(f'原文 {len(src)}（唯一 key {len(set(keys))}）｜譯文 {len(out)}｜漏 {len(missing)}')
for n in ['printf','named','tag','newline','paren','han','empty','space']:
    v=probs.get(n,[]); print(f'  {n}: {len(v)} {v[:15] if v else ""}')
if missing: print('  首批漏：',missing[:10])
