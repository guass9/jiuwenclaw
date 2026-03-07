# GitHub / 上游联动模板

## 目标

把当前本地源码追踪仓继续升级为：

- `origin`：你自己的 GitHub fork
- `upstream`：官方上游仓库（待确认真实仓库地址）

## 推荐分支

- `main`：当前本机已验证版本
- `deploy/production`：当前生产部署对应提交
- `feature/xiaoyi-streaming-fix`：小艺流式修复
- `feature/light-chat-mode`：轻量聊天模式
- `bugfix/...`：单个问题修复

## 推荐操作

### 1. 添加你自己的 GitHub 仓库

```bash
git remote add origin <your-github-fork-url>
```

### 2. 添加官方上游仓库

```bash
git remote add upstream https://github.com/openJiuwen-ai/jiuwenclaw.git
```

### 3. 查看远端

```bash
git remote -v
```

### 4. 同步上游

```bash
git fetch upstream
git checkout main
git rebase upstream/main
```

### 5. 做本地补丁分支

```bash
git checkout -b feature/xiaoyi-streaming-fix
```

### 6. 导出 patch

```bash
bash scripts/export_patch.sh
```

## 当前现状

- 这个仓库已经能承担“本地补丁追踪 / 回退 / 对比”职责
- 还没有绑定远端
- 真正绑定远端前，先确认 `jiuwenclaw` 官方上游地址

## 已确认的上游信息

- 官方仓库：`https://github.com/openJiuwen-ai/jiuwenclaw`
- 默认分支：`main`
- 当前上游 `main` HEAD：`513645f2216658633cd37f3478ee44ea7f4b20f5`
- 当前上游 `develop`：`b50a883381cd30e9e54eca3fec6573ef99ca973b`
- 已看到标签：`0.1.0` (`6c0f8441822a1d2c4b71efefebc78efbc1634ee2`)

## 当前已配置远端

- `origin`: `git@github.com:guass9/jiuwenclaw.git`
- `upstream`: `https://github.com/openJiuwen-ai/jiuwenclaw.git`

## 当前已推送的维护分支

- `mirror/site-packages-0.1.2`
- `deploy/production`
- `ops/source-mirror`
