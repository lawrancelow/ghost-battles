import json, re, opencc
W='/home/claude/ghost-battles/i18n/'
d=json.load(open(W+'batch6/in_zh_hans_delta.json'))
out=json.load(open(W+'zh_hans/batch6/ui_delta.json'))
cc=opencc.OpenCC('t2s')
ins={x['key']:x for x in d}
print('条数', len(d), len(out), '漏', len(set(ins)-set(out)), '多', len(set(out)-set(ins)), '空', sum(1 for v in out.values() if not v.strip()))
print('key 次序一致', list(out)==[x['key'] for x in d])
ph=re.compile(r'%%|%[-+0-9.]*[sdfx]|\{[a-zA-Z_]+\}|\[/?[a-z_]+(?:=[^\]]*)?\]|</?[a-zA-Z][^>]*>|\\n|\n')
bad=0
for k,x in ins.items():
    a=ph.findall(x['zh']); b=ph.findall(out[k])
    if a!=b: bad+=1; print('PH', k, a, b)
print('占位符/标签不符', bad)
# leading/trailing whitespace preserved
ws=0
for k,x in ins.items():
    z=x['zh']; o=out[k]
    if (z[:1].isspace() or z[:1]=='　')!=(o[:1].isspace() or o[:1]=='　') or (z[-1:].isspace())!=(o[-1:].isspace()): ws+=1; print('WS',k,repr(z),repr(o))
print('首尾空白不符', ws)
trad=[k for k,v in out.items() if cc.convert(v)!=v]
print('繁体残留', len(trad), [(k,out[k]) for k in trad][:10])
pats={'粤语字':r'[嘅冇咗喺佢哋嘢唔係噉啲睇搵攞俾畀嚟咁乜嗰㗎喎啱]','直角引号':r'[「」『』]','日式间隔':r'[・．]','著':r'著',
 '地区词':r'讯息|设定|预设|萤幕|荧幕|资讯|影片|网路|程式|档案|品质|宵夜|礼拜|钟头|公尺|计程车|透过|侦测|载入|登入|点选|帐号|穿帮|怕意|空调|脚软|计算机|撳|按一下',
 '台语气':r'[喔耶齁]','夹英':r'[A-Za-z]{3,}'}
for n,p in pats.items():
    hits=[(k,out[k]) for k in out if re.search(p,out[k])]
    print(f'== {n}: {len(hits)}')
    for k,v in hits[:40]: print('   ',k,v[:80].replace('\n','\\n'))
# 档/摊 vs source
for k,x in ins.items():
    z=x['zh']; o=out[k]
    if z.count('檔')!=o.count('档') or z.count('攤')!=o.count('摊'): print('档摊不符',k,z,o)
