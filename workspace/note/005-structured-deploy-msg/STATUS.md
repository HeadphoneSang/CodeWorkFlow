# 005-structured-deploy-msg 部署结果 QQ 通知结构化
goal: DeployController.deploy 发送的 QQ 消息从纯文本（"部署成功："+output）改为结构化部署报告：状态/任务ID/提交/耗时/退出码/脚本输出尾部，一条消息看清本次部署全貌
branch: feature/deploy/rpcqqmsg   # 沿用用户现有分支（004 起用户指定，本次同分支连续需求）

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| backend | DONE | claude-code:backend | 2026-11-08 21:01 | 用户 Review 通过（2026-11-08），需求完成 | - |

blockers: -
