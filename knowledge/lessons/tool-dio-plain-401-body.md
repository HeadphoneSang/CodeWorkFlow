# Dio responseType=plain 时 401 错误体是字符串，需手动解码才能取业务错误码
trigger: 在 Flutter/Dio 项目里配置 responseType=ResponseType.plain，且要在错误分支（401/4xx）读取响应体里的业务字段（err/code/message）做分流时
scope: Flutter + Dio 5.x（本项目 note_for_android 及任何用 plain 模式的 Dio 客户端）

## 错误表现
拦截器/错误处理里写 `if (body is Map<String, dynamic>) { errCode = body['err']; }`，
plain 模式下 `e.response?.data` 是**原始 JSON 字符串**，is 判断永远 false，
errCode 恒为空 —— 靠 err 分流的逻辑（如 401 时区分"token 过期可刷新"与"会话失效需重登"）全部失效，
且不报编译错误，只有运行时行为悄悄变错。

## 正确做法
- 错误分支先做一次兼容解码：
  ```dart
  Map<String, dynamic>? decodeBody(dynamic body) {
    if (body is Map<String, dynamic>) return body;
    if (body is String && body.trim().isNotEmpty) {
      try {
        final d = json.decode(body);
        if (d is Map<String, dynamic>) return d;
      } catch (_) {}
    }
    return null;
  }
  ```
- 写单测覆盖"401 + JSON 字符串 body → err 提取"，防止后续重构再退化。

## 原因
plain 模式让 Dio 跳过自动 JSON 反序列化，**成功响应**由业务代码自行 decode（常见做法，容易记住）；
但**错误响应**走 DioException.badResponse，data 同样保持字符串，容易被按 Map 误处理。
