#!/bin/bash
# FDE 同步：定时从 fde-sync 拉取云端产出到 ~/Documents/FDE/_cloud/
# 由 launchd（com.yunhimiura.fde-sync）每 5 分钟调用一次。
set -uo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"
REPO="$HOME/Documents/FDE/_cloud"
ts() { date '+%F %T'; }

[ -d "$REPO/.git" ] || { echo "$(ts) 跳过：仓库不存在 $REPO"; exit 0; }
cd "$REPO" || exit 0

before=$(git rev-parse HEAD 2>/dev/null) || { echo "$(ts) 跳过：无法读取 HEAD"; exit 0; }

if ! git fetch --quiet origin 2>/dev/null; then
    echo "$(ts) fetch 失败（离线或认证问题），下次再试"
    exit 0
fi

if ! git pull --ff-only --quiet 2>/dev/null; then
    echo "$(ts) pull 失败：本地有未提交改动或分叉，需要手动处理"
    osascript -e 'display notification "本地有冲突，需手动处理" with title "FDE 同步"' 2>/dev/null
    exit 0
fi

after=$(git rev-parse HEAD)
if [ "$before" != "$after" ]; then
    n=$(git rev-list --count "$before..$after")
    files=$(git -c core.quotepath=false diff --name-only "$before" "$after" | head -5 | tr '\n' ' ')
    echo "$(ts) 拉取 $n 个提交：$files"
    osascript -e "display notification \"$n 个新提交：$files\" with title \"FDE 同步\"" 2>/dev/null
fi
