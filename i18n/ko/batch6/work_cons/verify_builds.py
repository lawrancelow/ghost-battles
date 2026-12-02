# 沙盒重 build 6 個 part（唔郁正式檔），對比重組結果同正式 ui_p*.json
import os,shutil,subprocess,json,glob,sys
R='/home/claude/ghost-battles/i18n'
S='/tmp/sbx6/i18n'
if os.path.exists('/tmp/sbx6'): shutil.rmtree('/tmp/sbx6')
os.makedirs(S+'/batch6'); os.makedirs(S+'/ko')
for f in glob.glob(R+'/batch6/in_*.json'): shutil.copy2(f,S+'/batch6/')
shutil.copytree(R+'/ko/batch6',S+'/ko/batch6',ignore=shutil.ignore_patterns('__pycache__'))
CMD={1:['build_check.py'],2:['build_check.py'],3:['build_check.py','--write'],4:['build_check.py','--write'],5:['build.py'],6:['build.py']}
ok=True
for p in range(1,7):
    w=f'{S}/ko/batch6/work_p{p}'
    for py in glob.glob(w+'/*.py'):
        t=open(py).read().replace('/home/claude/ghost-battles/i18n',S)
        open(py,'w').write(t)
    # 先刪沙盒輸出，確保係重 build 出嚟
    os.remove(f'{S}/ko/batch6/ui_p{p}.json')
    r=subprocess.run(['python3']+CMD[p],cwd=w,capture_output=True,text=True)
    tail=(r.stdout+r.stderr).strip().split('\n')
    errs=[l for l in tail if l.startswith('ERR') or 'Error' in l or 'missing' in l and not l.startswith('src')]
    if errs: print(f'p{p} build 訊息:', errs[:10])
    if not os.path.exists(f'{S}/ko/batch6/ui_p{p}.json'):
        print(f'p{p}: build 冇寫輸出', tail[-8:]); ok=False; continue
    a=json.load(open(f'{S}/ko/batch6/ui_p{p}.json')); b=json.load(open(f'{R}/ko/batch6/ui_p{p}.json'))
    diff=[k for k in b if a.get(k)!=b[k]]
    print(f'p{p}: build 尾行={tail[-1][:80]!r}  重組 {len(a)} vs 正式 {len(b)}  不同 {len(diff)}  key次序同={list(a)==list(b)}')
    for k in diff[:5]: print('   ',k,'\n     build:',a.get(k),'\n     json :',b[k])
    if diff or list(a)!=list(b): ok=False
print('ALL MATCH' if ok else 'MISMATCH')
