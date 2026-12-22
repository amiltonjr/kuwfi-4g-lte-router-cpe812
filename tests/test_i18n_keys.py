import json
import os
import re
import subprocess
import unittest

PROJ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JS_DIR = os.path.join(PROJ, 'src', 'www', 'js')
WWW_DIR = os.path.join(PROJ, 'src', 'www')


def load_js_keys(js_path: str) -> dict:
    script = r"""
const fs = require('fs');
const vm = require('vm');
const code = fs.readFileSync(process.argv[1], 'utf8').replace(/^\uFEFF/, '');
const ctx = { Object, Array };
vm.createContext(ctx);
vm.runInContext(code, ctx);
const out = {};
for (const ns of ['share', 'wan', 'vpn']) {
  if (ctx[ns]) out[ns] = ctx[ns];
}
process.stdout.write(JSON.stringify(out));
"""
    res = subprocess.run(['node', '-e', script, js_path], capture_output=True, text=True, encoding='utf-8', check=True)
    return json.loads(res.stdout)


def flatten(obj, prefix=''):
    keys = {}
    for k, v in obj.items():
        p = f'{prefix}.{k}' if prefix else k
        if isinstance(v, dict):
            keys.update(flatten(v, p))
        else:
            keys[p] = v
    return keys


class TestI18nPacks(unittest.TestCase):
    def test_all_three_language_packs_parse_and_align(self):
        en = flatten(load_js_keys(os.path.join(JS_DIR, 'en.js')))
        zh = flatten(load_js_keys(os.path.join(JS_DIR, 'zhcn.js')))
        pt = flatten(load_js_keys(os.path.join(JS_DIR, 'ptbr.js')))

        required_new = [
            'share.titleptbr',
            'share.strestartschedtitle',
            'share.strestartschedenable',
            'share.strestartschedtime',
            'share.strestartcool',
            'share.strestartswapsim',
            'share.strestartschednote',
            'share.strestartinvalidhour',
            'share.strestartinvalidmin',
            'share.sbuttonsave',
        ]
        for k in required_new:
            self.assertIn(k, en, f'Missing {k} in en.js')
            self.assertIn(k, zh, f'Missing {k} in zhcn.js')
            self.assertIn(k, pt, f'Missing {k} in ptbr.js')

        self.assertEqual(sorted(set(en.keys()) - set(pt.keys())), [])
        self.assertEqual(sorted(set(pt.keys()) - set(en.keys())), [])
        self.assertEqual(sorted(set(zh.keys()) - set(en.keys())), [])
        self.assertEqual(sorted(set(en.keys()) - set(zh.keys())), [])

        used_keys = set()
        for fn in os.listdir(WWW_DIR):
            if fn.endswith(('.asp', '.htm')):
                with open(os.path.join(WWW_DIR, fn), encoding='utf-8', errors='replace') as f:
                    txt = f.read()
                used_keys.update(re.findall(r'\b((?:share|wan|vpn)\.[A-Za-z0-9_.]+)\b', txt))
        with open(os.path.join(JS_DIR, 'navigatortab.js'), encoding='utf-8', errors='replace') as f:
            nav_txt = f.read()
        used_keys.update(re.findall(r'\b((?:share|wan|vpn)\.[A-Za-z0-9_.]+)\b', nav_txt))

        bad_suffixes = ('.length', '.split', '.value', '.replace')
        used_keys = {k for k in used_keys if not any(k.endswith(s) for s in bad_suffixes)}

        missing_used_pt = sorted(k for k in used_keys if k not in pt and k in en)
        self.assertEqual(missing_used_pt, [], f'Used keys missing in ptbr.js: {missing_used_pt[:10]}')

        for k, v in en.items():
            if isinstance(v, str):
                self.assertIsNone(re.search(r'\bunknow\b', v.lower()), f'Broken spelling in en.{k}: {v}')
                self.assertNotIn('sevice', v.lower(), f'Typo in en.{k}: {v}')
                self.assertNotIn('\u2014', v, f'Em dash in en.{k}')
                self.assertNotIn('\u00a3', v, f'Mojibake pound sign in en.{k}')
        for k, v in pt.items():
            if isinstance(v, str):
                self.assertNotIn('\u2014', v, f'Em dash in pt.{k}')
                self.assertNotIn('\u2013', v, f'En dash in pt.{k}')


if __name__ == '__main__':
    unittest.main()
