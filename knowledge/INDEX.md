# 经验索引（会话启动只加载本文件，正文按需读取）

格式：`- [触发条件] 一句话结论 → lessons/文件`

- [在本机执行任何 shell 命令前] 本机是 Windows，命令按 Unix/bash 语法写，勿用 NUL、反斜杠路径等 cmd 写法 → lessons/env-windows-shell.md
- [用 node --test 跑单测且参数传目录时] 裸目录会被当模块 require 报 MODULE_NOT_FOUND，改传 glob 模式 "dir/*.test.js" → lessons/test-node-test-glob.md
- [用户报"前端请求失败"但后端 curl 正常时] 先查地址栏是否 file:// 双击打开——ES module 被 CORS 拦截、fetch 相对路径失效，让用户改走后端挂载地址 → lessons/env-file-protocol-fetch.md
- [在 note 项目 dto-module 新建 Java 文件或报"程序包X不存在"] 包名是 com.chcbcraft（比 groupId 多个 c），别写成 com.chbcraft → lessons/code-package-typo-chcbcraft.md
- [本机要跑 mvn 或报 compiler-plugin 需 Maven≥3.6.3] 用 D:/tools/apache-maven-3.9.9/bin/mvn.cmd，PATH 里没有 mvn → lessons/env-maven-3-6-2-too-old.md
- [git-bash 里 curl -d 发中文 JSON] 请求体被按 GBK 编码，服务端报 Invalid UTF-8 middle byte，用 ASCII 或 @file.json → lessons/env-curl-gbk-json.md
- [mvn test 偶发 MockMaker/attach 大批 ERROR] byte-buddy 外部 attach 在 Windows 有偶发竞态，先原样重跑再排查，别急着当回归 → lessons/test-mockito-attach-flaky.md
- [本机新建/改写 .sh 或 .bat 脚本] .sh 必须 LF、.bat 必须 CRLF；判行尾用 od -c / tr 别用 grep -c；加 .gitattributes 锁行尾防 autocrlf 复发 → lessons/env-line-endings-scripts.md
- [接手既有分支开新分支开工前] 先跑一次模块测试验基线；依赖模块测试红时区分机械漂移（顺手修+单独提交）与业务失败（留 owner），或用 -Dtest 过滤只跑本模块 → lessons/test-inherit-branch-baseline.md
- [代码里 ProcessBuilder/exec/spawn 启动 "bash" 跑脚本] Windows 上 System32\bash.exe 是 WSL 垫片（未装发行版必失败），先用 where bash + `-c "exit 0"` 逐个探测真 bash，别硬编码路径 → lessons/env-processbuilder-wsl-bash.md
- [Dio responseType=plain 下在错误分支读响应体业务字段] data 是原始 JSON 字符串，is Map 判断恒 false、err 恒空，需先 json.decode 兼容解码 → lessons/tool-dio-plain-401-body.md
- [给 HTTP 客户端加 401 自动刷新重发拦截器，且存在 token 放 query/body 的老校验接口] 重发原样保留旧凭证会二次 401，与上层恢复逻辑叠加成双重刷新（可致 refresh 重放销毁会话）；恢复登录直接走白名单刷新接口 → lessons/code-refresh-interceptor-vs-query-token.md
- [flutter test 里 tap 报 would not hit test / outside bounds Size(800,600)] 默认视口装不下长页面，pumpWidget 前放大 tester.view.physicalSize 或 scrollUntilVisible → lessons/test-flutter-offscreen-tap-viewport.md
- [跨机部署集群互访报 connection refused / drive not found，telnet 内网不通公网通] 判局域网看 ping/MAC/公网互 ping 延迟（同一机房 hairpin 极低），内网 TCP 被 REJECT 是云安全组端口白名单所致，与是否局域网无关 → lessons/net-lan-and-firewall-port-diagnosis.md
