# fde-sync —— FDE 产出同步仓库

云端 Claude Code 会话的产出与长期记忆，通过这个 private 仓库同步到本机 `~/Documents/FDE/_cloud/`。

## 为什么需要它

云端会话跑在临时容器里，碰不到你的 Mac，iCloud／AirDrop 都用不了。
**push → 本机 pull** 是唯一可行的传输通道，容器回收后未推送的文件全部丢失。

## 落点设计

```
~/Documents/FDE/                  ← 你的产出总目录（git 完全看不到）
├── ppt_build_*/                  历史 PPT 工程
├── eco_partnerships_*/           生态渠道资产
└── _cloud/                       ← 本仓库的 clone，只装云端产出
    ├── CLAUDE.md                 长期记忆（canonical）
    ├── README.md                 本文件
    └── notes/                    零散产出：指南、纪要、调研笔记
```

**为什么不直接把 git 挂在 `~/Documents/FDE/` 根上**：会话里习惯用 `git add -A` 提交，
挂在根上会把所有历史项目、客户材料、`node_modules` 一次性 stage 并推送。
隔离到 `_cloud/` 子目录后，git 工作区里只有云端产出，物理上杜绝误推。

## 本机一次性设置

```bash
mkdir -p ~/Documents/FDE
git clone https://github.com/yunhimiura441-ui/fde-sync.git ~/Documents/FDE/_cloud
```

## 日常取件

```bash
cd ~/Documents/FDE/_cloud && git pull
```

拉下来后，按需把项目目录挪到 `~/Documents/FDE/` 对应位置；`CLAUDE.md` 留在 `_cloud/` 里作为
canonical 长期记忆，不要复制多份。

## 安全边界

- 仓库必须保持 **private**。
- 客户真实数据、合同／财务信息、授权未明确的案例素材**不进这个仓库**（见 `CLAUDE.md` 第五节）。
- 飞书 token、base／wiki token、账号密码一律不写入。
