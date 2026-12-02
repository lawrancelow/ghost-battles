import json
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch8/in_tpl.json'))
db=json.load(open('/tmp/zhdb.json'))
out={}
fixed={
 'ctx.toggle_off':'关','ctx.toggle_on':'开','ctx.speed_slow':'慢','ctx.speed_mid':'中','ctx.speed_fast':'快',
 'ctx.speed_instant':'即时','ctx.fear_tag':'怕','ctx.nofear_tag':'不怕','ctx.idle_tag':'闲着','ctx.level_tag':'等级',
 'ctx.daily_tag':'阴间日常','ctx.scare_stat':'惊吓',
 'ui.2978e9cd48':'下载语言包','ui.4348ffb604':'下载失败，请检查网络','ui.4d0b4688c7':'取消',
 'ui.48651bb876':'先用繁體中文','ui.212649829e':'这个版本没有这种语言','ui.f32493c943':'　约 %s',
 'image.5bf6a3ef86':'拿督',
 '發現：{name}怕{word}！':'发现：{name}怕{word}！',
 '%s 的手機':'%s 的手机','%s 的電腦':'%s 的电脑','傳訊息給 %s':'发消息给 %s','冷卻 %d 秒':'冷却 %d 秒',
 '[b]%s[/b] 怕 %s':'[b]%s[/b] 怕 %s',
 '品質・藍':'蓝','品質・紫':'紫','品質・名':'名','品質・主':'主','品質・綠':'绿',
}
C={'姓':dict(zip('陳林黃李張王吳劉蔡楊鄭何謝羅梁周許曾蕭郭','陈林黄李张王吴刘蔡杨郑何谢罗梁周许曾萧郭')),
 '職業':{'會計':'会计','保安':'保安','外賣員':'外卖员','補習老師':'补习老师','茶室頭手':'茶室头手','地產經紀':'地产经纪',
   '夜班護士':'夜班护士','羅里司機':'罗里司机','收銀員':'收银员','銀行櫃員':'银行柜员','文員':'文员','網約車司機':'网约车司机',
   '小販':'小贩','人事專員':'人事专员'},
 '祭品':{'榴槤':'榴莲','麻將牌':'麻将牌','一封沒拆的公司信':'一封没拆的公司信','老花眼鏡':'老花眼镜','麥芽飲品罐':'麦芽饮品罐',
   '椰漿飯':'椰浆饭','計算機':'计算器','粉筆':'粉笔','安全帽':'安全帽','一串鑰匙':'一串钥匙','舊手機':'旧手机','萬字票':'万字票',
   '紅包':'红包','藍白拖鞋':'蓝白拖鞋'},
 '年代':{c:c for c in '二三四五六七八'}}
for cat,m in C.items():
  for z,v in m.items(): fixed['亂葬崗〔%s〕%s'%(cat,z)]=v
# 女主版：在既有简中译文基础上改
fem_override={
 'chatter.5ad4c3a266':'结果村民以为阿福旷工，阿福被冼小姐警告了。对不起。',
}
he2she={  # 他 指主角 → 她
 'chatter.8cd25ce936':('飘到他身后','飘到她身后'),
 'chatter.e6cc85dd7c':('。他看见了地面','。她看见了地面'),
 'quest.16eca93c2b':('他没回','她没回'),
 'story.6ae7b385e3':('我问他地契在哪里。他说','我问她地契在哪里。她说'),
 'ui.1fcaf4ab26':('他原话是','她原话是'),
 'ui.47fc3206f7':('他膝盖可以弯','她膝盖可以弯'),
}
log=[]
for x in inp:
  i=x['id']
  if i in fixed: out[i]=fixed[i]; continue
  assert x.get('kind')=='fem', i
  if i in fem_override: t=fem_override[i]
  else:
    hit=db.get(i) or db.get(x['zh_hant']) or db.get(x['yue'])
    vals=sorted(set(v for f,v in hit))
    if len(vals)>1: log.append(('MULTI',i,vals))
    t=x['current'].get('zh_Hans') or vals[0]
  o=t
  if i in he2she:
    a,b=he2she[i]; assert a in t,(i,t); t=t.replace(a,b)
  t=t.replace('少爷','大小姐')
  t=t.replace('陈大福先生','陈大福小姐')
  if t!=o: log.append(('CHG',i,o,t))
  out[i]=t
assert len(out)==len(inp) and all(v.strip() for v in out.values())
import re
PH=re.compile(r'%[sd]|\{[A-Za-z_]+\}|\[/?b\]')
for x in inp:
  src=x['zh_hant'];
  if x['id'].startswith('亂葬崗'): continue
  if sorted(PH.findall(src))!=sorted(PH.findall(out[x['id']])): log.append(('PH',x['id'],src,out[x['id']]))
json.dump(out,open(B+'zh_hans/batch8/tpl.json','w'),ensure_ascii=False,indent=1)
for l in log: print(*l)
print(len(out))
