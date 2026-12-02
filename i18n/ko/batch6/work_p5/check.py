import json,re
R0='/home/claude/ghost-battles/i18n'
d=json.load(open(f'{R0}/batch6/in_5.json')); o=json.load(open(f'{R0}/ko/batch6/ui_p5.json'))
errs=[]
ph=re.compile(r'%%|%0?\d*[sd]|\{[a-z]+\}|\\n|\n')
tag=re.compile(r'<[^>]+>')
han=re.compile(r'[一-鿿]')
if len(o)!=len(d): errs.append(f'count {len(o)} vs {len(d)}')
for i,x in enumerate(d):
    k=x['key']
    if k not in o: errs.append(f'{i} missing'); continue
    v=o[k]
    if not v.strip() and x['zh'].strip(): errs.append(f'{i} empty')
    a=[p for p in ph.findall(x['zh'])]; b=[p for p in ph.findall(v)]
    pa=[p for p in a if p.startswith('%')]; pb=[p for p in b if p.startswith('%')]
    if pa!=pb: errs.append(f'{i} %-order {pa} vs {pb}')
    if sorted(a)!=sorted(b): errs.append(f'{i} ph {a} vs {b}')
    ta=[re.sub(r'(title|style)="[^"]*"','',t) for t in tag.findall(x['zh'])]; tb=[re.sub(r'(title|style)="[^"]*"','',t) for t in tag.findall(v)]
    if ta!=tb: errs.append(f'{i} tags differ')
    # 片段頭尾 ASCII 引號/尖括號一致
    if x['zh'][:1] in '"<' and v[:1]!=x['zh'][:1]: errs.append(f'{i} head')
    if x['zh'][-1:] in '">' and v[-1:]!=x['zh'][-1:]: errs.append(f'{i} tail')
    hs=han.findall(v)
    if hs and not set(hs)<=set('聻'): errs.append(f'{i} han {"".join(hs)}: {v[:40]}')
    if x['zh'].count('　')!=v.count('　'): errs.append(f'{i} 全形空格數 {x["zh"].count(chr(0x3000))} vs {v.count(chr(0x3000))}')
print(len(o),'/',len(d)); print('\n'.join(errs) or 'ALL OK')
