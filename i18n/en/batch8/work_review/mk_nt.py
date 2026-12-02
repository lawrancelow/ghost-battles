import json,sys,copy
nt=json.load(open('/home/claude/wt/i18n_c/godot/tools/i18n/new_templates_C.json',encoding='utf-8'))
tpl=json.load(open(sys.argv[1]))
over=json.loads(sys.argv[3]) if len(sys.argv)>3 else {}
n=0
for e in nt:
  k=e['zh_hant']
  if k in tpl:
    e.setdefault('proposed',{})['en']=over.get(k,tpl[k]); n+=1
json.dump(nt,open(sys.argv[2],'w'),ensure_ascii=False)
print('injected',n,'of',len(nt))
