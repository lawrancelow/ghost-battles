import json,glob,os
os.chdir('/home/claude/ghost-battles/i18n')
src={}
for f in glob.glob('source_v1_20261130/strings_*.json')+glob.glob('source/strings_*.json'):
    for e in json.load(open(f)).get('items',[]): src[e['key']]=e
for f in sorted(glob.glob('ja/batch*/*.json')):
    if 'before' in f: continue
    for k,v in json.load(open(f)).items():
        z=src[k]['zh_hant'] if k in src else k
        if isinstance(v,str) and (z.endswith('攤') or z.endswith('檔') or 'Neckflip' in z or 'Tehlah' in z or 'Lui Char' in z or 'Duckson' in z) and len(z)<30:
            print(f.split('/')[-2:],z,'=>',v)
