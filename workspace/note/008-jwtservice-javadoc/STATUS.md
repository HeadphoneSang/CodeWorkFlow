# 008-jwtservice-javadoc JwtService 方法详细注释补全
goal: 给 auth-common 的 JwtService 全部方法（含构造器与 private getClaims）补全详细 Javadoc：职责、@param、@return、@throws 及异常消息协议（token error / expired_need_refresh / invalid_token 透传客户端）。注释-only，不改任何代码行为
branch: feature/auth-module/doubleToken   # 按用户指示直接在其当前分支提交，不另建分支（偏离 §6.0，用户明示，与 007 同款）

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| backend | DONE | claude-code:backend | 2026-11-18 10:12 | 用户 Code Review 通过，需求完成 | - |

blockers: -
