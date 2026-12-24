# 自动刷新拦截器与"凭证放 query 参数"的老接口天然冲突
trigger: 给 HTTP 客户端加"401 自动刷新 + 重发原请求"拦截器，而项目里存在把 token 放 **query 参数**（或 body）里的老式校验接口（如 /token/validate?token=xxx）时
scope: 通用（Dio/axios/OkHttp 等任何拦截器重发机制）

## 错误表现
App 启动恢复登录调 `validate?token=旧access` → 网关/服务端 401 过期 → 拦截器自动刷新成功、**重发原请求** ——
但重发保留原 query，仍是旧 token → 再次 401 →（重试上限）抛给上层 → 上层再触发一次刷新。
轻则多消耗一次 refreshToken 旋转，重则与上层恢复逻辑形成**双重刷新竞态**：
第二次刷新用的旧 refreshToken 已被后端旋转消费 → 判定 REFRESH_TOKEN_REPLAYED → 会话被销毁，用户被误踢。

## 正确做法
- **根治**：把校验接口改成 Bearer 鉴权式（token 从 Authorization 头读取）并移出网关白名单，
  成为普通受保护接口 —— 过期时网关先 401 → 拦截器刷新 → 重发带新 Bearer 头 → 自然通过。
  注意顺带检查：服务端剥 Bearer 前缀的实现（如 `substring(7)`）对裸 token 是破坏性的。
- 启动恢复登录态**不要走"带凭证的老校验接口"**，直接调刷新接口（网关白名单、凭证放 body、
  成功即得新鲜 access）。一条路径，天然无叠加。
- 老接口只留给"本地只有旧版凭证"的兼容分支，且该分支内 401 一律清凭证，不再触发刷新。
- 判断一个接口能否与刷新拦截器共存：重发该请求时，凭证是否会**随请求参数原样重放**。会 → 冲突。

## 原因
拦截器重发的是 `err.requestOptions`（原样保留 query/body），只重写 Authorization 头；
凭证在 query/body 里的接口重发后凭证不变，等于刷新白做。

## 实例（note 项目 009）
`GET /user/token/validate?token=xxx` 三处踩坑后由后端改 Bearer 头读取 + 移出网关白名单根治
（auth-module UserController getInfoByToken + gateway GlobalJwtFilter WHITE_LIST）。
