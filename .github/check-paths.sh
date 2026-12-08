#!/usr/bin/env bash
# 路径守卫：检查通用模板与通用规范中的绝对路径与设备专属地址。
# 规则正文见 docs/rules/storage-rules.md「路径与环境适配」。
#
# 用法：
#   bash .github/check-paths.sh [扫描根目录]     # 模板仓库用（严格）
#   bash .github/check-paths.sh --project [根]   # 实例化项目用（宽松，允许业务与部署配置）
#
# 场景划分（对应 storage-rules 的三类场景）：
#   模板模式   只查通用规范与文档，禁止真实设备路径。
#   项目模式   额外跳过部署配置、历史记录、原始资料——这些允许保留真实路径。
set -uo pipefail

MODE="template"
if [ "${1:-}" = "--project" ]; then
  MODE="project"; shift
fi
ROOT="${1:-.}"
cd "$ROOT" || { echo "无法进入扫描根目录: $ROOT" >&2; exit 2; }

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

# 默认排除：版本库、CI 自身、运行区、依赖、缓存、外部原始资料
is_excluded() {
  local f="$1"
  case "$f" in
    ./.git/*|./.github/*) return 0 ;;
    ./run/*) return 0 ;;
    ./ref/*) return 0 ;;
    ./node_modules/*|*/.venv/*|./.venv/*|*/__pycache__/*) return 0 ;;
    */.cache/*|./.cache/*|*/dist/*|*/build/*) return 0 ;;
  esac
  # 项目模式：部署配置、历史记录、原始资料允许真实路径
  if [ "$MODE" = "project" ]; then
    case "$f" in
      ./docs/07-deployment/configs/*|./docs/07-deployment/*) return 0 ;;
      ./archive/*|./memory/*) return 0 ;;
      ./docs/10-iterations/*|./docs/reports/*) return 0 ;;
    esac
  fi
  return 1
}

violations=0
while IFS= read -r -d '' f; do
  is_excluded "$f" && continue
  case "$f" in
    *.md|*.json|*.yaml|*.yml|*.sh|*.txt|*.py|*.toml) ;;
    *) continue ;;
  esac
  # 支持 .path-guard-ignore 列出的路径模式（项目自定义豁免）
  if [ -f .path-guard-ignore ] && grep -qxF "./${f#./}" .path-guard-ignore 2>/dev/null; then
    continue
  fi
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
  echo "失败：发现 ${violations} 处绝对路径或设备专属地址。模式：${MODE}"
  echo "处理：通用规范与模板改用相对路径；规则示例在该行加 path-guard:ignore；"
  echo "      项目业务配置请用 --project 模式或写入 .path-guard-ignore。"
  exit 1
fi
echo "通过：未发现绝对路径或设备专属地址。模式：${MODE}"
exit 0