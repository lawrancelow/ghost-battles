import json
B='/home/claude/ghost-battles/i18n/zh_hans/batch3/'
# (part, key, old_substring, new_substring, reason)
C=[
('1','story.e524d44c48','你的学贷催款信寄回家了','你助学贷款的信寄回家了','同一原文跨 part 统一（跟 p4 story.441bcbb88e；学债＝助学贷款）'),
('2','story.844209863f','自修室','自习室','自修室→自习室（全批统一，大陆说法）'),
('2','story.63e858085a','自修室','自习室','同上'),
('2','story.b8321b183a','自修室','自习室','同上'),
('2','story.4fda69df0a','自修室','自习室','同上'),
('2','story.312a9aeca1','自修室','自习室','同上'),
('2','story.6b4481389c','。原拟 Orang Minyak，因其传说核心涉性侵犯，已换掉。','。','DECISIONS 24：开发备注删'),
('2','story.86a05a0e38','（本作不画内脏，颈下画成发光灯笼尾）','','DECISIONS 30：美术备注删'),
('2','story.1d1b4b5596','本作原创（STORY_BIBLE 人物卡）：','本作原创：','DECISIONS 30：STORY_BIBLE 删'),
('2','story.1d1b4b5596','永远不会投降。立绘用老板原有的图（定案之前先用暂代图）。','永远不会投降。','DECISIONS 24：立绘暂代图备注删'),
('2','story.e03fdd8957','（出处待美术出图前再核对原文）','','DECISIONS 24：出处待核对备注删'),
('3','story.5cd31548ab','扫他的墙脚','扫它的墙脚','涂壁是墙，用“它”（跟 pb 同句、本批 join_nw_nurikabe 台词）'),
('3','story.22a64704d6','。本作画成年女子、腰下以烟雾收口。','。','DECISIONS 30：造型备注删'),
('3','story.d72cef89dd','。本作造型与老板的《画皮》短剧刻意区分。','。','DECISIONS 30：明列例子删'),
('3','story.8efa981d88','（本作不画任何品牌）','','DECISIONS 30：美术备注删（与 pb story.91154f36bf 一致）'),
('3','story.41d385f04c','的木乃伊；本作取旧戏院怪兽片里“扎满绷带、一跛一跛”的形象。','的木乃伊。','DECISIONS 30：造型备注删（跟英文统一处理）'),
('3','story.5ba27f4076','（本作不写任何品牌）','','DECISIONS 30：美术备注删'),
('3','story.23d8b58d96','（本作不画真实车款）','','DECISIONS 30：美术备注删'),
('3','story.a46eddf93f','（STORY_BIBLE 支线角色）','','DECISIONS 30：STORY_BIBLE 删'),
('3','story.6f6640ccb2','（STORY_BIBLE 支线角色）','','DECISIONS 30：STORY_BIBLE 删'),
('3','story.11f67c0a15','（STORY_BIBLE 夜冷村员工①）','','DECISIONS 30：STORY_BIBLE 删'),
('3','story.059dfb9447','（STORY_BIBLE 夜冷村员工②）','','DECISIONS 30：STORY_BIBLE 删'),
('3','story.bf7e6f4a17','“集团审批部·阴司审批官”，只写成公务员，不写成神。','“集团审批部·阴司审批官”。','DECISIONS 30：“不写成神”删'),
('3','story.ebe97c0a07','（STORY_BIBLE 地府公司化）','','DECISIONS 30：STORY_BIBLE 删'),
('3','story.3cc0cd0229','古籍未见，本作如实注明。','古籍未见。','DECISIONS 30：“本作如实注明”删'),
('3','story.c18e8d3add','（本作不画任何真实车款、车行标志或车牌。）','','DECISIONS 30：美术备注删'),
('4','story.6ddeae6417','家喻户晓；本作据此演绎。','家喻户晓。','DECISIONS 31：“本作据此演绎”删（与 pb 同句一致）'),
('4','story.43ea9525d4','她便接不回身。本作断口以烟雾收口。','她便接不回身。','DECISIONS 30：造型备注删（p4 审稿原判照留，以 D30 为准）'),
('4','story.0c07418bec','只能冲着他来','只能冲着它来','涂壁是墙，用“它”'),
('4','story.14146db295','师傅，去前面那儿，不用找了。','师傅，去前面那里，不用找钱。','同一原文跨 part 统一（跟 p3 story.076828060b）'),
('4','fem.a557b3c861','这个妹妹好用功','这个妹妹真用功','同一原文两 key 统一（跟 fem.3357b3c683）'),
('4','fem.ee3fa945e1','叫店家帮你装好了','让店家帮你装好了','同一原文两 key 统一（跟 fem.a37c251100）'),
('4','fem.f6cf66e764','我扣了个篮','我灌了个篮','同一原文两 key 统一（跟 fem.bcc59b3b3b；p4 审稿建议 1）'),
('4','fem.755e9a289a','长大十八年','长大了十八年','同一原文两 key 统一（跟 fem.d68f79c016）'),
]
for k in ['d5d7ccc714','dd637ed28a','87a0859c4b','a61b56cc91','71f1de2047','28997cd6a9','de53c36c50','2fdc7c39f7','927fae1aaa','2b6d5a8792']:
  C.append(('4','fem.'+k,'少爷','大小姐','DECISIONS 30：女主版小纸称呼直接译女主称呼（跟 p4 其余 fem、pb 女主场景“大小姐”）'))
data={p:json.load(open(B+f'story_p{p}.json')) for p in '1234b'}
log=[]
for p,k,a,b,why in C:
  v=data[p][k]
  assert v.count(a)==1,(p,k,a,v)
  nv=v.replace(a,b)
  log.append({'part':p,'key':k,'old':v,'new':nv,'why':why})
  data[p][k]=nv
for p in '1234b':
  json.dump(data[p],open(B+f'story_p{p}.json','w'),ensure_ascii=False,indent=1)
json.dump(log,open(B+'work_consol/changes.json','w'),ensure_ascii=False,indent=1)
print('changes',len(C),'keys',len({(l['part'],l['key']) for l in log}))
