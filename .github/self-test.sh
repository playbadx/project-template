#!/usr/bin/env bash
# 路径守卫自测：正常 / 违规 / 误报 / 豁免 / 项目模式 / 重复执行 / 用法错误
# 在临时副本中执行，不污染仓库本体。
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

# 只复制模板内容，不复制 .git（避免大仓库拖慢测试）
mkdir -p "$WORK/t"
(cd "$REPO_ROOT" && tar -c --exclude='./.git' .) | (cd "$WORK/t" && tar -x)
cd "$WORK/t" || exit 2

PASS=0; FAIL=0
ok()  { PASS=$((PASS+1)); printf 'PASS  %s\n' "$1"; }
bad() { FAIL=$((FAIL+1)); printf 'FAIL  %s\n' "$1"; }
sec() { printf '\n== %s ==\n' "$1"; }

guard() { bash .github/check-paths.sh "$@" >/dev/null 2>&1; echo $?; }

git init -q . && git add -A

sec "正常"
[ "$(guard)" = "0" ] && ok "干净模板退出 0" || bad "干净模板未通过"

sec "违规拦截"
mkdir -p __t
check_violation() {
  local name="$1" content="$2"
  printf '%s\n' "$content" > "__t/$name.md"
  if [ "$(guard)" = "1" ]; then ok "$name 被拦"; else bad "$name 未拦"; fi
  rm -f "__t/$name.md"
}
check_violation unix_user   'p = /Users/alice/project'
check_violation win_drive   'w = C:\\Users\\bob\\file'
check_violation unc_path    'u = \\\\server\\share\\doc'
check_violation file_url    'f = file:///etc/passwd'
check_violation net_192     'ip = 192.168.20.176'
check_violation net_10      'ip = 10.1.2.3'
check_violation net_172     'ip = 172.20.5.5'
check_violation net_cgnat   'ip = 100.64.12.34'
check_violation net_ts_dns  'h = mybox.ts.net'
check_violation net_private 'h = nas.local'
check_violation cred_pat    "k = ghp_$(printf 'a%.0s' {1..36})"
check_violation cred_key    '-----BEGIN RSA PRIVATE KEY-----'
rmdir __t 2>/dev/null

sec "误报（通用系统路径不应拦）"
mkdir -p __ok
printf 'uses /usr/bin/env and /tmp\n' > __ok/a.md
printf 'see /bin/sh and /etc/hosts\n' > __ok/b.md
printf '100.0.0.0/8 is not CGNAT; only 100.64-127\n' > __ok/c.md
printf 'version 1.2.3.4 is not an ip with port\n' > __ok/d.md
[ "$(guard)" = "0" ] && ok "通用系统路径不误报" || bad "出现误报"
rm -rf __ok

sec "豁免"
mkdir -p __ex
printf 'example /Users/someone/x path-guard:ignore\n' > __ex/a.md
[ "$(guard)" = "0" ] && ok "行内豁免生效" || bad "行内豁免失效"

printf 'p = /Users/someone/y\n' > __ex/b.md
printf '__ex/b.md\n' >> .path-guard-ignore
[ "$(guard)" = "0" ] && ok "文件级豁免生效" || bad "文件级豁免失效"
rm -rf __ex

sec "项目模式"
# 注意：docs/07-deployment/configs 是模板原有目录，只删测试文件不删目录
mkdir -p docs/07-deployment/configs
printf 'host_path: /Users/deployer/app\nip: 192.168.1.5\n' > docs/07-deployment/configs/env.md
[ "$(guard --project)" = "0" ] && ok "部署配置放行" || bad "部署配置被拦"

printf "token = ghp_%s\n" "$(printf 'b%.0s' {1..36})" > docs/07-deployment/configs/secret.md
[ "$(guard --project)" = "1" ] && ok "凭据仍被拦" || bad "凭据被放行"
rm -f docs/07-deployment/configs/env.md docs/07-deployment/configs/secret.md

sec "重复执行"
a=$(guard); b=$(guard)
[ "$a" = "$b" ] && ok "结果一致 ($a)" || bad "结果不一致 ($a/$b)"

sec "用法错误"
[ "$(bash .github/check-paths.sh --bogus >/dev/null 2>&1; echo $?)" = "2" ] \
  && ok "未知参数退出 2" || bad "未知参数未报错"

printf '\n===== %s 通过 / %s 失败 =====\n' "$PASS" "$FAIL"
[ "$FAIL" = "0" ]