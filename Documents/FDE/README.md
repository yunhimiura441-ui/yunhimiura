# Documents/FDE —— 产出归集目录

> 规则来源：`CLAUDE.md` 第九节「产出文件存放规范（永久记忆）」，2026-08-27 用户确认。

## 这个目录是什么

所有会话生成的文件统一收进这里，作为长期可检索的产出库。本机对应路径是 `~/Documents/FDE/`；
本仓库内的 `Documents/FDE/` 是**云端会话（Claude Code on the web ／ 远程容器）的镜像目录**——
远程容器没有本机 `~/Documents`，产出先落在这里并 commit + push，容器回收后才不会丢，回到本机再同步。

## 目录约定

```
Documents/FDE/
├── README.md                 本文件：规范说明
├── notes/                    无明确项目归属的零散产出（指南、纪要、调研笔记）
├── ppt_build_<项目名>/       PPT 工程（pptxgenjs + LibreOffice 渲染 QA）
├── eco_partnerships_<资产名>/ 生态渠道相关资产（站点、报告、deck）
└── <项目名>/
    └── _tmp/                 临时／中间文件，任务结束即清理
```

## 硬性规则

1. **不散落**：不写桌面、下载目录、`/tmp`、仓库根目录。
2. **不覆盖 canonical**：新版本另起文件名或版本号子目录，绝不覆盖 canonical 版本与用户手工修改版。
3. **云端必须 push**：远程容器内未推送的文件在容器回收后全部丢失。
4. **交付件收口**：QA 渲染产物（PDF／JPG／截图）可以留在项目目录内，对外只交付最终产物（PPT 只给 `.pptx`）。
