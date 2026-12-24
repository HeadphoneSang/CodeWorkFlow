# 009-flutter-double-token Flutter 前端适配双 token 鉴权（无感刷新）
goal: Flutter 前端适配后端新鉴权流程：login 返回双 token（短期 access / 长期 refresh）+ sessionId 并本地保存；后续请求用 access token 鉴权；access 过期后用 refresh token 自动刷新，用户无感
branch: feature/009-flutter-double-token（前端仓 D:\pro\note_project\note_for_android）

## 角色状态（每个智能体只改自己那一行）
| 角色 | 状态 | owner | claimed_at | 当前步骤 | 下一步 |
|---|---|---|---|---|---|
| frontend | DONE | claude-code:frontend | 2026-11-22 20:45 | 四轮 Review 完成，测试 20 绿 + analyze 干净，用户确认通过 | - |

blockers: -
