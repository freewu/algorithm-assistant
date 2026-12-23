import 'app_exit_stub.dart' if (dart.library.io) 'app_exit_io.dart';

/// 退出整个桌面应用（Web / 移动端由桩实现兜底）。
void exitApplication() => exitApp();
