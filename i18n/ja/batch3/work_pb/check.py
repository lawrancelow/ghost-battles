import json,re
R='/home/claude/ghost-battles/i18n/'
d=json.load(open(R+'batch3/in_b.json'))
o=json.load(open(R+'ja/batch3/story_pb.json'))
keys=[x['key'] for x in d]
print('輸入條數',len(d),'輸出條數',len(o),'唯一key',len(set(keys)))
miss=[k for k in keys if k not in o]; extra=[k for k in o if k not in keys]
empty=[k for k,v in o.items() if not v.strip()]
print('漏譯',len(miss),'多出',len(extra),'空值',len(empty))
print('key 次序同輸入一致',list(o.keys())==keys)
def ph(s): return re.findall(r'%[sd]|\{[A-Za-z_0-9]*\}|\[/?[a-z_]+[^\]]*\]|\\n|\n',s)
# 日本妖怪講日文：日文版刪〔日文：…〕重複字幕（白名單）
JPGLOSS={i for i,x in enumerate(d) if '〔日文' in x['zh']}
# 文言／外語原文照留（含漢字）白名單：〔〕前嘅原文
bad=[];stats={'dict_key照留':0,'刪日文字幕':0}
WL_PAREN={419,608,932}  # 刪日文字幕內（）/刪開發備註
OLD=['ふふふ','果報','黄社長','黃總','龐','冥街夜市','鬼差','学生ローン','優等生','おどかしゲージ','バフ','デバフ','瀕死','後衛','社長室','三更ママ','冥ブランド','あの世ニュース','陰陽通関署','紙紮屋']
for i,x in enumerate(d):
    k=x['key']; z=x['zh']; t=o.get(k,'')
    if set(x['flags'])&{'internal_cmp','dict_key'}:
        stats['dict_key照留']+=1
        if t!=z: bad.append((i,'dict_key 被改'))
        continue
    if ph(z)!=ph(t): bad.append((i,'佔位符',ph(z),ph(t)))
    zp=z.count('（'); tp=t.count('（')
    if i not in WL_PAREN and (zp!=tp) or t.count('（')!=t.count('）'): bad.append((i,'（）數',zp,tp,t[:40]))
    zg=z.count('〔'); tg=t.count('〔')
    if zg!=tg:
        if i in JPGLOSS and tg==zg-1: stats['刪日文字幕']+=1
        else: bad.append((i,'〔〕數',zg,tg,t[:40]))
    if z[:1]=='（' and t[:1]!='（': bad.append((i,'開頭舞台指示',t[:30]))
    # 中文殘留：只檢〔〕外、且非原文照留嘅部分
    body=re.sub(r'〔[^〕]*〕','',t)
    orig=z.split('〔')[0] if '〔' in z else ''
    if orig and orig.strip() and body.startswith(orig.split('（')[0].strip()[:4]): body=body.replace(orig.split('（')[0].strip(),'')
    if re.search(r'[們们这說说嗎吗没麼么還还嘅咗喺唔佢冇嚟啲睇俾畀咁乜嘢妳您个裡]',body): bad.append((i,'CJK殘留?',t[:50]))
    if re.search(r'[!?]',t) and not re.search(r'[!?]',z): bad.append((i,'半形!?',t[:40]))
    for w in OLD:
        if w in t: bad.append((i,'舊譯/勿用',w,t[:40]))
    if ('大小姐' in z or '大小姐' in x['yue']) and 'お嬢さま' not in t: bad.append((i,'大小姐→お嬢さま?',t[:30]))
    if ('少爺' in z) and '坊ちゃま' not in t: bad.append((i,'少爺→坊ちゃま?',t[:30]))
    if '親' in z and re.search(r'親[，,～、]|，親|親～',z) and 'お客さま' not in t: bad.append((i,'親→お客さま?',t[:40]))
print(stats)
print('問題',len(bad))
for b in bad: print(' ',b)
# 同一中文異譯
from collections import defaultdict
m=defaultdict(set)
for x in d: m[x['zh']].add(o.get(x['key']))
dd=[(z,v) for z,v in m.items() if len(v)>1]
print('同原文異譯',len(dd))
