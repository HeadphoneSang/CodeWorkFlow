# 003-deploy-webhook deploy-module 部署 webhook 接口
goal: deploy-module 提供 POST webhook 接口：校验 Authorization: Bearer <DEPLOY_WEBHOOK_TOKEN> 与 body {"action":"deploy"}，通过后在服务器本地执行部署脚本（脚本具体内容本需求仅占位，后续补充）
branch: feature/003-deploy-webhook

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| backend | DONE | claude-code:backend | 2026-11-05 11:59 | 用户定夺置 DONE：代码已随 feature/deploy/rpcqqmsg 重构合入 main | - |

blockers: -
