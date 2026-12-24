# Windows 上写 .sh/.bat 脚本的行尾坑（含 autocrlf 陷阱）
trigger: 在本机新建/改写 .sh、.bat 启动脚本，或脚本运行报 bad interpreter / 批处理行为异常时
scope: windows / 全部项目

## 错误表现
- Write 工具在 Windows 下写出的文件行尾不可信：`.sh` 若带 CRLF，git-bash 执行报
  `/usr/bin/env: 'bash\r': No such file or directory`（bad interpreter）。
- 用 `grep -c $'\r' file` 判断行尾会得到错误计数（git-bash 下它把每一行都算上，
  明明 0 个 CR 却报「33」），据此误判行尾、白折腾。
- 仓库 `core.autocrlf=true` 时，即使本次提交是 LF，下次 `git checkout` 又会把 `.sh`
  还原成 CRLF，坑在别人机器/下次拉取时才爆发。

## 正确做法
- 判行尾用权威手段：`od -c 文件 | head` 看首行结尾是 `\n` 还是 `\r \n`；
  或 `tr -cd '\r' < 文件 | wc -c` 数 CR 字节数（0=LF）。别用 `grep -c $'\r'`。
- 修行尾：`.sh` 转 LF 用 `sed -i 's/\r$//'`；`.bat` 转 CRLF 用 `unix2dos`（本机可用）。
  `.bat` 必须 CRLF（cmd 对纯 LF 批处理在 label/GOTO 等构造下会异常）。
- 加 `.gitattributes` 锁死，防 autocrlf 复发：
  ```
  *.sh  text eol=lf
  *.bat text eol=crlf
  ```

## 原因
本机 Windows + git-bash 混用：bash 要求 LF，cmd 要求 CRLF，而 Write 工具与
`core.autocrlf=true` 都会擅自改写行尾，必须显式校验并在版本库里用 .gitattributes 固定。
