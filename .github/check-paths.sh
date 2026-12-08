#!/usr/bin/env bash
# 路径守卫：检查通用模板与通用规范中的设备专属路径与真实网络地址。
# 规则正文见 docs/rules/storage-rules.md「路径与环境适配」。
#
# 用法：
#   bash .github/check-paths.sh              # 模板严格模式（默认）
#   bash .github/check-paths.sh --project .  # 实例化项目模式
#
# 模式差异：
#   template  覆盖全部 Git 已跟踪文件，不因目录位置豁免。
#   project   允许业务与部署配置中的真实路径与内网地址；凭据类命中仍拦截。
#
# 退出码：0 通过 / 1 发现违规 / 2 用法或环境错误
set -uo pipefail

MODE="template"
ROOT="."
while [ $# -gt 0 ]; do
  case "$1" in
    --project) MODE="project" ;;
    -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
    *)
      if [ "$ROOT" = "." ]; then ROOT="$1"; else
        echo "未知参数: $1" >&2; exit 2
      fi ;;
  esac
  shift
done

cd "$ROOT" || { echo "无法进入扫描根目录: $ROOT" >&2; exit 2; }

PATTERN_FILE=$(mktemp) || exit 2
MAPFILE=$(mktemp) || exit 2
trap 'rm -f "$PATTERN_FILE" "$MAPFILE"' EXIT

# 每行：正则<TAB>说明<TAB>类别(path|net|cred)
cat > "$PATTERN_FILE" <<'EOF'
/Users/[A-Za-z0-9._-]+	Unix 用户目录	path
/home/[A-Za-z0-9._-]+	Unix 用户目录	path
/Volumes/	外置卷挂载点	path
/vol[0-9]+/	NAS 卷路径	path
/opt/data/	服务数据目录	path
/mnt/[A-Za-z0-9._-]+	挂载点	path
/media/[A-Za-z0-9._-]+	挂载点	path
~/	用户目录展开	path
[A-Za-z]:\\	Windows 盘符路径	path
\\\\[A-Za-z0-9._-]+	UNC 网络路径	path
file://[^ )"'\'']+	file:// 链接	path
192\.168\.[0-9]{1,3}\.[0-9]{1,3}	私有 IPv4 192.168.0.0/16	net
10\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}	私有 IPv4 10.0.0.0/8	net
172\.(1[6-9]|2[0-9]|3[01])\.[0-9]{1,3}\.[0-9]{1,3}	私有 IPv4 172.16.0.0/12	net
100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])\.[0-9]{1,3}\.[0-9]{1,3}	CGNAT 或 Tailscale 100.64.0.0/10	net
169\.254\.[0-9]{1,3}\.[0-9]{1,3}	链路本地地址	net
[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}:[0-9]{2,5}	带端口的 IPv4	net
[A-Za-z0-9.-]+\.ts\.net	Tailscale MagicDNS	net
[A-Za-z0-9.-]+\.(local|lan|home|internal)([:/ \t]|$)	私有域名	net
BEGIN [A-Z ]*PRIVATE KEY	私钥内容	cred
gho_[A-Za-z0-9]{30,}	GitHub OAuth Token	cred
ghp_[A-Za-z0-9]{30,}	GitHub PAT	cred
sk-[A-Za-z0-9]{32,}	OpenAI 风格密钥	cred
AKIA[A-Z0-9]{16}	AWS Access Key	cred
xox[baprs]-[A-Za-z0-9-]{10,}	Slack Token	cred
EOF

if [ "$MODE" = "template" ]; then
  # 优先扫已跟踪文件；同时纳入未跟踪的文本文件，避免新建文件漏检
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    { git ls-files -z; git ls-files -z --others --exclude-standard; } > "$MAPFILE" 2>/dev/null
  fi
  if [ ! -s "$MAPFILE" ]; then
    echo "错误：模板模式需要 Git 仓库且存在文件。" >&2
    exit 2
  fi
else
  find . -type f \
    -not -path './.git/*' -not -path './node_modules/*' \
    -not -path './.venv/*' -not -path '*/__pycache__/*' \
    -not -path './.cache/*' -not -path '*/dist/*' \
    -not -path './run/*/*' -print0 > "$MAPFILE"
fi

violations=0
scanned=0
while IFS= read -r -d '' f; do
  [ -f "$f" ] || continue
  # 统一为相对根目录、无 ./ 前缀的形式，保证豁免匹配一致
  rel="${f#./}"
  case "$rel" in
    *.md|*.json|*.yaml|*.yml|*.sh|*.txt|*.py|*.toml|*.ini|*.cfg|*.conf|*.env*|*.js|*.ts|*.html|*.css) ;;
    *) continue ;;
  esac
  scanned=$((scanned + 1))

  # 文件级豁免：两种模式都生效
  if [ -f .path-guard-ignore ] && grep -qxF "$rel" .path-guard-ignore 2>/dev/null; then
    continue
  fi

  while IFS=$'\t' read -r pat desc cat; do
    [ -z "$pat" ] && continue

    if [ "$MODE" = "project" ]; then
      case "$cat" in
        path)
          case "$rel" in
            docs/07-deployment/*|archive/*|docs/10-iterations/*|docs/reports/*|memory/*) continue ;;
          esac ;;
        net)
          case "$rel" in
            docs/07-deployment/*) continue ;;
          esac ;;
      esac
    fi

    while IFS= read -r hit; do
      [ -z "$hit" ] && continue
      ln="${hit%%:*}"
      body="${hit#*:}"
      case "$body" in
        *'path-guard:ignore'*) continue ;;
      esac
      printf '违规  %s:%s  [%s] %s\n' "$rel" "$ln" "$cat" "$desc"
      printf '      %s\n' "$body"
      violations=$((violations + 1))
    done < <(grep -nE -- "$pat" "$rel" 2>/dev/null || true)
  done < "$PATTERN_FILE"
done < "$MAPFILE"

echo "---"
printf '模式: %s  扫描文件: %s  违规: %s\n' "$MODE" "$scanned" "$violations"
if [ "$violations" -gt 0 ]; then
  echo "处理：通用规范改用相对路径或占位符；规则示例在该行加 path-guard:ignore；"
  echo "      项目业务配置用 --project 模式；整文件豁免写入 .path-guard-ignore。"
  exit 1
fi
echo "通过：未发现设备专属路径或真实网络地址。"
exit 0