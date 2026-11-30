import json,sys
sys.path.insert(0,'/home/claude/i18n/ja/tools')
from pilot_ja import TR, SPK, NOTES
d=json.load(open('/home/claude/wt/perf/godot/data/story_v2.json'))
sc=d['scenes']; zh=d.get('zh',{})
for k,lines in TR.items():
    src=sc[k]['lines']; assert len(src)==len(lines),(k,len(src),len(lines))
    out=[f"# 試譯：{k}（{sc[k].get('title','')}）\n","底本＝中文欄（無 zh 時即原文欄）；粵＝語氣參考。\n","| # | 說話人 | 中文（底本） | 日本語 | 譯註 |","|---|---|---|---|---|"]
    for i,(l,ja) in enumerate(zip(src,lines)):
        y=l[1]; z=zh.get(y,y)
        cell=z if z==y else f"{z}<br>〔粵〕{y}"
        n=NOTES.get(k,{}).get(i,'')
        out.append(f"| {i} | {l[0]}→{SPK.get(l[0],l[0])} | {cell} | {ja} | {n} |")
    open(f'/home/claude/i18n/ja/pilot/{k}.md','w').write('\n'.join(out)+'\n')
    json.dump({'scene':k,'ja':lines},open(f'/home/claude/i18n/ja/pilot/{k}.ja.json','w'),ensure_ascii=False,indent=1)
print('ok')
