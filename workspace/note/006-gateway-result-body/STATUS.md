# 006-gateway-result-body 网关鉴权响应统一为 Result JSON
goal: GlobalJwtFilter 的错误出口不再手拼 JSON / 裸 setComplete：封装 writeResult(exchange, Result<?>) 用 Jackson 序列化统一返回（dto-module 的 Result）；顺带修复账号锁定文案被自身 catch(Exception) 吞掉不可达的问题
branch: feature/006-gateway-result-body   # 按用户指示从其当前分支 feature/auth-module/doubleToken（HEAD a3b2852）开出，非 main

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| backend | DONE | claude-code:backend | 2026-11-17 16:07 | 用户 Code Review 通过（2026-11-17 16:48），需求完成 | - |

blockers: -
