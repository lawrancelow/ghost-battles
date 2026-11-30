import json, sys
sys.path.insert(0, '/home/claude/meeting/ghost_intro')
from join_src import J
JD = {x['id']: x for x in J}
P = '/home/claude/meeting/vil2/review/index.html'
lines = open(P, encoding='utf-8').read().split('\n')

def cands(suf):
    out = []
    for k in JD:
        parts = k.split('_', 1)
        tail = parts[1] if len(parts) > 1 else k
        if suf in (k, tail, k.replace('_', ''), tail.replace('_', '')):
            out.append(k)
    return out

def build_txt(x):
    t = []
    for i, (s, y, z) in enumerate(x['lines'], 1):
        t.append(f"{i}. {s}：{y}\n   中：{z}")
    if x['f']:
        t.append("\n女主差異：")
        for k, (s, y, z) in sorted(x['f'].items()):
            t.append(f"第 {k} 句 → {s}：{y}（中：{z}）")
    return "\n".join(t)

plan_rep = [
 ('### 民俗出處（已核對）', '### 民俗出處（核心特徵已核對；部分細節為網上流傳說法）'),
 ('- 「galah」在馬來語是長竿（晾衫竹、摘果的長竹竿）。', '- 「galah」在馬來語是長竿：《Kamus Dewan》解作摘果、撐船用的長竿。甘榜晾紗籠的畫面是本作演繹，不是字義。'),
 ('- 傳說佢的兩條腿像竹，腿毛很多。人越走近，佢就變得越高。抬頭望佢，頸會卡住；從佢兩腿中間走過會出事。\n- 有人認為這個傳說是用來教小朋友不要亂爬樹。', '- （網上流傳說法，未見百科或學術記載，只作笑位用，不寫成民俗知識）兩條腿像竹、腿毛很多；人越走近，佢就變得越高；抬頭望佢，頸會卡住；從佢兩腿中間走過會出事；用來教小朋友不要亂爬樹。'),
 ('- 民俗知識自然帶出：抬頭頸會卡住、扳斷樹枝會消失、galah 就是晾衫竹。', '- 民俗知識自然帶出：扳斷樹枝會消失（有百科記載）。「抬頭頸卡住」只作笑位（網上流傳說法），系統不把它當民俗知識講；galah 字義是摘果、撐船的長竿，晾衫是輝記拿佢條長腿嚟用。'),
 ('  4. 佢講佢一千幾年都喺度推，人哋叫呢件事做「老天爺幫手」。', '  4. 佢講佢一千幾年都喺度推，人哋叫呢件事做「老天爺幫手」（本作改寫；《幽明錄·新死鬼》原文另有說法）。'),
 ('- 出處：民間中元節「餓鬼」傳說：喉細如針、食不落。遊戲現有角色「撐死鬼」那邊也用了同樣說法。', '- 出處：民間「餓鬼」說法：肚大喉細，食極都吞唔落。（不提節日，不引經典。）'),
 ('- 出處：馬來傳說中由死去胎兒變成的小鬼，主人養來偷錢，主人雖然發財，家人卻要付出代價（Wikipedia：Malay ghost myths）。', '- 出處：馬來傳說中由死去嬰孩召來的小鬼，主人養來偷人錢財（Wikipedia：Toyol；Malay ghost myths）。'),
 ('- 出處：馬來傳說中的骷髏鬼，jerangkung（也寫 jerangkong）在馬來語就是骷髏（遊戲現有設定）。\n  - 現時找到的英文資料只有零散提及，交馬來語小組再找一份可靠來源。\n  - 參考：The Sun Malaysia 2026 年有一篇「Hantu jerangkong had it easy. Modern workers have deadlines」，題目本身就是打工諷刺。',
  '- 出處（保守寫法）：馬來語 jerangkung 指人的骨架；馬來語辭典《Kamus Dewan》收有「hantu jerangkung」一詞，解作「死人的鬼」。民間把它想像成一副會走動的骷髏；1957 年 Malay Film Productions 的馬來電影《Hantu Jerangkung》令這個名字廣為人知。散骨、裝骨等情節是本作演繹。'),
]

nj = npl = 0
nomatch = []
for i, l in enumerate(lines):
    if not l.startswith('{"id": "r12_'):
        continue
    body, tail = (l[:-1], ',') if l.endswith(',') else (l, '')
    o = json.loads(body)
    if o['id'].startswith('r12_join_'):
        suf = o['id'][len('r12_join_'):]
        c = cands(suf)
        if len(c) != 1:
            nm = o['name'].split('（')[0]
            c = [k for k, x in JD.items() if x['name'] == nm]
        if len(c) != 1:
            nomatch.append(o['id']); continue
        x = JD[c[0]]
        nu = "演出梗：" + x['gag']; nt = build_txt(x)
        if o.get('use') != nu or o.get('txt') != nt:
            o['use'] = nu; o['txt'] = nt; nj += 1
    else:
        t = o.get('txt', '')
        for a, b in plan_rep:
            t = t.replace(a, b)
        if t != o.get('txt', ''):
            o['txt'] = t; npl += 1
    lines[i] = json.dumps(o, ensure_ascii=False) + tail
open(P, 'w', encoding='utf-8').write('\n'.join(lines))
print('join items updated', nj, 'intro items updated', npl, 'nomatch', nomatch)
