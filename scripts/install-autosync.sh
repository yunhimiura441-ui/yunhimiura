#!/bin/bash
# 安装 FDE 自动同步：注册 launchd 定时任务，每 5 分钟 pull 一次。
# 用法： bash ~/Documents/FDE/_cloud/scripts/install-autosync.sh
set -euo pipefail

LABEL="com.yunhimiura.fde-sync"
REPO="$HOME/Documents/FDE/_cloud"
SCRIPT="$REPO/scripts/fde-sync-pull.sh"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
LOG="$HOME/Library/Logs/fde-sync.log"
UID_NUM="$(id -u)"

if [ ! -d "$REPO/.git" ]; then
    echo "✗ 仓库不存在：$REPO"
    echo "  先执行： git clone git@github.com:yunhimiura441-ui/fde-sync.git \"$REPO\""
    exit 1
fi
if [ ! -f "$SCRIPT" ]; then
    echo "✗ 找不到同步脚本：$SCRIPT"
    exit 1
fi
chmod +x "$SCRIPT"

mkdir -p "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"

cat > "$PLIST" <<PLISTEOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>$SCRIPT</string>
    </array>
    <key>StartInterval</key>
    <integer>300</integer>
    <key>RunAtLoad</key>
    <true/>
    <key>StandardOutPath</key>
    <string>$LOG</string>
    <key>StandardErrorPath</key>
    <string>$LOG</string>
</dict>
</plist>
PLISTEOF

launchctl bootout "gui/$UID_NUM/$LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$UID_NUM" "$PLIST"
launchctl kickstart -k "gui/$UID_NUM/$LABEL"

echo "✓ 已安装并启动：$LABEL"
echo "  同步间隔：每 300 秒（5 分钟）"
echo "  日志文件：$LOG"
echo ""
echo "常用命令："
echo "  立即同步一次： launchctl kickstart -k gui/$UID_NUM/$LABEL"
echo "  查看日志：     tail -f $LOG"
echo "  暂停：         launchctl bootout gui/$UID_NUM/$LABEL"
echo "  彻底卸载：     launchctl bootout gui/$UID_NUM/$LABEL && rm $PLIST"
