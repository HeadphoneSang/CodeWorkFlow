# 007-redisauthutil-javadoc RedisAuthUtil 方法详细注释补全
goal: 给 auth-module 的 RedisAuthUtil（validLockTTL / validLogoutOrExpire）补全详细 Javadoc：职责、判定规则、Lua 脚本行为、异常消息协议（account_locked:N / token_invalidated 透传客户端）。注释-only，不改任何代码行为
branch: feature/auth-module/doubleToken   # 按用户指示直接在其当前分支提交，不另建分支（偏离 §6.0，用户明示）

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| backend | DONE | claude-code:backend | 2026-11-17 17:49 | 用户 Code Review 通过（2026-11-17 17:53），需求完成 | - |

blockers: -
