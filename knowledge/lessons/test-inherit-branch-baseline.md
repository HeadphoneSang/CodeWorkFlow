# 接手既有分支开新分支开工前，先验证测试基线
trigger: 要从别人（或用户自己）留下的功能分支/WIP 分支上开新分支开工，或第一次在某分支上跑模块测试
scope: test / 全部项目

## 错误表现
- 实现完自己的功能后才第一次跑 `mvn -pl <module> -am test`，reactor 在**依赖模块**就红了；
- 分不清红是自己的回归还是基线自带，来回排查浪费时间。

## 正确做法
1. **建完分支先跑基线**：开工前先 `mvn -pl <module> -am test` 确认依赖链测试全绿，再动手写代码。
2. 基线已红时**分类处置**：
   - **机械漂移**（构造器加参导致编译失败、断言值过期）→ 顺手修复，但**单独提交**并在 message 标明"基线既有损坏修复"；
   - **业务行为失败**（服务重构后测试语义没跟上）→ 不要替 owner 猜意图修测试，留给分支 owner。
3. 只需验证本模块测试时，用 surefire 过滤避开依赖模块的红测试：
   `mvn -pl <module> -am test -Dtest="ATest,BTest" -DfailIfNoTests=false -Dsurefire.failIfNoSpecifiedTests=false`
   依赖模块照常编译、只跳过测试执行。

## 原因
`-am` 会连带构建依赖模块并跑其测试；WIP 分支上 owner 常改产品代码不跟测试，若不先验基线，红的归属说不清。
