#!/usr/bin/env python3
"""過勞鬼大作戰 多語言建表工具（程序組第一期）

用法：
  python3 build_tables.py [--godot <godot 目錄>] [--tr <譯文根目錄>] [--source <底本目錄>] [--out <輸出目錄>] [--report <報告目錄>]
預設：
  --godot   本檔所在專案（tools/i18n/../..）
  --tr      /home/claude/ghost-battles/i18n（入面 <lang>/batch1..7/*.json）
  --source  唔俾就即場用 extract.py 對 --godot 重抽（保證 index 同現行遊戲文字一致）
  --out     <godot>/data/i18n（遊戲讀嘅 brotli 壓縮版 *.json.br；補丁有 100MiB 上限，壓縮後細約 3.5 倍）
  --tables  <godot>/tools/i18n/tables（同一份表嘅可讀 JSON，唔入包）
  --report  <godot>/tools/i18n/report

輸出：
  <loc>.json(.br)   {key: 譯文}（loc＝zh_Hans／en／ja／ko；只收遊戲查得到嘅 key，連 key@f 女主版）
  index.json(.br)   {"zh": {繁中原文: key}, "yue": {粵語原文: key}, "disp": [只喺顯示層翻譯嘅 key], "meta": {...}}
  report/coverage.json、report/missing_<loc>.json、report/problems_<loc>.json、report/charset_<loc>.txt
可以重跑：key＝類別＋繁中原文 sha1，原文唔變 key 唔變；新句自動入缺譯清單。
"""
import os, re, sys, json, glob, subprocess, tempfile, collections, hashlib
import brotli   # pip install brotli（Godot 用 PackedByteArray.decompress_dynamic(COMPRESSION_BROTLI) 解）

HERE = os.path.dirname(os.path.abspath(__file__))
def arg(name, dflt=None):
    if name in sys.argv:
        i = sys.argv.index(name)
        return sys.argv[i + 1]
    return dflt

GODOT = os.path.abspath(arg('--godot', os.path.join(HERE, '..', '..')))
TR = arg('--tr', '/home/claude/ghost-battles/i18n')
OUT = arg('--out', os.path.join(GODOT, 'data', 'i18n'))
REP = arg('--report', os.path.join(HERE, 'report'))
TAB = arg('--tables', os.path.join(HERE, 'tables'))


def write_table(name, obj):
    raw = json.dumps(obj, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
    open(os.path.join(TAB, name), 'wb').write(raw)
    open(os.path.join(OUT, name + '.br'), 'wb').write(brotli.compress(raw, quality=11))
    if os.path.exists(os.path.join(OUT, name)): os.remove(os.path.join(OUT, name))   # 舊版未壓縮檔
SRC = arg('--source')

LOCS = {'zh_Hans': 'zh_hans', 'en': 'en', 'ja': 'ja', 'ko': 'ko'}   # 遊戲語言代碼 → 譯文目錄
CATS = ['story', 'fem', 'chatter', 'quest', 'names_ghost', 'names_item', 'ui', 'data', 'image']
CAT_PRI = {c: i for i, c in enumerate(['names_ghost', 'names_item', 'story', 'quest', 'ui', 'data', 'chatter', 'fem', 'image'])}
KEY = re.compile(r'^(%s)\.[0-9a-f]{10}(@f)?$' % '|'.join(CATS))
CTX_KEY = re.compile(r'^ctx\.[a-z0-9_]+(@f)?$')   # [第二期 A] 一字多義獨立 key（DB.K），登記喺 ctx_keys.json
SKIP_NAME = re.compile(r'(_before_|work|flagged|_src|notes|review|^_)')
PRINTF = re.compile(r'%(?:%|[-+0#]?\d*(?:\.\d+)?[sdfixXoc])')   # GDScript「%」格式化用到嘅；唔收空格旗標（"45% damage" 唔係佔位符）
BRACE = re.compile(r'\{[A-Za-z_一-鿿][^{}]{0,12}\}')
DISP_FLAGS = {'internal_cmp', 'dict_key'}   # 程式比較／字典鍵：N()/L() 唔換（免得壞邏輯），只喺顯示層（Label、fillText）換


def load_source():
    d = SRC
    if not d:
        d = tempfile.mkdtemp(prefix='i18n_src_')
        r = subprocess.run([sys.executable, os.path.join(HERE, 'extract.py'), GODOT, d], capture_output=True, text=True)
        if r.returncode != 0:
            sys.exit('extract.py 失敗：' + r.stderr[-800:])
    items = {}
    for p in sorted(glob.glob(os.path.join(d, 'strings_*.json'))):
        for e in json.load(open(p, encoding='utf-8'))['items']:
            items[e['key']] = e
    return items, d


def tr_files(ldir):
    fs = []
    for b in range(1, 9):
        for p in sorted(glob.glob(os.path.join(TR, ldir, 'batch%d' % b, '*.json'))):
            if SKIP_NAME.search(os.path.basename(p)): continue
            fs.append(p)
    return fs


def printf_seq(s):
    return [m for m in PRINTF.findall(s) if m != '%%']


def main():
    items, srcdir = load_source()
    # [統籌 12-02] B 組改模板後舊碎片 key 唔再喺碼出現，但新模板未譯前外語要靠佢哋拼字：保留
    ofp = os.path.join(HERE, 'old_fragments_B.json')
    if os.path.exists(ofp):
        for e in json.load(open(ofp, encoding='utf-8')):
            if e['key'] not in items:
                items[e['key']] = {'key': e['key'], 'cat': e['key'].split('.')[0], 'zh_hant': e['zh_hant'], 'yue': e.get('yue', ''), 'refs': [{'at': r} for r in e.get('old_refs', [])], 'flags': [], 'chars': len(e['zh_hant'])}
    extra = json.load(open(os.path.join(HERE, 'prog_extra.json'), encoding='utf-8'))
    skip = set(extra.get('skip', []))
    for k in [k for k, e in items.items() if e['zh_hant'] in skip and all(r.get('at', '').startswith(('core/db_impl.gd', 'ui/settings/settings_panel.gd')) for r in e.get('refs', []))]:
        del items[k]   # 只喺程序組 i18n 常數出現嘅（語言名、各語言主角名）：唔係要譯嘅句
    by_zh = collections.defaultdict(list); by_yue = collections.defaultdict(list)
    for k, e in items.items():
        by_zh[e['zh_hant']].append(k)
        if e.get('yue'): by_yue[e['yue']].append(k)

    # ---------- 讀譯文 ----------
    trans = {}      # loc -> {key: text}
    stats_in = {}
    orphans = {}
    ctx = {k: v for k, v in json.load(open(os.path.join(HERE, 'ctx_keys.json'), encoding='utf-8')).items() if not k.startswith('_')}
    ctx_tr = {}
    for loc, ldir in LOCS.items():
        strong = {}; weak = {}; orph = []; nfile = 0; cstrong = {}
        for p in tr_files(ldir):
            d = json.load(open(p, encoding='utf-8')); nfile += 1
            fem_file = os.path.basename(p).endswith('_f.json')
            for k, v in d.items():
                if not isinstance(v, str): continue
                if CTX_KEY.match(k):   # ctx.<id>：翻譯組正式譯文
                    if k.split('@')[0][4:] in ctx and v.strip(): cstrong[k] = v
                    else: orph.append([os.path.relpath(p, TR), k, v[:60]])
                    continue
                if KEY.match(k):
                    kk = k
                    if fem_file and not kk.endswith('@f'): kk += '@f'
                    base = kk[:-2] if kk.endswith('@f') else kk
                    if base not in items: orph.append([os.path.relpath(p, TR), k, v[:60]]); continue
                    strong[kk] = v
                else:
                    ks = by_zh.get(k) or by_yue.get(k)
                    if not ks: orph.append([os.path.relpath(p, TR), k, v[:60]]); continue
                    for kk in ks: weak[kk] = v
        t = dict(weak); t.update(strong)
        for z, m in extra.get('tr', {}).items():   # 程序組新加介面字（未經翻譯組）：只補冇譯文嘅
            for kk in by_zh.get(z, []):
                if not t.get(kk) and m.get(loc): t[kk] = m[loc]
        ct = {('ctx.' + i): e['tr'][loc] for i, e in ctx.items() if e.get('tr', {}).get(loc)}   # 暫譯
        ct.update(cstrong)
        ctx_tr[loc] = ct
        trans[loc] = t; orphans[loc] = orph
        stats_in[loc] = {'files': nfile, 'entries': len(t), 'orphans': len(orph)}

    # ---------- 查表用 index：文字 → 主 key ----------
    def score(k):
        n = sum(1 for loc in LOCS if trans[loc].get(k))
        return (-n, CAT_PRI.get(items[k]['cat'], 9), k)
    idx_zh = {}; idx_yue = {}; dup = 0
    for z, ks in by_zh.items():
        if z == '': continue
        ks = sorted(ks, key=score); idx_zh[z] = ks[0]; dup += len(ks) > 1
    for y, ks in by_yue.items():
        if y in idx_zh or y == '': continue   # 繁中優先
        idx_yue[y] = sorted(ks, key=score)[0]
    reach = set(idx_zh.values()) | set(idx_yue.values())
    disp = sorted(k for k in reach if DISP_FLAGS & set(items[k].get('flags', [])))

    os.makedirs(OUT, exist_ok=True); os.makedirs(REP, exist_ok=True); os.makedirs(TAB, exist_ok=True)
    cov = {'_note': '覆蓋率＝遊戲查得到嘅 key（index 主 key）有幾多有譯文；female＝key@f 女主版數', 'source': srcdir if SRC else '即場重抽', 'dup_texts': dup,
           'reachable': len(reach), 'disp_only': len(disp), 'langs': {}}
    for loc in LOCS:
        t = trans[loc]; out = {}; miss = []; probs = []; dupfill = 0
        for text, k in list(idx_zh.items()) + list(idx_yue.items()):
            v = t.get(k)
            if not v:   # 主 key 冇譯，借同原文其他 key 嘅譯文
                for k2 in (by_zh.get(text, []) + by_yue.get(text, [])):
                    if t.get(k2): v = t[k2]; dupfill += 1; break
            src_text = items[k]['zh_hant']
            if not v:
                if k not in out: miss.append(k)
                continue
            if v.strip() == '':
                probs.append({'key': k, 'kind': 'empty', 'zh': src_text}); continue
            if printf_seq(v) != printf_seq(src_text) and printf_seq(v) != printf_seq(text):
                probs.append({'key': k, 'kind': 'printf', 'zh': src_text, 'tr': v}); continue   # %s/%d 次序或數量唔同：會令格式化報錯，唔收
            bz = set(BRACE.findall(src_text)); bv = set(BRACE.findall(v))
            if bv - bz: probs.append({'key': k, 'kind': 'brace_extra', 'zh': src_text, 'tr': v}); continue   # 多咗原文冇嘅 {x}：會原封顯示花括號，唔收
            elif bz - bv: probs.append({'key': k, 'kind': 'brace_missing', 'zh': src_text, 'tr': v})
            out[k] = v
        nfem = 0
        for k, v in t.items():
            if k.endswith('@f') and k[:-2] in reach and v.strip():
                out[k] = v; nfem += 1
        miss = sorted(k for k in reach if k not in out)
        bycat = collections.Counter(items[k]['cat'] for k in reach)
        bycat_ok = collections.Counter(items[k]['cat'] for k in reach if k in out)
        chars_tot = sum(items[k]['chars'] for k in reach)
        chars_ok = sum(items[k]['chars'] for k in reach if k in out)
        cov['langs'][loc] = dict(stats_in[loc], translated=len([k for k in out if not k.endswith('@f')]), female=nfem,
                                 missing=len(miss), pct=round(100.0 * (len(reach) - len(miss)) / max(1, len(reach)), 2),
                                 pct_chars=round(100.0 * chars_ok / max(1, chars_tot), 2), dup_fill=dupfill,
                                 problems=collections.Counter(p['kind'] for p in probs),
                                 by_cat={c: '%d/%d' % (bycat_ok[c], bycat[c]) for c in sorted(bycat)})
        out.update(ctx_tr[loc])
        cov['langs'][loc]['ctx'] = '%d/%d' % (len([k for k in ctx_tr[loc] if '@' not in k]), len(ctx))
        write_table(loc + '.json', dict(sorted(out.items())))
        json.dump([{'key': k, 'cat': items[k]['cat'], 'zh': items[k]['zh_hant'], 'flags': items[k].get('flags', []),
                    'at': (items[k].get('refs') or [{}])[0].get('at', '')} for k in miss],
                  open(os.path.join(REP, 'missing_%s.json' % loc), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
        json.dump({'problems': probs, 'orphans': orphans[loc]}, open(os.path.join(REP, 'problems_%s.json' % loc), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
        cs = set()
        for v in out.values(): cs.update(v)
        open(os.path.join(REP, 'charset_%s.txt' % loc), 'w', encoding='utf-8').write(''.join(sorted(cs)))
    meta = {'built_from': os.path.basename(TR.rstrip('/')), 'n_zh': len(idx_zh), 'n_yue': len(idx_yue),
            'sig': hashlib.sha1(json.dumps([sorted(idx_zh.items()), sorted(idx_yue.items())], ensure_ascii=False).encode()).hexdigest()[:12]}
    write_table('index.json', {'meta': meta, 'zh': idx_zh, 'yue': idx_yue, 'disp': disp})
    # 全部原文用字（簡中等語言退回繁中時都要顯示得到）
    cs = set()
    for e in items.values(): cs.update(e['zh_hant']); cs.update(e.get('yue') or '')
    open(os.path.join(REP, 'charset_source.txt'), 'w', encoding='utf-8').write(''.join(sorted(cs)))
    cov['files'] = {fn: os.path.getsize(os.path.join(OUT, fn)) for fn in sorted(os.listdir(OUT))}
    json.dump(cov, open(os.path.join(REP, 'coverage.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print('可查 key %d（重複原文 %d 組；只限顯示層 %d）' % (len(reach), dup, len(disp)))
    for loc, c in cov['langs'].items():
        print('%-7s 譯 %5d  缺 %5d  覆蓋 %6.2f%%（字數 %6.2f%%） 女主版 %3d  問題 %s  孤兒 %d' % (
            loc, c['translated'], c['missing'], c['pct'], c['pct_chars'], c['female'], dict(c['problems']), c['orphans']))
    for fn in sorted(os.listdir(OUT)):
        print('  data/i18n/%s %d bytes（未壓縮 %d）' % (fn, os.path.getsize(os.path.join(OUT, fn)), os.path.getsize(os.path.join(TAB, fn[:-3]))))


if __name__ == '__main__':
    main()
