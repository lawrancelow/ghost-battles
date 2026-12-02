#!/usr/bin/env python3
"""程序組第二期 A 組：交翻譯組嘅新句清單 new_templates_A.json（[{zh_hant, yue, refs, note, ...}]）

四類：
 ctx     一字多義獨立 key（ctx_keys.json；譯文用 key「ctx.<id>」交）
 boot    開機畫面／語言包下載畫面新句（prog_extra.json 暫譯；正式譯文照用繁中原句做 key 交）
 image   圖上字（Dato' 金匾「拿督」，暫用 glossary 定譯）
 fem     女主版：原句提到主角（阿福／少爺），而家譯文用咗男性代名詞（he/his、그는…、他）。請交 key@f（例 story.xxx@f）女主版譯文；
         簡中：繁中底本本身都寫「他」嘅（女主模式繁中都係「他」），屬中文組，標 zh_src
用法：python3 mk_new_templates_A.py（先跑 build_tables.py）
"""
import os, re, json, glob, subprocess, tempfile, sys
HERE = os.path.dirname(os.path.abspath(__file__)); GODOT = os.path.abspath(os.path.join(HERE, '..', '..'))
src = tempfile.mkdtemp(prefix='i18n_src_')
subprocess.run([sys.executable, os.path.join(HERE, 'extract.py'), GODOT, src], capture_output=True, check=True)
items = {}
for p in glob.glob(os.path.join(src, 'strings_*.json')):
    for e in json.load(open(p, encoding='utf-8'))['items']: items[e['key']] = e
by_zh = {e['zh_hant']: e for e in items.values()}
T = {l: json.load(open(os.path.join(HERE, 'tables', l + '.json'), encoding='utf-8')) for l in ['zh_Hans', 'en', 'ja', 'ko']}
out = []
def refs(e): return [r.get('at', '') for r in (e or {}).get('refs', [])][:6]

ctx = json.load(open(os.path.join(HERE, 'ctx_keys.json'), encoding='utf-8'))
for i, e in ctx.items():
    if i.startswith('_'): continue
    out.append({'kind': 'ctx', 'key': 'ctx.' + i, 'zh_hant': e['zh_hant'], 'yue': e.get('yue', ''), 'refs': e.get('refs', []),
                'note': e.get('note', '') + ('（已有暫譯：%s，請覆核）' % json.dumps(e['tr'], ensure_ascii=False) if e.get('tr') else '（未譯）'),
                'used_now': e.get('sites_done', [])})
extra = json.load(open(os.path.join(HERE, 'prog_extra.json'), encoding='utf-8'))
for z, m in extra['tr'].items():
    if z == '語言': continue
    e = by_zh.get(z)
    kind = 'image' if z == '拿督' else 'boot'
    note = {'boot': '開機／語言包下載畫面（語言包未下載之前顯示，用目標語言）。暫譯：%s，請覆核',
            'image': "Dato' 金匾圖上字（外語出變體圖 assets/spr/cg_dato_plaque@<loc>.webp，tools/i18n/art_dato.py 由表重出）。暫用 glossary 定譯：%s"}[kind] % json.dumps(m, ensure_ascii=False)
    out.append({'kind': kind, 'key': e['key'] if e else '', 'zh_hant': z, 'yue': (e or {}).get('yue') or '', 'refs': refs(e), 'note': note})

fem = json.load(open(os.path.join(GODOT, 'data', 'fem.json'), encoding='utf-8'))
femk = set(k for k in fem if not k.startswith('_'))
hero = re.compile(r'阿福|少爺|\{主角|陳大福|Kelvin')
en_m = re.compile(r"\b(he|him|his|himself|boy|guy|man|lad|bro|sir|Mr\.?|gentleman|son|dude)\b", re.I)
ko_m = re.compile(r'그는|그가|그의|그를|그한테|그에게|남자|형님|오빠|아저씨|총각')
nf = {'en': 0, 'ko': 0, 'zh_Hans': 0}
for k, e in sorted(items.items()):
    z = e['zh_hant']
    if not hero.search(z) or z in femk or (e.get('yue') or '') in femk: continue
    langs = {}
    if T['en'].get(k) and en_m.search(T['en'][k]): langs['en'] = T['en'][k]
    if T['ko'].get(k) and ko_m.search(T['ko'][k]): langs['ko'] = T['ko'][k]
    if T['zh_Hans'].get(k) and '他' in T['zh_Hans'][k] and '他' in z: langs['zh_Hans'] = T['zh_Hans'][k]
    if not langs: continue
    for l in langs: nf[l] += 1
    out.append({'kind': 'fem', 'key': k, 'key_f': k + '@f', 'zh_hant': z, 'yue': e.get('yue') or '', 'refs': refs(e),
                'note': '女主版：句入面嘅男性代名詞（如果指主角）請改女性，交 %s@f；唔係指主角就唔使交。%s' % (k, '簡中：繁中底本都寫「他」，女主模式繁中一樣係「他」→ 先交中文組（fem.json 補女主版句）' if 'zh_Hans' in langs else ''),
                'langs': sorted(langs), 'current': langs})
json.dump(out, open(os.path.join(HERE, 'new_templates_A.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
from collections import Counter
print(Counter(o['kind'] for o in out), '女主版候選（按語言）', nf)
