/// 应用托盘宿主的抽象接口。
///
/// 桌面端注入真实托盘实现，移动端与测试使用空实现，
/// 避免桌面插件依赖进入 Android/iOS 的 AOT 编译图。
abstract interface class AppTrayHost {
  void init();
  void sync();
  void dispose();
}

/// 不执行任何操作的托盘实现。
class NoopTrayHost implements AppTrayHost {
  const NoopTrayHost();

  @override
  void init() {}

  @override
  void sync() {}

  @override
  void dispose() {}
}
