import json,sys,time
d=json.load(open(sys.argv[1]))
t=d[0]['text'] if isinstance(d,list) else d
e=json.loads(t)['entries']
cut=(time.time()-float(sys.argv[2] if len(sys.argv)>2 else 600))*1000
for x in sorted([x for x in e if x.get('mtimeMs',0)>cut],key=lambda x:x['mtimeMs']): print(x['name'],x.get('size'),x['mtimeMs'])
