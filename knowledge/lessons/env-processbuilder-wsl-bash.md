# Java/子进程里调 bash 前先探测，Windows 上 System32\bash.exe 是 WSL 垫片
trigger: 在 Java/Node/Python 等代码里用 ProcessBuilder/exec/spawn 启动 "bash"（跑 .sh 脚本），而开发/测试环境是 Windows
scope: windows 开发机；生产为 Linux 时更要在测试里防住

## 错误表现
`new ProcessBuilder("bash", "x.sh")` 在 Windows 开发机上不抛"找不到命令"，而是子进程输出：
```
<3>WSL (13 - Relay) ERROR: CreateProcessCommon:800: execvpe(/bin/bash) failed: No such file or directory
```
退出码非 0。原因是 PATH 里 `C:\Windows\System32\bash.exe`（WSL 垫片）排在真 bash（如 Git Bash）前面；若机器没装 WSL 发行版，垫片直接报错。注意 Git Bash 也可能装在非标准盘符（本例为 D:\Git），硬编码 `C:\Program Files\Git\...` 候选路径不可靠。

## 正确做法
启动前解析一次可用的 bash，而非直接写死 "bash"：
1. 非 Windows → 直接用 `bash`。
2. Windows → `where bash` 拿到全部候选（按 PATH 顺序），逐个用 `<candidate> -c "exit 0"` 探测，取第一个退出码 0 的。
3. 全部探测失败 → 按原样返回 "bash"，让运行时给出原有报错（不引入新行为）。

参考实现：note 项目 `deploy-module/…/service/ProcessScriptRunner.java#resolveBashCommand`。

## 原因
Windows 的 System32\bash.exe 是转发到 WSL 的垫片；没装发行版时垫片存在但必然失败，"命令存在"≠"命令可用"，必须实跑一次才算探测通过。
