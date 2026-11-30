import json,sys
sys.path.insert(0,'.')
from join_src import J
out=["","---","","## 八、加入片段（凡是突然出現、加入的鬼，每隻一段）","",
"老闆 11:19 補充。程序組做播放系統：用戰鬥骨架演出，6–12 秒，2–4 句對白，每隻一個 scene，資料表 `data/ghost_join.json`（樣板：椰子砸死鬼）。",
"",
"- 共 119 隻：n30 名鬼 56、隱藏鬼 5、新名鬼第一批 28、第二批 30。先列前三張地圖會遇到的，再列其餘。",
"- 民俗鬼第一句用母語，〔 〕入面係灰色意思行（gloss）。本作原創鬼（橫死路口、荒村乜乜鬼、地府職員等）母語就係粵語。",
"- 每隻一個演出梗，全部鬼之間不重複；同一場兩個角色不講同一句（已用腳本檢查）。",
"- 「女主差異」只列要換的句子，其餘同男主。冇列＝男女同一版（只係小紙稱呼由「少爺」換「大小姐」，遇到就換）。",
"- 機讀版：`/home/claude/meeting/ghost_intro/join_draft.json`（格式照 story_v2：lines＝[角色, 粵語]，zh＝粵→中；女主版 id 加 `_f`），程序組可直接轉入 `data/ghost_join.json`。",
""]
grp=None
for x in J:
  if x['grp']!=grp:
    grp=x['grp']; out+=["",f"### {grp}",""]
  out.append(f"#### {x['name']}（`{x['id']}`）")
  out.append(f"- 演出梗：{x['gag']}")
  out.append("")
  out.append("| # | 角色 | 粵語 | 中文 |"); out.append("|---|---|---|---|")
  for i,(s,y,z) in enumerate(x['lines'],1): out.append(f"| {i} | {s} | {y} | {z} |")
  if x['f']:
    out.append(""); out.append("女主差異：")
    for k,(s,y,z) in sorted(x['f'].items()): out.append(f"- 第 {k} 句 → {s}：{y}（中：{z}）")
  out.append("")
open('join_chapter.md','w').write("\n".join(out))
# draft json
scenes={}; zh={}
for x in J:
  L=[[s,y] for s,y,z in x['lines']]
  for s,y,z in x['lines']: zh[y]=z
  scenes['join_'+x['id']]={"style":"join","ghost":x['id'],"gag":x['gag'],"lines":L}
  if x['f']:
    LF=[l[:] for l in L]
    for k,(s,y,z) in x['f'].items(): LF[k-1]=[s,y]; zh[y]=z
    scenes['join_'+x['id']+'_f']={"style":"join","ghost":x['id'],"gag":x['gag'],"lines":LF}
json.dump({"v":1,"note":"設計＋文案組草稿 2026-11-30；未經老闆審，未入遊戲。gloss 寫喺〔 〕入面，程序組可拆成獨立欄位。","scenes":scenes,"zh":zh},open('join_draft.json','w'),ensure_ascii=False,indent=1)
print(len(scenes),len(zh))
