#!/usr/bin/env python3
"""出補丁＋語言包（程序組第二期 A 組，2026-12-02）

補丁有 100MiB 上限，簡中／日／韓嘅字型同語言表唔入補丁，另外做「語言包」（每語一個 pck），同補丁放喺同一個更新目錄（godot-update/）。
遊戲揀咗呢三種語言先下載（core/langpack.gd）。英文、繁中、粵語唔使下載。

用法（取代 devkit mkpatch.sh 嗰一步）：
  python3 mk_langpacks.py --new /tmp/newNN --base <repo>/godot/tools/devkit/base_0102 --ver 0.10.2 --n <補丁號> --out /tmp/patchNN
    --new   prep.sh 輸出（入面有 Android.pck、Linux.pck、godot/）
    --out   放補丁、語言包、version.json 嘅目錄（先抄一份現行 version.json 入去）
做法：
  1. 每個平台 pck 同底包清單比較（pck.py diff）→ 改動清單
  2. 抽走語言包檔：data/i18n/<loc>.json.br、fonts/i18n/<loc>/*（連 .godot/imported 入面嘅 fontdata）、assets/spr/*@<loc>.webp（連 ctex）
  3. 每種語言打包 lang_<底包>_<loc>_<md5 前 8 位>.pck（內容一樣＝同一個檔，平台之間共用）
  4. 寫 data/i18n/packs.json（{packs: {loc: {file, md5, size}}}）加入補丁；打補丁 pck
  5. version.json：base[ver][平台]＝補丁（同 mkpatch 一樣）；頂層 "lang"＝現用語言包清單（舊版程式唔睇呢欄）；刪走冇再用嘅舊語言包
"""
import os, re, sys, json, hashlib, subprocess, shutil, argparse

PACK_LOCS = ['zh_Hans', 'ja', 'ko', 'en']   # [統籌 12-02] 英文都改下載：補丁超上限
HERE = os.path.dirname(os.path.abspath(__file__))
PCK_PY = os.path.join(HERE, '..', 'update', 'pck.py')
MAKE_PCK = os.path.join(HERE, '..', 'update', 'make_pck.gd')
GODOT_BIN = os.environ.get('GODOT', '/opt/godot/Godot_v4.3-stable_linux.x86_64')
LIMIT = 100 * 1024 * 1024


def md5f(p):
    h = hashlib.md5()
    with open(p, 'rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''): h.update(b)
    return h.hexdigest()


def imported_paths(remap_file):
    """export 版 .import（remap）入面指去 .godot/imported 嘅路徑"""
    s = open(remap_file, encoding='utf-8', errors='ignore').read()
    return set(re.findall(r'path(?:\.[a-z0-9_]+)?="(res://\.godot/imported/[^"]+)"', s))


ALL = '*'   # index 每個語言包都放一份（外語先用到）


def loc_of(res):
    if res == 'res://data/i18n/index.json.br': return ALL
    if res.startswith('res://fonts/i18n/latin/'): return 'en'
    for loc in PACK_LOCS:
        if res == 'res://data/i18n/%s.json.br' % loc: return loc
        if res.startswith('res://fonts/i18n/%s/' % loc): return loc
        if re.match(r'^res://assets/spr/[^/]+@%s\.(webp|png)\.import$' % loc, res): return loc
    return None


def make_pck(lst, out, cwd):
    lf = out + '.list.json'
    json.dump(lst, open(lf, 'w'))
    r = subprocess.run([GODOT_BIN, '--headless', '-s', os.path.abspath(MAKE_PCK), '--', lf, out], cwd=cwd, capture_output=True, text=True)
    os.remove(lf)
    if not os.path.exists(out): sys.exit('make_pck 失敗：' + r.stderr[-600:])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--new', required=True); ap.add_argument('--base', required=True)
    ap.add_argument('--ver', required=True); ap.add_argument('--n', type=int, required=True); ap.add_argument('--out', required=True)
    ap.add_argument('--plats', default='android,linux')
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    vj = os.path.join(a.out, 'version.json')
    o = json.load(open(vj)) if os.path.exists(vj) else {'base': {}}
    vtag = a.ver.replace('.', '')
    cwd = os.path.join(a.new, 'godot')
    packs_all = {}   # file → {md5,size,loc}
    report = {}
    for k in a.plats.split(','):
        P = 'Android' if k == 'android' else ('Linux' if k == 'linux' else k)
        man = os.path.join(a.base, k + '.json')
        bp = os.path.join(a.base, P + '.pck')
        if os.path.exists(bp): subprocess.run([sys.executable, PCK_PY, 'manifest', bp, man], check=True, capture_output=True)
        d = '/tmp/langdiff_%s_%s' % (vtag, k)
        shutil.rmtree(d, ignore_errors=True)
        subprocess.run([sys.executable, PCK_PY, 'diff', os.path.join(a.new, P + '.pck'), man, d], check=True, capture_output=True)
        lst = json.load(open(os.path.join(d, '_list.json')))
        # 分類
        imp_loc = {}
        for res, path in lst:
            loc = loc_of(res)
            if loc and res.endswith('.import'):
                for ip in imported_paths(path): imp_loc[ip] = loc
        lang = {l: [] for l in PACK_LOCS}; patch = []
        for res, path in lst:
            loc = loc_of(res) or imp_loc.get(res)
            if loc == ALL:
                for l in PACK_LOCS: lang[l].append([res, path])
            else: (lang[loc] if loc else patch).append([res, path])
        # 語言包
        info = {}
        for loc in PACK_LOCS:
            if not lang[loc]: continue
            tmp = os.path.join(a.out, '_tmp_%s.pck' % loc)
            make_pck(lang[loc], tmp, cwd)
            m = md5f(tmp)
            fn = 'lang_%s_%s_%s.pck' % (vtag, loc, m[:8])
            dst = os.path.join(a.out, fn)
            if os.path.exists(dst): os.remove(tmp)
            else: os.rename(tmp, dst)
            sz = os.path.getsize(dst)
            info[loc] = {'file': fn, 'md5': m, 'size': sz}
            packs_all[fn] = {'loc': loc, 'md5': m, 'size': sz}
            report.setdefault(k, {})[loc] = {'files': len(lang[loc]), 'bytes': sz, 'file': fn}
        pj = os.path.join(d, 'data', 'i18n', 'packs.json')
        os.makedirs(os.path.dirname(pj), exist_ok=True)
        json.dump({'_note': '語言包（tools/i18n/mk_langpacks.py 生成；core/langpack.gd 讀）', 'base': a.ver, 'patch': a.n, 'packs': info}, open(pj, 'w'), ensure_ascii=False, indent=1)
        patch.append(['res://data/i18n/packs.json', pj])
        # 補丁
        fn = 'p_%s_%s_%d.pck' % (vtag, k, a.n)
        out = os.path.join(a.out, fn)
        if os.path.exists(out): os.remove(out)
        make_pck(patch, out, cwd)
        sz = os.path.getsize(out)
        assert sz < LIMIT, '補丁 %d bytes 超過 GitHub 單檔 100MiB 上限' % sz
        cur = o['base'].get(a.ver, {}).get(k, {})
        if cur.get('file') and cur['file'] != fn and os.path.exists(os.path.join(a.out, cur['file'])): os.remove(os.path.join(a.out, cur['file']))
        o['base'].setdefault(a.ver, {})[k] = {'ver': a.n, 'file': fn, 'md5': md5f(out), 'size': sz}
        report.setdefault(k, {})['patch'] = {'files': len(patch), 'bytes': sz, 'file': fn}
        print('%s 補丁 %d：%d 檔 %d bytes（上限 %d，尚餘 %d）' % (k, a.n, len(patch), sz, LIMIT, LIMIT - sz))
        for loc, r in report[k].items():
            if loc != 'patch': print('   語言包 %-7s %4d 檔 %9d bytes  %s' % (loc, r['files'], r['bytes'], r['file']))
    # version.json 頂層 lang：現用語言包（同一個底包）；冇再用嘅舊包刪走
    old = o.get('lang', {}).get(a.ver, {})
    for fn in old:
        if fn not in packs_all and os.path.exists(os.path.join(a.out, fn)): os.remove(os.path.join(a.out, fn))
    o.setdefault('lang', {})[a.ver] = packs_all
    json.dump(o, open(vj, 'w'), indent=1, ensure_ascii=False)
    json.dump(report, open(os.path.join(a.out, 'langpack_report.json'), 'w'), indent=1, ensure_ascii=False)


if __name__ == '__main__':
    main()
