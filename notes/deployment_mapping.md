# JiuwenClaw 部署映射

## 当前线上运行位置

- 虚拟环境：`/root/jiuwenclaw`
- 当前实际包目录：`/root/jiuwenclaw/lib/python3.11/site-packages/jiuwenclaw`
- 容器运行入口：`container-jiuwenclaw.service`
- 容器内实际镜像：`localhost/jiuwenclaw:2026-03-07`

## 本地源码追踪仓

- 源码追踪仓：`/root/src/jiuwenclaw-live`

## 同步方向

- 从线上代码抓回仓库：`scripts/capture_from_live_site_packages.sh`
- 从仓库同步到线上包目录：`scripts/sync_to_live_site_packages.sh`

## 注意

- 当前这是“本地镜像源码仓”，用于补丁追踪、回退、升级前对比、issue/PR 准备。
- 后续更理想的方案是：从真正上游源码仓构建，而不是继续直接维护 site-packages 产物。


## 官方上游仓库

- 官方源码：`https://github.com/openJiuwen-ai/jiuwenclaw`
- 本地 upstream remote：`https://github.com/openJiuwen-ai/jiuwenclaw.git`
- 当前探测到的上游 `main` HEAD：`513645f2216658633cd37f3478ee44ea7f4b20f5`


## 当前 GitHub fork

- GitHub fork：`https://github.com/guass9/jiuwenclaw`
- origin remote：`git@github.com:guass9/jiuwenclaw.git`
- 当前用于保存本机运行代码镜像的远端分支：`mirror/site-packages-0.1.2`
