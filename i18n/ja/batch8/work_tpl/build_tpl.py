import json,sys,re
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ja/batch8/work_tpl')
from lookup import TM
IN=json.load(open('/home/claude/ghost-battles/i18n/batch8/in_tpl.json'))
T={
'ctx.toggle_off':'オフ','ctx.toggle_on':'オン',
'ctx.speed_slow':'遅い','ctx.speed_mid':'ふつう','ctx.speed_fast':'速い','ctx.speed_instant':'瞬間',
'ctx.fear_tag':'苦手','ctx.nofear_tag':'平気','ctx.idle_tag':'待機中','ctx.level_tag':'レベル',
'ctx.daily_tag':'あの世の日常','ctx.scare_stat':'おどかし',
'ui.2978e9cd48':'言語パックをダウンロード中',
'ui.4348ffb604':'ダウンロードに失敗しました。通信環境を確認してください',
'ui.4d0b4688c7':'キャンセル',
'ui.48651bb876':'ひとまず繁體中文で遊ぶ',
'ui.212649829e':'このバージョンではこの言語を利用できません',
'ui.f32493c943':'　残り約 %s',
'image.5bf6a3ef86':'ダト',
'發現：{name}怕{word}！':'発見：{name}は{word}が苦手！',
'%s 的手機':'%sのスマホ','%s 的電腦':'%sのパソコン','傳訊息給 %s':'%sにメッセージ',
'冷卻 %d 秒':'クールタイム %d秒','[b]%s[/b] 怕 %s':'[b]%s[/b]は%sが苦手',
'品質・藍':'青','品質・紫':'紫','品質・名':'名鬼','品質・主':'主人公','品質・綠':'緑',
}
SURN={'陳':'陳','林':'林','黃':'黄','李':'李','張':'張','王':'王','吳':'呉','劉':'劉','蔡':'蔡','楊':'楊','鄭':'鄭','何':'何','謝':'謝','羅':'羅','梁':'梁','周':'周','許':'許','曾':'曾','蕭':'蕭','郭':'郭'}
JOB={'會計':'経理','保安':'警備員','外賣員':'デリバリー配達員','補習老師':'塾講師','茶室頭手':'コピティアムのコーヒー職人','地產經紀':'不動産屋','夜班護士':'夜勤の看護師','羅里司機':'トラック運転手','收銀員':'レジ係','銀行櫃員':'銀行の窓口係','文員':'事務員','網約車司機':'配車アプリのドライバー','小販':'屋台の店主','人事專員':'人事担当'}
OFF={'榴槤':'ドリアン','麻將牌':'麻雀牌','一封沒拆的公司信':'未開封の会社からの手紙','老花眼鏡':'老眼鏡','麥芽飲品罐':'麦芽ドリンクの缶','椰漿飯':'ナシレマ','計算機':'電卓','粉筆':'チョーク','安全帽':'ヘルメット','一串鑰匙':'鍵束','舊手機':'古い携帯電話','萬字票':'4Dくじ','紅包':'ご祝儀袋','藍白拖鞋':'青と白のビーチサンダル'}
DEC={'二':'二','三':'三','四':'四','五':'五','六':'六','七':'七','八':'八'}
for k,v in SURN.items(): T['亂葬崗〔姓〕'+k]=v
for k,v in JOB.items(): T['亂葬崗〔職業〕'+k]=v
for k,v in OFF.items(): T['亂葬崗〔祭品〕'+k]=v
for k,v in DEC.items(): T['亂葬崗〔年代〕'+k]=v
out={}; fem_kept=0
for x in IN:
    i=x['id']
    if x.get('kind')=='fem':
        out[i]=TM[x['key']]; fem_kept+=1
    else:
        out[i]=T[i]
assert len(out)==len(IN)==228 and all(v.strip() for v in out.values())
PH=re.compile(r'%[sd]|\{[A-Za-z]+\}|\[/?b\]')
for x in IN:
    if sorted(PH.findall(x['zh_hant']))!=sorted(PH.findall(out[x['id']])): print('PH MISMATCH',x['id'],out[x['id']])
json.dump(out,open('/home/claude/ghost-battles/i18n/ja/batch8/tpl.json','w'),ensure_ascii=False,indent=1)
print('ok',len(out),'fem',fem_kept)
