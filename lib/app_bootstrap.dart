import 'package:flutter/widgets.dart';

import 'app.dart';
import 'l10n/app_language.dart';
import 'services/tray_host.dart';
import 'state/settings_controller.dart';

typedef TrayHostFactory = AppTrayHost Function(SettingsController settings);

/// 解析 Web 深链参数并启动应用入口。
void runAlgorithmAssistant({TrayHostFactory? trayHostFactory}) {
  final query = Uri.base.queryParameters;
  final page = query['page'];
  final settings = SettingsController(
    themeMode: AppThemeMode.fromCode(query['theme']) ?? AppThemeMode.system,
  );
  runApp(
    AlgorithmAssistantApp(
      initialTab: switch (page) {
        'templates' => 1,
        'leetcode' => 2,
        'settings' => 3,
        _ => 0,
      },
      initialDemo: query['demo'],
      initialLanguage: AppLanguage.fromCode(query['lang']),
      settings: settings,
      trayHost: trayHostFactory?.call(settings),
    ),
  );
}
