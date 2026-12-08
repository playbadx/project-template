#!/usr/bin/env bash
# 路径守卫：禁止通用模板与项目文档出现设备/系统/用户目录的绝对路径。
# 规则正文见 docs/rules/storage-rules.md「路径与环境适配」。
# 用法：bash .github/check-paths.sh [扫描根目录]
set -uo pipefail

ROOT="${1:-.}"
cd "$ROOT" || { echo "无法进入扫描根目录: $ROOT" >&2; exit 2; }

# 每行可加 `path-guard:ignore` 显式豁免（仅用于规则文档中列举禁用形式）。
PATTERNS=(
  '/Volumes/'
  '/Users/'
  '/home/[A-Za-z0-9_]'
  '/opt/'
  '/mnt/'
  '/vol[0-9]'
  '~/'
  '[A-Za-z]:\\\\'
  '192\.168\.'
  '172\.(1[6-9]|2[0-9]|3[01])\.'
  '127\.0\.0\.1:[0-9]'
)

violations=0
while IFS= read -r -d '' f; do
  case "$f" in
    ./.git/*|./.github/*) continue ;;
  esac
  case "$f" in
    *.md|*.json|*.yaml|*.yml|*.sh|*.txt|*.py|*.toml) ;;
    *) continue ;;
  esac
  for p in "${PATTERNS[@]}"; do
    while IFS= read -r line; do
      ln="${line%%:*}"
      body="${line#*:}"
      case "$body" in
        *'path-guard:ignore'*) continue ;;
      esac
      echo "违规  $f:$ln  匹配 $p"
      echo "      $body"
      violations=$((violations + 1))
    done < <(grep -nE "$p" "$f" 2>/dev/null || true)
  done
done < <(find . -type f -print0)

echo "---"
if [ "$violations" -gt 0 ]; then
  echo "失败：发现 $violations 处绝对路径或设备专属地址。"
  echo "处理：改用相对项目根目录的路径；确属规则示例的，在该行加 path-guard:ignore。"
  exit 1
fi
echo "通过：未发现绝对路径或设备专属地址。"
exit 0