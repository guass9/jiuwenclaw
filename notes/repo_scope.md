# 仓库范围说明

这个仓库只用于追踪：

- `jiuwenclaw` 运行代码
- 包元数据
- 部署映射文档
- 补丁导出与同步脚本

明确不纳入版本管理的运行态内容：

- `jiuwenclaw/workspace/session/`
- `jiuwenclaw/workspace/agent/memory/`
- `jiuwenclaw/workspace/agent/SOUL.md`
- `jiuwenclaw/workspace/skills_state.json`
- `jiuwenclaw/workspace/agent-data.json`

原因：这些文件属于用户数据、记忆、会话态或运行态输出，不适合作为补丁仓的一部分。
