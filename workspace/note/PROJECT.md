# note
real_dir: D:\pro\note_project\noteback
frontend_dir: D:\pro\note_project\note_for_android
desc: 微服务笔记系统（Spring Boot 3.3.4 + Spring Cloud Alibaba，模块：gateway/note/userInfo/dto/auth）

## 需求进度
| 需求ID | 标题 | 状态 | 分支 | 当前焦点 | 更新 |
|---|---|---|---|---|---|
| 001-split-auth | 登录/注册相关从 note-module 拆分至 auth-module | DONE | feature/auth（已合入 main 207caaa，分支已删） | - | 2026-10-30 |
| 002-gateway-cors | 网关统一处理跨域（单一权威 CORS） | DONE | feature/002-gateway-cors（已合入 main 207caaa，分支已删） | - | 2026-10-30 |
| 003-deploy-webhook | deploy-module 部署 webhook（Bearer 鉴权触发本地脚本） | DONE | feature/003-deploy-webhook（已合入 main，仅远端留存） | - | 2026-11-17 |
| 004-openfeign-qq-msg | OpenFeign 远程调用外部接口发送 QQ 消息的 Service | DONE | feature/deploy/rpcqqmsg | 用户 Review 通过（40ce04e 自行接好 controller） | 2026-11-08 |
| 005-structured-deploy-msg | 部署结果 QQ 通知改为结构化部署报告 | DONE | feature/deploy/rpcqqmsg | 用户 Review 通过（0d26384） | 2026-11-08 |
| 006-gateway-result-body | 网关鉴权响应统一为 Result JSON（writeResult 封装） | DONE | feature/006-gateway-result-body（自 feature/auth-module/doubleToken 开出，未合 main） | - | 2026-11-17 |
| 007-redisauthutil-javadoc | RedisAuthUtil 方法详细注释补全 | DONE | feature/auth-module/doubleToken（按用户指示用其当前分支，不另建） | - | 2026-11-17 |
| 008-jwtservice-javadoc | JwtService 方法详细注释补全 | DONE | feature/auth-module/doubleToken（按用户指示用其当前分支，不另建） | - | 2026-11-18 |
| 009-flutter-double-token | Flutter 前端适配双 token 鉴权（access/refresh/sessionId，无感刷新） | DONE | feature/009-flutter-double-token（前端仓，已合前端 main dd1964d/PR #1） | 四轮 Review 通过，20 例单测全绿（eca6865） | 2026-12-03 |
| 010-profile-page | 实现「我的」页面（简单前端效果） | DONE | feature/010-profile-page（前端仓，含用户追加 c5376a1，未合 main） | Review 通过，5 例单测全绿（e5d26e4） | 2026-12-04 |

current_focus: -（待新需求；010 分支未合前端 main 由用户决定，006 分支未合后端 main 由用户决定）
