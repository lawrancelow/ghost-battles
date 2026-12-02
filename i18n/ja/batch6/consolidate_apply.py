# -*- coding: utf-8 -*-
"""日文第六批（介面）跨 part 收尾 — 統籌改動重放腳本（2026-12-02）
用法：python3 consolidate_apply.py        （可重複執行：已改過嘅會自動略過）
- 改 json 成品；第六批同步改返各 part 工作檔（work_pN），重跑譯者 build 唔會蓋走。
- 首次改動前自動備份：第六批 ui_pN_before_consolidate.json、work_pN/before_consolidate/；
  第一至五批 *_before_consolidate_b6.json。
- 每條：(檔, key, 舊子串, 新子串, 理由)；舊子串以 '=' 開頭＝整條值完全等於。
"""
import json,os,shutil,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
J=B+'ja/'
C=[
# ---- 第六批 p1 ----
('batch6/ui_p1.json','ui.ccd6134f22','無縁の霊','身寄りのない魂','D36 孤魂＝身寄りのない魂（同 p2、batch2/3/5）'),
('batch6/ui_p1.json','ui.fd69039e1a','無縁の霊','身寄りのない魂','D36 孤魂'),
('batch6/ui_p1.json','ui.6820278dd0','無縁の霊','身寄りのない魂','D36 孤魂'),
('batch6/ui_p1.json','ui.ffa5c44cb8','無縁の霊','身寄りのない魂','D36 孤魂'),
('batch6/ui_p1.json','ui.b36356b81f','=無縁の霊','身寄りのない魂','D36 孤魂（gr_scene.gd:382 講者名比對，同 p2 一致）'),
('batch6/ui_p1.json','ui.2349bd7fc0','無縁の霊','身寄りのない魂','D36 孤魂'),
('batch6/ui_p1.json','ui.b6aeed43c9','無縁の霊','身寄りのない魂','D36 孤魂'),
('batch6/ui_p1.json','ui.7c9aed25eb','無縁の霊','身寄りのない魂','D36 孤魂'),
('batch6/ui_p1.json','ui.37489397bc','幽霊の襲来','霊の大群','D36 鬼潮＝霊の大群'),
('batch6/ui_p1.json','ui.c2ffe9fa4a','幽霊の襲来','霊の大群','D36 鬼潮'),
('batch6/ui_p1.json','ui.87867e08e9','エース','切り札','王牌跨 part 統一＝切り札（p3 5 處）'),
('batch6/ui_p1.json','ui.b77b193efc','エース技','切り札技','王牌技＝切り札技'),
('batch6/ui_p1.json','ui.a1b978b13f','エース技','切り札技','王牌技＝切り札技'),
('batch6/ui_p1.json','ui.eeb780928f','=医療','ヒーラー','D36 醫療（職業全名）＝ヒーラー，同 roles.gd タンク／ファイター…系列'),
('batch6/ui_p1.json','ui.9cae636315','=膨','膨社長','D36「胖」＝龐總錯字→膨社長'),
('batch6/ui_p1.json','ui.016c36c105','マンゴーをもぐ','ライムをもぐ','D36 Mae Nak 待機摘芒果→青檸（ライム）'),
# ---- p2 ----
('batch6/ui_p2.json','ui.5a3bac3778','クールダウン','クールタイム','D36 冷卻＝クールタイム'),
('batch6/ui_p2.json','ui.b2b3288584','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p2.json','ui.f7c1f6ec04','民家をアップグレードして','民家を強化して','建築升級＝強化（同按鈕／p1／p3／p6）'),
('batch6/ui_p2.json','ui.24dbbb8afd','屋敷をアップグレード','屋敷を強化','建築升級＝強化'),
('batch6/ui_p2.json','ui.e74806d009','棺桶屋をアップグレード','棺桶屋を強化','建築升級＝強化'),
('batch6/ui_p2.json','ui.6e5ddfe532','中華まん屋をアップグレード','中華まん屋を強化','建築升級＝強化'),
('batch6/ui_p2.json','ui.4ee2e8d53b','伐採場をアップグレード。','伐採場を強化しましょう。','建築升級＝強化'),
('batch6/ui_p2.json','ui.71d3ed0650','伐採場をアップグレード。','伐採場を強化しましょう。','建築升級＝強化'),
('batch6/ui_p2.json','ui.acc4f5f7e6','屋敷のアップグレード','屋敷の強化','建築升級＝強化'),
('batch6/ui_p2.json','ui.72791e8cb8','倉庫のアップグレード','倉庫の強化','建築升級＝強化'),
('batch6/ui_p2.json','ui.d919e984c6','民家をアップグレード','民家を強化','建築升級＝強化'),
# ---- p3 ----
('batch6/ui_p3.json','ui.c186d21b32','無縁の霊たち','身寄りのない魂たち','D36 孤魂（孤魂野鬼，同 batch5 data_p3）'),
('batch6/ui_p3.json','ui.83a315258d','=%s班長','%sの職長','D36 領班＝職長（班長係職級組長；同 p2「%s の職長」）'),
('batch6/ui_p3.json','ui.0d16f4be19','攻・援・癒向き','攻・補・医向き','職業一字統一：輔＝補、醫＝医（同 p1 eq_ui「術、補、医」）'),
('batch6/ui_p3.json','ui.f8e1b1ed87','スリーサイズ','3ステータス','D36 三圍：按實際用途（三項數值）統一 3ステータス（同 p4）'),
('batch6/ui_p3.json','ui.3229ef4277','スリーサイズ','3ステータス','D36 三圍'),
('batch6/ui_p3.json','ui.295263da17','スリーサイズ','3ステータス','D36 三圍'),
('batch6/ui_p3.json','ui.53e6dc679e','スリーサイズ','3ステータス','D36 三圍'),
('batch6/ui_p3.json','ui.6dbd63736e','スリーサイズ','3ステータス','D36 三圍'),
('batch6/ui_p3.json','ui.36a36d355b','この世の夜勤：','この世へ・夜勤：','D34 回陽間標題＝この世へ（同 p5「この世へ・夜勤」）'),
('batch6/ui_p3.json','ui.c8a445748d','、霊を見張り','、幽霊を見張り','派鬼站崗字面統一（p5／p6「幽霊を見張りに立たせ」）'),
('batch6/ui_p3.json','ui.c9cc28de41','に霊を見張り','に幽霊を見張り','同上'),
('batch6/ui_p3.json','ui.131f95d5a6','に霊を見張り','に幽霊を見張り','同上'),
('batch6/ui_p3.json','ui.6fa8d03860','=不怕','平気','D36 怕／不怕標籤＝苦手／平気（internal_cmp：程序比較請用原文）'),
# ---- p4 ----
('batch6/ui_p4.json','ui.da9201b349','霊力回復速度','リキャスト速度','D36 回靈＝リキャスト（避開霊力＝鬼力）'),
# ---- p5 ----
('batch6/ui_p5.json','ui.dd54d2eb79','%d人が苦手','%d人に効く','D36 %d人怕＝%d人に効く'),
('batch6/ui_p5.json','ui.e283d567cf','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p5.json','ui.daf366cb82','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p5.json','ui.491423b66e','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p5.json','ui.178f6346f0','クールダウン20秒','クールタイム20秒','D36 冷卻（站崗 HTML 模板內）'),
# ---- p6 ----
('batch6/ui_p6.json','ui.b81f06f37b','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p6.json','ui.44ad0d7284','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p6.json','ui.ee4250d9c3','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p6.json','ui.fa981e236d','クールダウン','クールタイム','D36 冷卻'),
('batch6/ui_p6.json','ui.d26d8ccd85','班員','メンバー','D36 組員＝メンバー（p4 4 處、batch3）'),
('batch6/ui_p6.json','ui.64486e53a4','屋敷をレベルアップして','屋敷を強化して','建築升級＝強化'),
('batch6/ui_p6.json','ui.bc1c58b84b','=怕','苦手','D36 怕標籤＝苦手（internal_cmp：程序比較請用原文）'),
# ---- 第一至五批（D34 舊譯清走）----
('batch1/names_item.json','陽間站崗','=この世の見張り番','この世の縄張り・見張り番','D34 陽間站崗'),
('batch1/names_item.json','有孤魂扮客排隊','さまよう霊','身寄りのない魂','D36 孤魂'),
('batch2/quest.json','quest.9a394569a7','この世で夜勤を','この世へ行って夜勤を','D34 回陽間（句）＝この世へ行く'),
('batch2/quest.json','quest.5ef7215ac7','この世で合計','この世へ行って合計','D34 回陽間（句）'),
('batch3/story_p1.json','story.58d80b8503','なぜこの世に戻りたいのか、戻ったら','なぜこの世へ行きたいのか、行ったら','D34 回陽間（句）；避「この世に戻る」'),
('batch3/story_p1.json','story.9600464a2a','「この世に戻る」','「この世へ」','D34 回陽間按鈕名＝この世へ'),
('batch3/story_p4.json','fem.73ca3c65cd','この世で一晩','この世へ行って一晩','D34；同 ui_p6 淡化危機句'),
('batch4/chatter_p6.json','chatter.dcf04ce0b6','この世で一晩','この世へ行って一晩','D34；同 ui_p6 淡化危機句'),
('batch4/chatter_p6.json','chatter.e06606d679','この世で一晩','この世へ行って一晩','D34 回陽間（句）'),
('batch4/chatter_p6.json','chatter.0d357c2177','この世で一晩','この世へ行って一晩','D34 回陽間（句）'),
('batch4/chatter_p6.json','chatter.e81bf3ec3c','この世でおどかして','この世へ行っておどかして','D34 回陽間（句）'),
('batch4/chatter_p6.json','chatter.3bae56cba2','この世でおどかして','この世へ行っておどかして','D34 回陽間（句）'),
('batch5/data_p1.json','data.2cfcb70987','この世で最初の','この世へ行って最初の','D34 回陽間（句）'),
('batch5/data_p1.json','data.2c4010c961','建物のアップグレード','建物の強化','建築升級＝強化（第六批統一）'),
]
WORK={1:('work_p1/tr/t*.tsv','tsv'),2:('work_p2/t*.tsv','tsv'),3:('work_p3/t*.tsv','tsv'),4:('work_p4/t*.txt','txt'),5:('work_p5/tr/t*.py','py'),6:('work_p6/tr_*.tsv','tsv')}
def bak_json(rel):
    src=J+rel
    if rel.startswith('batch6/'): b=src.replace('.json','_before_consolidate.json')
    else: b=src.replace('.json','_before_consolidate_b6.json')
    if not os.path.exists(b): shutil.copy2(src,b); print('備份',b)
def bak_work(p):
    d=J+'batch6/work_p%d/before_consolidate/'%p
    if os.path.exists(d): return
    os.makedirs(d)
    for f in glob.glob(J+'batch6/'+WORK[p][0]): shutil.copy2(f,d+os.path.basename(f))
    print('備份工作檔',d)
def idx_of(p,key):
    for i,x in enumerate(json.load(open(B+'batch6/in_%d.json'%p))):
        if x['key']==key: return i
    raise KeyError(key)
def work_apply(p,i,old,new,full):
    pat,kind=WORK[p]; n=0
    if kind=='py': pre=re.compile(r'^\s*%d\s*:'%i)
    else: pre=re.compile(r'^%d\t'%i)
    for f in sorted(glob.glob(J+'batch6/'+pat)):
        L=open(f,encoding='utf-8').read().split('\n'); ch=False
        for j,ln in enumerate(L):
            if not pre.match(ln): continue
            if full:
                if kind=='tsv' and ln=='%d\t%s'%(i,old): L[j]='%d\t%s'%(i,new); ch=True; n+=1
                elif kind=='txt' and ln=='%d\t=\t%s'%(i,old): L[j]='%d\t=\t%s'%(i,new); ch=True; n+=1
                elif kind=='py' and ('"%s"'%old) in ln: L[j]=ln.replace('"%s"'%old,'"%s"'%new); ch=True; n+=1
            elif old in ln:
                L[j]=ln.replace(old,new); ch=True; n+=1
        if ch: open(f,'w',encoding='utf-8').write('\n'.join(L))
    return n
done=skip=0; err=[]
cache={}
for rel,key,old,new,why in C:
    full=old.startswith('=');  o=old[1:] if full else old
    if rel not in cache: cache[rel]=json.load(open(J+rel))
    d=cache[rel]
    if key not in d: err.append(('nokey',rel,key)); continue
    v=d[key]
    if (full and v==new) or (not full and o not in v and new in v): skip+=1; continue
    if full and v!=o: err.append(('mismatch',rel,key,v)); continue
    if not full and o not in v: err.append(('notfound',rel,key,o,v)); continue
    bak_json(rel)
    d[key]= new if full else v.replace(o,new)
    if rel.startswith('batch6/'):
        p=int(rel[-6]); bak_work(p)
        n=work_apply(p,idx_of(p,key),o,new,full)
        if n==0: err.append(('work-not-synced',rel,key))
    done+=1
for rel,d in cache.items():
    json.dump(d,open(J+rel,'w',encoding='utf-8'),ensure_ascii=False,indent=1)
print('改動 %d 條，已改過略過 %d 條，錯誤 %d'%(done,skip,len(err)))
for e in err: print('ERR',e)
sys.exit(1 if err else 0)
