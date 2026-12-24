import 'package:flutter/widgets.dart';

import 'app_bootstrap.dart';
import 'services/tray_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // 桌面与 Web 入口；桌面端注入托盘宿主，Web 会自动跳过。
  runAlgorithmAssistant(trayHostFactory: AppTray.new);
}
