---
name: test-flutter-offscreen-tap-viewport
description: Flutter widget 测试点击屏外 widget 报 "would not hit test"，默认视口 800x600 装不下长页面，需放大 tester.view
metadata:
  type: project
---

# Flutter widget 测试点击屏外 widget 失败

**trigger**: flutter test 中 `tester.tap(find.text(...))` 报 `derived an Offset ... that would not hit test on the specified widget` / `outside the bounds of the root of the render tree, Size(800.0, 600.0)`。

**scope**: note_for_android（Flutter）及任何 Flutter 项目的 widget 测试。

**错误表现**: tap 静默无效或警告，后续 expect 找不到弹窗/状态变化，测试失败但页面逻辑本身没问题。

**根因**: 测试默认视口 800×600。像 ProfileTab 这类 `SingleChildScrollView` 长页面总高 ~750+，底部元素（退出按钮等）在视口外，tap 落在 render tree 边界外不触发。

**修正**: pumpWidget 前放大视口：

```dart
tester.view.physicalSize = const Size(800, 1200);
tester.view.devicePixelRatio = 1.0;
addTearDown(tester.view.reset);
```

或 `tester.scrollUntilVisible(finder, 100)` 滚动到可见再 tap（长列表更通用）。
