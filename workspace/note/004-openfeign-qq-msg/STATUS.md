# 004-openfeign-qq-msg OpenFeign 远程调用发送 QQ 消息 Service
goal: 用 OpenFeign 实现远程调用外部 QQ 消息接口的 Service：入参 userId（QQ号）与消息内容，Token 作为 application 配置项（不硬编码）
branch: feature/deploy/rpcqqmsg   # 用户指定沿用其现有分支，不经 main 新建 feature/004-*

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| backend | REVIEW | claude-code:backend | 2026-11-08 18:50 | 实现完成（079f0a5）：QqMessageClient+QqMessageService+Bearer拦截器+配置，单测 10 绿 | 等待用户 Code Review |

blockers: -
