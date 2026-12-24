# 002-interconnect-fix 修复双节点 MinIO 集群互访失败
goal: 两个节点（minio-1 / minio-2）能互相访问到对方（集群内部互访），集群健康、无间歇断连。
branch: -（远程部署目录，无本地 git；如需改文件先确认）

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| ops | DOING | claude-code:ops | 2026-12-09 | 占位登记，待上机排查 | 排查两节点互访失败的具体表现 |

blockers: -
