# JiuwenClaw Live Source Mirror

这个仓库用于追踪当前本机线上运行的 `jiuwenclaw` 代码版本，目标是解决：

- 本地补丁可追踪
- 版本升级可对比
- 问题回退可落地
- 提 issue / PR 时可给出明确补丁历史

## 当前来源

当前代码来自：

- `/root/jiuwenclaw/lib/python3.11/site-packages/jiuwenclaw`
- `/root/jiuwenclaw/lib/python3.11/site-packages/jiuwenclaw-0.1.2.dist-info`

## 日常流程

### 1. 从线上抓回当前代码

```bash
cd /root/src/jiuwenclaw-live
bash scripts/capture_from_live_site_packages.sh
```

### 2. 修改并提交补丁

```bash
cd /root/src/jiuwenclaw-live
git status
git diff
```

### 3. 同步到线上包目录

```bash
cd /root/src/jiuwenclaw-live
bash scripts/sync_to_live_site_packages.sh
systemctl restart container-jiuwenclaw.service
```

### 4. 导出 patch 文件

```bash
cd /root/src/jiuwenclaw-live
bash scripts/export_patch.sh
```

## 推荐分支策略

- `main`：当前线上可对齐版本
- `feature/xiaoyi-streaming-fix`：小艺流式修复
- `feature/light-chat-mode`：轻量聊天模式
- `ops/deploy-notes`：部署说明和非代码文档

## 下一步推荐

1. 增加真实上游 remote
2. 建立 fork 仓库
3. 用源码构建替代直接维护 site-packages

## 仓库边界

- 这个仓库默认不追踪运行态会话和记忆数据
- 运行态数据仍以 `/srv/apps/jiuwenclaw/data/` 和运行目录为准
- 如果需要问题复盘，单独备份数据，不要直接提交到源码仓

## 官方上游

- 仓库地址：`https://github.com/openJiuwen-ai/jiuwenclaw`
- 本地 remote 名称：`upstream`
- 当前探测到的上游 `main` HEAD：`513645f2216658633cd37f3478ee44ea7f4b20f5`

查看远端：

```bash
git -C /root/src/jiuwenclaw-live remote -v
git -C /root/src/jiuwenclaw-live ls-remote --symref upstream HEAD
```

## 远端现状

- `origin`：`git@github.com:guass9/jiuwenclaw.git`
- `upstream`：`https://github.com/openJiuwen-ai/jiuwenclaw.git`
- 远端维护分支：
  - `mirror/site-packages-0.1.2`
  - `deploy/production`
  - `ops/source-mirror`
- 远端标签：
  - `live-capture-2026-03-07`
  - `live-source-clean-2026-03-07`
