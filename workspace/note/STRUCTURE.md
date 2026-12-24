# note 目录结构
real_dir: D:\pro\note_project\noteback
generated_at: 2026-12-03 20:53
commit: 3cf53e7（后端 main；doubleToken 已经 PR #3/#4 合入 main，分支已删）
frontend_commit: c5376a1（前端 feature/010-profile-page 分支；009 已合 main，010 含未合的「我的」页实现）

> 本文件只覆盖**后端**仓库。前端是独立仓库 `D:\pro\note_project\note_for_android`（Flutter），不在本 real_dir 下，改前端接口时另需扫描该目录。

tree: |
  noteback/
  ├── pom.xml                    # 父 pom：groupId com.chbcraft / artifactId noteback，Spring Boot 3.3.4
  │                              #   Spring Cloud 2023.0.3 + Alibaba 2023.0.3.2 BOM；modules: gateway, note, userInfo, dto, auth, auth-common, deploy
  ├── .github/workflows/docker-image.yml   # CI：push main → 按模块构建镜像推 TCR（self-hosted runner）
  ├── docker-compose.yml         # 服务器编排：gateway(:80)/auth(:8081)/note(:8082)，容器内统一 8080
  ├── .env                       # TCR_REGISTRY / VERSION_TAG / SERVER_PORT=8080
  ├── auth-common/               # 包 com.chbcraft.authCommon（doubleToken 分支新建：auth 与 gateway 共用的认证域组件）
  │   ├── pom.xml
  │   └── src/main/java/…/authCommon/
  │       ├── exceptions/{UnauthorizedException, AuthError}.java   # 认证失败统一异常 + 错误码枚举（前端按 Result.err 分流的唯一事实源）
  │       └── services/{JwtService, RedisAuthService}.java   # JWT 签发/解析 + 会话/锁定/refresh旋转 Redis 校验（原 auth util/JwtUtil 与 RedisAuthUtil 迁移合并）
  ├── gateway-module/            # 包 com.chbcraft.gateway
  │   ├── Dockerfile
  │   ├── src/main/java/…/gateway/{config,filter}/ + GatewayMainApplication.java
  │   │                          # config/: CorsConfig(002 全系统唯一 CORS) + AuthConfig(JwtService bean) + RedisConfig(注册 lua 脚本 bean)
  │   └── src/main/resources/lua/{checkAndAdd,expireAndCheck}.lua   # 会话写入/懒清理+存在性检查（与 auth 模块共用同款）
  │                              # src/test 已删（doubleToken 期间移除 CorsConfigTest/GlobalJwtFilterTest），现无测试
  ├── auth-module/               # 包 com.chbcraft.auth（001-split-auth 新建）
  │   ├── Dockerfile
  │   ├── src/main/java/…/auth/{config,controller,interceptor,mapper,service,util}/ + AuthMainApplication.java
  │   │                          # config/: AuthServiceConfig(注册 auth-common bean) + GlobalExceptionHandler + RedisConfig + PasswordEncoderConfig + WebConfig；util/ 仅剩 EncodeUtil（JwtUtil 已迁 auth-common）
  │   │                          # service/: UserService + EmailService；controller/: UserController + CaptchaController
  │   ├── *.excalidraw / *.png   # auth 新旧结构设计稿（用户自绘）
  │   └── src/test 已删（用户 6e4357b 清空全部模块测试）
  ├── userInfo-module/           # 包 com.chbcraft.userinfo
  │   └── src/main/java/…/userinfo/{config,controller,service}/   # src/test 已删（同上）
  ├── dto-module/                # 包 com.chcbcraft.dto  ← 拼写多一个 c，见「约定」
  │   └── src/main/java/…/dto/{context,dto,enums,vo}/    # Note/Notebook/User/Tag 等实体 + Request/Result；enums/{TokenType, AuthRedisKey}；src/test 已删（同上）
  ├── deploy-module/             # 包 com.chbcraft.deploy（003 新建，004 扩展；直跑宿主机，端口 25565）
  │   ├── pom.xml                # web + openfeign + nacos discovery/config + MyBatis-Plus + MySQL + dto-module
  │   ├── src/main/java/…/deploy/
  │   │   ├── {config,controller,dto,mapper,security,service,client}/ + DeployApplication.java(@EnableFeignClients)
  │   │   │                      # client/: QqMessageClient(Feign /send_private_msg) + QqFeignTokenConfig(Bearer 拦截器)
  │   │   │                      # service/: DeployService + QqMessageService + DeployNotifyMessage(005 结构化报告) + ScriptRunner/ProcessScriptRunner/ScriptOutcome
  │   │   └── POST /webhook/deploy：Bearer 鉴权 → 脚本执行(计时) → QQ 结构化报告 + DeployLog 入库
  │   └── src/main/resources/application.yml   # Nacos 配置中心 + datasource + qq-bot 配置段；(src/test 被用户清空)
  ├── note-module/               # 包 org.template.*  ← 脚手架默认包名，未改名
  │   ├── Dockerfile
  │   ├── pom.xml                # 注意：parent 被注释掉，未继承父 pom
  │   ├── src/main/java/org/template/{config,controller,enums,exceptions,handler,interceptor,mapper,model,service}/
  │   ├── src/main/resources/    # application.yml, lua/, mapper/, plugins.properties（src/test 已删，同上）
  │   ├── config-center/         # datasource.properties, minio.properties, redis-config.properties
  │   └── sql/, note.sql, *.md   # 建表脚本与设计笔记
  └── 架构设计.txt

## 关键路径速查
- 各服务入口: `gateway-module/…/GatewayMainApplication.java`、`auth-module/…/AuthMainApplication.java`、`note-module/…/NoteMainApplication.java`、`deploy-module/…/DeployApplication.java`
- 共享 DTO/实体: `dto-module/src/main/java/com/chcbcraft/dto/`（跨模块 import 都走这里；统一响应 `vo/Result.java`）
- **JWT 工具（doubleToken 起统一到 auth-common）**: `auth-common/…/services/JwtService.java`；Redis 会话/锁定校验: `auth-common/…/services/RedisAuthService.java`（消息协议 account_locked:N / token_invalidated 网关原样透传）。auth 与 gateway 各经本模块 RedisConfig/AuthServiceConfig 注册同款 bean
- 网关鉴权: `gateway-module/…/filter/GlobalJwtFilter.java` + `config/AuthConfig.java`；网关 CORS（全系统唯一）: `config/CorsConfig.java`（下游模块不得再配 addCorsMappings）
- QQ 消息远程调用（004）: `deploy-module/…/client/QqMessageClient.java`（POST /send_private_msg）→ `service/QqMessageService.java#sendToUser`；token 配置 `qq-bot.token`
- CI/CD: `.github/workflows/docker-image.yml`（self-hosted runner → TCR）；服务器 `docker-compose.yml`；部署回调 `deploy-module` 的 POST /webhook/deploy
- 测试: JUnit5 + Mockito（不起 Spring 上下文）；⚠️ 用户已删除**全部模块**的 src/test（6e4357b），后端现无任何测试；新写测试需重建各模块 src/test
- 构建: **必须用 `D:/tools/apache-maven-3.9.9/bin/mvn.cmd`**（PATH 里的 3.6.2 太旧，见 knowledge）
- 注册/配置中心: Nacos 192.144.229.116:8848（密码走 NACOS_PASSWORD 环境变量）；gateway/auth/note/deploy 接 discovery，deploy 还接 config。**所有 application 现在无条件加载 nacos-config（61aeaf9，不再 dev 才加载）；nacos 命名空间由环境变量指定（848ae36）**
- **双 token 鉴权契约（已合入 main，009 前端已适配）**: login/email-login resp data={sessionId,accessToken,refreshToken,userInfo}；业务请求 Bearer accessToken；401+err 分流（`EXPIRED_NEED_REFRESH`→刷新，其余→重登，err 值见 auth-common AuthError 枚举）；`POST /api/auth/user/refresh`（网关白名单）body={userId,sessionId,account,refreshToken}→data={accessToken,refreshToken} 双旋转；`POST /api/auth/user/logout` 需 Bearer；`GET /api/auth/user/token/validate` **Bearer 校验式**（603b001 改读 Authorization 头，白名单已移除 validate；前端 init 即用它做一次启动验证）

## 前端仓速查（note_for_android，Flutter，独立 git 仓库）
frontend_dir: D:\pro\note_project\note_for_android（包名 note_for_android，Flutter 3.41）

```
lib/
├── main.dart                        # HttpClient.init(baseUrl + TokenProvider 注入 UserStore 刷新/登出回调)
├── app/{app,router}.dart            # _AppEntry 按 UserStore.initialized/isLoggedIn 切 HomeScreen/AuthScreen
├── core/
│   ├── network/http_client.dart     # Dio 单例，responseType=plain→ApiResponse；_TokenInterceptor 401 无感刷新+重试(单飞锁/防重放/白名单防死循环)
│   ├── network/auth_error_codes.dart# AuthErrorCodes 常量(与后端 AuthError 枚举同名，err 分流唯一事实源)
│   └── store/user_store.dart        # 双token三件套+userInfo 持久化(SharedPreferences)；init 发一次 Bearer validate 验证（暂态失败信任本地凭证，401 链路 forceLogout）；刷新唯一入口在拦截器；logout 调后端
├── models/                          # Note/Notebook/Tag/PageResult 等纯数据类
├── screens/
│   ├── auth/{auth_screen,register_screen}.dart   # 登录/注册（解析双 token 响应字段）
│   ├── home/tabs/{files,notes,profile,todo}_tab.dart + widgets/
│   └── note/                        # appflowy_editor 编辑器（mixins/widgets）
└── utils/toast_util.dart
test/                                # flutter test：api_prefix_test(/api/ 前缀回归) / token_refresh_test / user_store_dual_token_test / profile_tab_test（010，「我的」页 UI）
```

- 状态管理: provider（ChangeNotifier + context.read/watch）
- 网络约定: 一切请求走 HttpClient 单例（baseUrl 在 main.dart，当前 localhost:8080）；后端路径必须带 /api/ 网关前缀（有回归测试守护）
- ⚠️ widget_test「bottom navigation bar」在 main 即基线红（测试环境无 SharedPreferences 插件致 init 卡 loading），非 009 引入

## 约定（写代码前必读）
- **包名四个模块四种写法，别靠肌肉记忆**：
  | 模块 | 实际包名 |
  |---|---|
  | dto-module | `com.chcbcraft.dto.*`（c-h-c-b，多一个 c） |
  | auth-common | `com.chbcraft.authCommon.*`（authCommon 驼峰，无连字符） |
  | auth / gateway / userInfo / deploy | `com.chbcraft.<module>.*`（与 groupId 一致） |
  | note-module | `org.template.*`（脚手架遗留） |
  新建文件前先 `sed -n '/^package/p' <同目录已有文件>` 核对，别照 groupId 推。
- 新建跨模块可见的 Request/VO/枚举 → 放 `dto-module`；auth 与 gateway 共用的组件 → 放 `auth-common`；仅本模块用的类留在本模块。
- 分层沿用现有 `controller → service`，DTO 转换在 service 层；控制器返回 `Result<T>`（dto-module）。
- **CORS 只在网关**（002-gateway-cors 起）：改跨域行为只动 gateway CorsConfig.java。
- 子模块 pom 依赖不写版本号（父 pom dependencyManagement 统一管理）；打包用 spring-boot-maven-plugin。
- 容器化服务（gateway/auth/note）容器内端口统一 8080，宿主机端口由 docker-compose 映射（gateway:80 / auth:8081 / note:8082）；**deploy-module 直跑宿主机，端口 25565**。
- Feign 客户端专属配置类**不加 @Configuration**（如 QqFeignTokenConfig），只经 @FeignClient(configuration=…) 引入。
- `*.sh` 行尾已由根 `.gitattributes` 锁 LF（003 新增），新脚本放心建。
- ⚠️ 单模块构建 `mvn -pl X test` 必须带 `-am`（reactor 方式解析依赖模块）；本地仓库若被失败 install 污染，优先全 reactor。
- 历史：2026-10-30 之前 main 曾因 note-module 被 commit 成 gitlink 而不可构建，已修复，勿再引用旧警示。
