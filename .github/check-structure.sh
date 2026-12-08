#!/usr/bin/env bash
# 结构校验：清单哈希、Markdown 相对链接、JSON/YAML 格式。
# 退出码：0 通过 / 1 失败 / 2 环境错误
set -uo pipefail

cd "$(dirname "$0")/.." || exit 2
FAIL=0

echo "== 1 模板清单哈希 =="
python3 - <<'PY' || FAIL=1
import json, hashlib, os, sys
p = '.standard-project.json'
if not os.path.isfile(p):
    print('FAIL 缺少 .standard-project.json'); sys.exit(1)
d = json.load(open(p, encoding='utf-8'))
files = d.get('template_files', {})
if not files:
    print('FAIL template_files 为空'); sys.exit(1)
bad = 0
for rel, expect in files.items():
    if not os.path.isfile(rel):
        print(f'FAIL 缺失 {rel}'); bad += 1; continue
    actual = hashlib.sha256(open(rel, 'rb').read()).hexdigest()
    if actual != expect:
        print(f'FAIL 哈希不符 {rel}'); bad += 1
if '.standard-project.json' in files:
    print('FAIL 清单登记了自身（循环依赖）'); bad += 1
print(f'校验 {len(files)} 个文件，异常 {bad}')
sys.exit(1 if bad else 0)
PY

echo
echo "== 2 Markdown 相对链接 =="
python3 - <<'PY' || FAIL=1
import os, re, sys
bad, total = [], 0
for root, _, fs in os.walk('.'):
    if '.git' in root.split(os.sep):
        continue
    for f in fs:
        if not f.endswith('.md'):
            continue
        p = os.path.join(root, f)
        try:
            text = open(p, encoding='utf-8').read()
        except UnicodeDecodeError:
            print(f'FAIL 编码错误 {p}'); bad.append((p, 'encoding')); continue
        for m in re.finditer(r'\]\(([^)]+)\)', text):
            link = m.group(1).split('#')[0].strip()
            if not link or link.startswith(('http://', 'https://', 'mailto:')):
                continue
            total += 1
            target = os.path.normpath(os.path.join(root, link))
            if not os.path.exists(target):
                bad.append((p, link))
for p, l in bad[:20]:
    print(f'FAIL {p} -> {l}')
print(f'相对链接 {total} 个，失效 {len(bad)}')
sys.exit(1 if bad else 0)
PY

echo
echo "== 3 JSON 格式 =="
python3 - <<'PY' || FAIL=1
import json, os, sys
bad = 0
for root, _, fs in os.walk('.'):
    if '.git' in root.split(os.sep):
        continue
    for f in fs:
        if not f.endswith('.json'):
            continue
        p = os.path.join(root, f)
        try:
            json.load(open(p, encoding='utf-8'))
        except Exception as e:
            print(f'FAIL {p}: {e}'); bad += 1
print(f'JSON 异常 {bad}')
sys.exit(1 if bad else 0)
PY

echo
echo "== 4 YAML 格式 =="
if command -v ruby >/dev/null 2>&1; then
  ruby -ryaml -e '
    bad = 0
    Dir.glob("**/*.{yml,yaml}").each do |f|
      next if f.include?(".git/")
      begin
        YAML.load_file(f)
      rescue => e
        puts "FAIL #{f}: #{e.message}"; bad += 1
      end
    end
    puts "YAML 异常 #{bad}"
    exit(bad > 0 ? 1 : 0)
  ' || FAIL=1
elif python3 -c 'import yaml' 2>/dev/null; then
  python3 - <<'PY' || FAIL=1
import os, sys, yaml
bad = 0
for root, _, fs in os.walk('.'):
    if '.git' in root.split(os.sep):
        continue
    for f in fs:
        if not f.endswith(('.yaml', '.yml')):
            continue
        p = os.path.join(root, f)
        try:
            list(yaml.safe_load_all(open(p, encoding='utf-8')))
        except Exception as e:
            print(f'FAIL {p}: {e}'); bad += 1
print(f'YAML 异常 {bad}')
sys.exit(1 if bad else 0)
PY
else
  echo "SKIP 无 ruby 与 PyYAML，跳过 YAML 校验"
fi

echo
if [ "$FAIL" = "0" ]; then
  echo "结构校验通过"
  exit 0
else
  echo "结构校验失败"
  exit 1
fi