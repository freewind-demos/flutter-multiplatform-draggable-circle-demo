# Flutter 跨平台可拖圆点

## 简介

在灰色方形容器内用 **`Stack` + `Positioned`** 摆一个圆形，手势用 **`GestureDetector.onPanUpdate`** 累积偏移，拖动时略微放大。与计数器 Demo 一样，工程为标准多平台 Flutter 项目，用来体验「纯 Flutter 绘制 + 手势」在各端是否一致。

## 快速开始

### 环境要求

Flutter SDK。目标设备可为手机模拟器、桌面或浏览器，依 `flutter doctor` 与本地安装情况而定。

### 运行

```bash
flutter pub get
flutter run
```

需要指定设备时使用 `flutter run -d <deviceId>`。

## 概念讲解

### 第一部分：`Stack` 与 `_position`

圆心由 `Offset _position` 控制，`Positioned(left: ... top: ... child: Circle)` 跟随数据移动。拖动结束可把 `_isDragging` 置回，做视觉回弹。

### 第二部分：`onPanUpdate` 的 `details.delta`

每次回调加上增量，比直接跟 `globalPosition` 减初始点更平滑；边界限制可在更新后 clamp 到容器内。

## 完整示例

拖动与绘制逻辑集中在 `lib/main.dart` 的 `_DraggableCirclePageState`。

## 注意事项

- Web 与触屏在指针事件上有细节差异，尺寸与 `ScrollView` 嵌套时需自行处理手势竞争。
- 若圆可拖出容器，请在更新坐标时加边界判断。

## 完整讲解（中文）

拖动手势 Demo 教的是 **「手势增量如何变成状态，再如何变成布局」**。它没有用到 `Draggable` 控件，而是更底层的 `GestureDetector`，适合你后面做画布、小游戏、自定义滑块。多平台部分与计数器相同：同一套代码，换壳运行，重点观察「坐标和指针」有没有意外偏差。
