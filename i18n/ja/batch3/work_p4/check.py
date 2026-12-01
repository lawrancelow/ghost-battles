import json,re
d=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_4.json'))
o=json.load(open('/home/claude/ghost-battles/i18n/ja/batch3/story_p4.json'))
keys=[x['key'] for x in d]
print('輸入條數',len(d),'輸出條數',len(o))
miss=[k for k in keys if k not in o]; extra=[k for k in o if k not in keys]
empty=[k for k,v in o.items() if not v.strip()]
print('漏譯',len(miss),miss[:5]); print('多出',extra); print('空值',empty)
bad=[];extra_par=[]
def ph(s):
    toks=re.findall(r'%[sd]|\{[A-Za-z_0-9]*\}|\[/?[a-z_]+[^\]]*\]|\\n|\n',s)
    return toks
for x in d:
    k=x['key']; z=x['zh']; t=o.get(k,'')
    if set(x['flags'])&{'internal_cmp','dict_key'}:
        if t!=z: bad.append((k,'internal changed'))
        continue
    if ph(z)!=ph(t): bad.append((k,'placeholder',ph(z),ph(t)))
    for a,b in [('（','）'),('(',')')]:
        nz=z.count(a)+z.count(b); nt=t.count('（')+t.count('）')+t.count('(')+t.count(')')
    zz=z.count('（')+z.count('(') ; tt=t.count('（')+t.count('(')
    if tt<zz or (z[:1] in '（(' and t[:1] not in '（(') or t.count('（')!=t.count('）'): bad.append((k,'paren',zz,tt,t[:30]))
    if tt>zz: extra_par.append(k)
    m=re.match(r'^(\d\d:\d\d\|)',z)
    if m and not t.startswith(m.group(1)): bad.append((k,'time prefix'))
    if re.search(r'[們们這这說说嗎吗沒没麼么还嘅咗喺唔佢冇嚟啲睇俾畀咁乜嘢妳您]',t): bad.append((k,'CJK殘留?',t[:40]))
    if re.search(r'[!?]',t) and not re.search(r'[!?]',z): bad.append((k,'半形!?',t[:40]))
    if '黄社長' in t or '黃總' in t or '龐' in t: bad.append((k,'舊譯名',t[:40]))
print('譯文多出括號（讀音／註解，非舞台指示）',len(extra_par),extra_par)
print('問題',len(bad))
for b in bad: print(' ',b)
