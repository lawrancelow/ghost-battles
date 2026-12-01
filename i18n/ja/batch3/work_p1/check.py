import json,re,collections
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_1.json'))
o=json.load(open(B+'ja/batch3/story_p1.json'))
res=[]
def R(name,bad): res.append((name,bad)); print(f'- {name}：{bad if bad else "OK"}')
print(f'- 輸入條數：{len(d)}　輸出條數：{len(o)}　{"OK" if len(d)==len(o) else "NG"}')
keys=[x['key'] for x in d]
R('漏譯',[k for k in keys if k not in o])
R('多出key',[k for k in o if k not in set(keys)])
R('空值',[k for k,v in o.items() if not v.strip()])
keep=[x for x in d if set(x['flags'])&{'dict_key','internal_cmp'}]
R('內部鍵未照留原文',[x['key'] for x in keep if o[x['key']]!=x['zh']])
def ph(s):
    toks=re.findall(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\n|\\n|\|',s)
    return toks
bad=[]
for x in d:
    t=o[x['key']]
    if ph(x['zh'])!=ph(t): bad.append((x['key'],ph(x['zh']),ph(t)))
    # stage-direction parens count
    if x['zh'].count('（')!=t.count('（') or x['zh'].count('）')!=t.count('）'): bad.append((x['key'],'（）',x['zh'],t))
    if x['zh'].count('\u3000')>t.count('\u3000'): bad.append((x['key'],'全形空格'))
    # chat timestamp prefix must match
    m=re.match(r'^(\d\d:\d\d)\|',x['zh'])
    if m and not t.startswith(m.group(0)): bad.append((x['key'],'時間戳'))
R('佔位符／括號／時間戳不一致',bad)
# Traditional-Chinese-only chars that should not appear in Japanese
trad=set('們說麼還沒對嗎呢讓從裡聽關點來處將與當錢變總龐黃嚇殭壽寶爐紮會歲鬆雙擔經發圖屬訊囉喔吶咩')
allowed_kanji_words=['化宝炉','鬼','聻','倀鬼','餓鬼','小鬼','鬼門','鬼差','鬼節','首','般若','紙紮']
cjk=[]
for x in d:
    if x in keep: continue
    t=o[x['key']]
    if set(x['flags'])&{'dict_key','internal_cmp'}: continue
    s=t
    for w in allowed_kanji_words: s=s.replace(w,'')
    hit=[c for c in s if c in trad]
    if hit: cjk.append((x['key'],''.join(hit),t[:40]))
R('殘留繁中專用字（日文不應出現）',cjk)
R('殘留粵字',[(k,v) for k,v in o.items() if re.search(r'[咗嘅喺唔佢哋嚟咁冇乜嘢啲噉]',v) and k not in {x['key'] for x in keep}])
R('半形!?（中文標點 ！？ 應全形）',[(k,v[:30]) for k,v in o.items() if re.search(r'[!?]',v) and k not in {x['key'] for x in keep}])
def must(zhpat,japat,neg=None):
    bad=[]
    for x in d:
        if x in keep: continue
        if re.search(zhpat,x['zh']):
            t=o[x['key']]
            if not re.search(japat,t) or (neg and re.search(neg,t)): bad.append((x['key'],t[:40]))
    return bad
R('黃總→黄会長',must('黃總','黄会長'))
R('龐總→膨社長',must('龐總','膨社長'))
R('Bryan→ブライアン',must('Bryan(?! 推)','ブライアン|ブラザー'))
R('親→お客さま（系統）',[ (x['key'],o[x['key']][:30]) for x in d if x['speaker']=='系統' and '親' in x['zh'] and 'お客さま' not in o[x['key']]])
R('舊譯殘留（黄社長／龐社長／まんじゅう／死体運び）',[(k,v[:30]) for k,v in o.items() if re.search('黄社長|龐社長|まんじゅう|死体運び|レモン',v)])
R('蓋Sir→ハンコ係長',must('蓋 ?Sir','ハンコ係長'))
# speaker voice: 阿福 should not use わたし/私 as first person
R('阿福用「私／わたし／僕」',[(x['key'],o[x['key']][:30]) for x in d if x['speaker']=='阿福' and re.search('私|わたし|僕',re.sub('「[^」]*」','',o[x['key']])) and 'STANDUP' not in x['refs'][0]['at']])
R('小紙用「俺」',[(x['key'],o[x['key']][:30]) for x in d if x['speaker']=='小紙' and '俺' in o[x['key']]])
# duplicates info
c=collections.Counter(o[x['key']] for x in d if x not in keep)
print('- 參考：重複譯文（不同 key 同一譯文）：',[(v,n) for v,n in c.items() if n>1])
