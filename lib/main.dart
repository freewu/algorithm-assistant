import 'package:flutter/material.dart';

import 'app.dart';
import 'l10n/app_language.dart';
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
      initialLanguage: AppLanguage.fromCode(query['lang']),
      settings: SettingsController(
        themeMode: AppThemeMode.fromCode(query['theme']) ?? AppThemeMode.system,
      ),
    ),
  );
}
