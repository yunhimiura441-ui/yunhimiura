# GitHub 账号切换指南

> 生成日期：2026-08-27　｜　归档位置：`Documents/FDE/notes/`
> 场景：Claude Code on the web 会话连接的 GitHub 账号为 `yunhimiura441-ui`（仓库 `yunhimiura441-ui/yunhimiura`），需要换成其他账号。

---

## 一、更换 Claude Code 网页版连接的 GitHub 账号

1. **先在浏览器里切到目标 GitHub 账号**——最关键的一步。授权页默认授权给「浏览器当前登录的账号」，不先切号的话重新授权仍是原账号。到 github.com 退出登录，再用新账号登录。
2. **断开旧连接**：claude.ai → Settings（设置）→ Connectors（连接器）→ GitHub → Disconnect。
3. **强制重新授权**：打开
   `https://claude.ai/customize/connectors?auth_start=github&auth_start_force=1`
   参数 `auth_start_force=1` 会跳过「已连接」缓存，强制走完整授权流程。
4. 在 GitHub 授权页选择新账号／组织，安装 Claude 的 GitHub App，勾选要开放的仓库（All repositories 或指定若干）。
5. **回 Claude 新建会话**。已有会话的仓库范围是启动时快照的，换账号后不会自动刷新，必须开新会话才能看到新账号的仓库。

### 组织仓库的额外一步

目标若是**组织仓库**，除个人授权外，还需组织 owner 在
`https://claude.ai/admin-settings/claude-tag` 给对应仓库放行，否则持续提示无权限。

---

## 二、更换本机 git 的提交身份／推送账号

```bash
# 提交署名（去掉 --global 则只改当前仓库）
git config --global user.name "新用户名"
git config --global user.email "新邮箱@example.com"

# gh CLI
gh auth logout          # 退出旧账号
gh auth login           # 登录新账号
gh auth switch          # 在多个已登录账号间切换

# HTTPS 推送时凭据缓存仍是旧账号（macOS）
# 打开「钥匙串访问」搜索 github.com，删除旧条目，下次推送会重新提示登录

# 使用 SSH 时，改 remote 指向对应的 key
git remote set-url origin git@github.com:新账号/仓库名.git
```

---

## 三、排查清单

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| 重新授权后还是旧账号 | 浏览器仍登录旧账号 | 先在 github.com 退出并切号，再走 `auth_start_force=1` |
| 新会话看不到新仓库 | 沿用了旧会话 | 必须新建会话，仓库范围在会话启动时快照 |
| 组织仓库 403／不可见 | 组织未放行 | owner 在 `claude.ai/admin-settings/claude-tag` 授权 |
| 本机 push 报 403 | 钥匙串旧凭据 | 删除钥匙串 github.com 条目后重新登录 |
| 提交署名还是旧的 | 仓库级 config 覆盖了全局 | `git config --local --list` 检查并改仓库级配置 |
