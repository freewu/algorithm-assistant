import 'package:flutter/material.dart';

import 'app.dart';
import 'state/settings_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final query = Uri.base.queryParameters;
  final page = query['page'];
  runApp(
    AlgorithmAssistantApp(
      initialTab: switch (page) {
        'templates' => 1,
        'settings' => 2,
        _ => 0,
      },
      initialDemo: query['demo'],
      settings: SettingsController(
        themeMode: AppThemeMode.fromCode(query['theme']) ?? AppThemeMode.system,
      ),
    ),
  );
}
