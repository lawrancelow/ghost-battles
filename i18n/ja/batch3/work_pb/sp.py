import json,glob,sys
R='/home/claude/ghost-battles/i18n/'
JA={}
for f in glob.glob(R+'ja/batch3/story_p[1-4].json'): JA.update(json.load(open(f)))
ins=[]
for f in glob.glob(R+'batch3/in_[1-4].json'): ins+=json.load(open(f))
for s in sys.argv[1:]:
  print('##',s)
  for x in ins:
    if x['speaker']==s or (s.startswith('@') and any(s[1:] in r['at'] for r in x['refs'])): print('  ',x['zh'][:60],'||',JA.get(x['key'],'')[:80])
