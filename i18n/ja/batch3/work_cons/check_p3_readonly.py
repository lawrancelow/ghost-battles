import json,re,collections
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch3/in_3.json'))
tr=json.load(open(B+'ja/batch3/work/tr.json'))
out=collections.OrderedDict((x['key'],tr[str(i)]) for i,x in enumerate(src) if str(i) in tr)
out=json.load(open(B+'ja/batch3/story_p3.json'),object_pairs_hook=collections.OrderedDict)  # check-only：讀現檔，唔重建
keys=[x['key'] for x in src]
R=collections.OrderedDict()
R['輸入條數']=len(src); R['輸出條數']=len(out); R['唯一key數']=len(set(keys))
R['漏譯']=[k for k in keys if k not in out]
R['空值']=[k for k in keys if k in out and not out[k].strip()]
PH=re.compile(r'%[sd]|\{[A-Za-z_0-9]+\}|\[/?[a-z]+[^\]]*\]|\n|\\n')
mis=[]
for x in src:
    t=out.get(x['key'],'')
    a=[p for p in PH.findall(x['zh']) if not p.startswith('{')]; b=[p for p in PH.findall(t) if not p.startswith('{')]
    na=sorted(p for p in PH.findall(x['zh']) if p.startswith('{')); nb=sorted(p for p in PH.findall(t) if p.startswith('{'))
    pa=(x['zh'].count('（'),x['zh'].count('）'),x['zh'].count('('),x['zh'].count(')'))
    pb=(t.count('（'),t.count('）'),t.count('('),t.count(')'))
    pct=(x['zh'].count('%'),t.count('%'))
    if a!=b or na!=nb or pa!=pb or pct[0]!=pct[1]: mis.append((x['key'],x['zh'][:25],pa,pb,pct))
KNOWN={'story.900a19af7a','story.8efa981d88','story.5ba27f4076','story.23d8b58d96','story.a46eddf93f','story.6f6640ccb2','story.11f67c0a15','story.059dfb9447','story.ebe97c0a07','story.c18e8d3add','story.b80f36fc72'}  # 900a：（別管我）係中文註釋；其餘：審稿按 DECISIONS 24/25/26/30 刪開發備註或跟遊戲現行檔，括號數同底本唔同（已人手核對）
R['佔位符／括號／%不一致']=[m for m in mis if m[0] not in KNOWN]
R['已知括號差異（notes 有寫）']=[m[0] for m in mis if m[0] in KNOWN]
ZH=set('們說嗎麼裡嘅咗嚟冇喺唔啲嘢佢哋睇攞俾瞓攰噉咁乜嗰呢')  # 這（這う）、係（〜係）係日文常用字，唔計
allow={'個'}
QUOTE_OK={'講嘢好似鬼食泥'}  # 刻意保留嘅粵語俗語原文
R['殘留中文或粵字']=[(x['key'],c) for x in src for c in re.sub('|'.join(QUOTE_OK),'',out.get(x['key'],'')) if c in ZH]
R['半形!?']=[x['key'] for x in src if re.search(r'[!?]',out.get(x['key'],''))]
# 同一 key 的 zh 相同 → 譯文要一致
byzh=collections.defaultdict(set)
for x in src: byzh[x['zh']].add(out.get(x['key']))
R['同原文異譯']=[(z[:20],v) for z,v in byzh.items() if len(v)>1]
# 定譯
chk=lambda w,j:[(x['key'],j in out[x['key']]) for x in src if w in x['zh']]
R['黃總→黄会長']=chk('黃總','黄会長')
R['包子→中華まん']=chk('包子','中華まん')
R['壽包→桃まん']=chk('壽包','桃まん')
R['舊譯殘留']=[(x['key'],w) for x in src for w in ['黄社長','まんじゅう','龐社長','ホウ社長','大煙','レモン','社員手帳','苦力','Bryan'] if w in out[x['key']]]
R['Mae Nak 相關仲有檸檬']=[x['key'] for x in src if '檸' in x['zh'] and 'ライム' not in out[x['key']]]
# 同一場景兩講者同句（重句）
dup=collections.Counter(v for v in out.values())
R['重複譯文(>2次，供人手睇)']=[(v[:20],n) for v,n in dup.items() if n>2]
lines=[]
for k,v in R.items():
    ok = v==[] or isinstance(v,int) or (isinstance(v,list) and v and isinstance(v[0],tuple) and len(v[0])==2 and isinstance(v[0][1],bool) and all(z[1] for z in v))
    lines.append(f'- {k}：{v if not isinstance(v,list) or len(v)<=15 else str(v[:15])+"…"}  {"OK" if ok else "✘/睇"}')
print('\n'.join(lines))
