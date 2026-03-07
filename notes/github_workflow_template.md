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
git remote add upstream <official-upstream-url>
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
