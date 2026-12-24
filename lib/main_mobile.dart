import 'package:flutter/widgets.dart';

import 'app_bootstrap.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Android/iOS 入口：不引入桌面托盘插件，避免其 FFI 绑定进入移动端 AOT。
  runAlgorithmAssistant();
}
