# 沙盒重 build 受影響嘅舊批 part，對比正式 json（唔郁正式檔）
import os,shutil,subprocess,json,glob
R='/home/claude/ghost-battles/i18n'; S='/tmp/sbxo/i18n'
if os.path.exists('/tmp/sbxo'): shutil.rmtree('/tmp/sbxo')
os.makedirs(S+'/ko')
for b in ['batch2','batch3','batch4','batch5']: shutil.copytree(R+'/'+b,S+'/'+b)
for b in ['batch2','batch3','batch4','batch5']: shutil.copytree(R+'/ko/'+b,S+'/ko/'+b,ignore=shutil.ignore_patterns('__pycache__'))
JOBS=[('batch2/work',['check_ko_b2.py','build'],'batch2/quest.json'),
      ('batch3/work_p2',['check_p2.py','build'],'batch3/story_p2.json'),
      ('batch3/work_p4',['build_check_p4.py'],'batch3/story_p4.json'),
      ('batch4/work_p6',['build_check_p6.py'],'batch4/chatter_p6.json'),
      ('batch5/work_p1',['build_check.py'],'batch5/data_p1.json'),
      ('batch5/work_p2',['build_check.py'],'batch5/data_p2.json')]
for w,cmd,out in JOBS:
    wd=f'{S}/ko/{w}'
    for py in glob.glob(wd+'/*.py'):
        t=open(py).read().replace(R,S); open(py,'w').write(t)
    os.remove(f'{S}/ko/{out}')
    r=subprocess.run(['python3']+cmd,cwd=wd,capture_output=True,text=True)
    o=(r.stdout+r.stderr).strip().split('\n')
    if not os.path.exists(f'{S}/ko/{out}'): print(w,'冇寫輸出',o[-6:]); continue
    a=json.load(open(f'{S}/ko/{out}')); b=json.load(open(f'{R}/ko/{out}'))
    d=[k for k in b if a.get(k)!=b[k]]
    print(f'{w}: 尾行={o[-1][:70]!r} 重組 {len(a)} vs {len(b)} 不同 {len(d)} 次序同={list(a)==list(b)}')
    for k in d[:3]: print('  ',k,a.get(k),'|',b[k])
# batch1：工作檔行 vs json
it=json.load(open(R+'/ko/batch1/names_item.json'))
L=[l.split('\t',1) for f in sorted(glob.glob(R+'/ko/batch1/work/item_*.tsv')) for l in open(f).read().split('\n') if '\t' in l]
print('batch1 陽間站崗 json=',it['陽間站崗'],' 工作檔含=',any(v==it['陽間站崗'] for _,v in L))
