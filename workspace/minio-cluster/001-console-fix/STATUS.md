# 001-console-fix 修复 minio-1 web-console（9001）访问异常

goal: minio-1 的 web-console（公网 192.144.229.116:9001）访问异常（一直转圈+报错），minio-2 正常（9000/9003 均可公网访问），修复至两节点一致可用。
branch: -（远程部署目录，无本地 git；如需改文件先确认）

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| ops | DOING | claude-code:ops | 2026-12-08 | 方案v2已尝试并回滚（IP拓扑会破坏format.json）；集群已恢复 | 评估治本方案（联系运营商/云厂商） |

blockers: MinIO 拓扑必须用主机名（与 erasure 布局绑定）；劫持设备掐 SNI=主机名，需从网络层/运营商侧解决
