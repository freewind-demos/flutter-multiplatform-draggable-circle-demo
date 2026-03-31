# Flutter Multiplatform Draggable Circle Demo

## 简介

可拖拽的圆，演示 Flutter 交互和动画。

## 支持平台

- iOS
- Android
- macOS
- Windows
- Linux
- Web

## 运行

```bash
cd flutter-multiplatform-draggable-circle-demo

# macOS
flutter run -d macos

# iOS Simulator
flutter run -d iphone

# Android
flutter run -d android

# Web
flutter run -d chrome
```

## 构建发布版

```bash
# 构建 macOS
flutter build macos

# 构建 iOS
flutter build ios

# 构建 Android ( APK )
flutter build apk

# 构建 Android ( App Bundle )
flutter build appbundle

# 构建 Windows
flutter build windows

# 构建 Linux
flutter build linux

# 构建 Web
flutter build web

# 构建所有平台
flutter build macos && flutter build ios && flutter build apk && flutter build appbundle && flutter build windows && flutter build linux && flutter build web
```

## 代码讲解

### 手势检测

```dart
GestureDetector(
  onPanStart: (_) { },
  onPanUpdate: (details) {
    setState(() {
      _position = Offset(
        _position.dx + details.delta.dx,
        _position.dy + details.delta.dy,
      );
    });
  },
  onPanEnd: (_) { },
  child: AnimatedContainer(...),
)
```

- `GestureDetector` 检测拖拽手势
- `onPanUpdate` 提供 `delta` 移动增量
- `setState` 更新位置触发重建

### 动画效果

```dart
AnimatedContainer(
  duration: const Duration(milliseconds: 100),
  decoration: BoxDecoration(
    color: _isDragging ? Colors.deepOrange.shade400 : Colors.deepOrange.shade300,
    boxShadow: [
      BoxShadow(
        color: Colors.deepOrange.withOpacity(_isDragging ? 0.5 : 0.3),
        blurRadius: _isDragging ? 20 : 10,
      ),
    ],
  ),
)
```

- 拖拽时颜色变深、阴影变大
- 100ms 过渡动画

### Stack 布局

```dart
Stack(
  children: [
    Positioned(
      left: _position.dx,
      top: _position.dy,
      child: circle,
    ),
  ],
)
```

- `Stack` 允许子组件绝对定位
- 动态修改 `left`/`top` 实现移动

## 完整讲解（中文）

### Flutter 交互原理

Flutter 使用 `GestureDetector` 捕获各种手势：
- `onTap` - 点击
- `onPanUpdate` - 拖拽
- `onScaleUpdate` - 缩放/旋转

### 坐标系统

Flutter 使用 `Offset(x, y)` 表示坐标，`Positioned` 组件通过 `left`/`top` 设置位置。

### 状态驱动 UI

```dart
setState(() {
  _position = newPosition;
});
```

调用 `setState` 后 Flutter 会重建 `build` 方法中的 UI，确保位置更新反映到屏幕上。