import '../state/settings_controller.dart';
import 'app_language.dart';
import 'app_strings.dart';

export 'app_language.dart';
export 'app_strings.dart';

/// 当前生效的界面语言。
AppLanguage currentAppLanguage() => appLanguage;

/// 当前语言的界面文案实现。
AppStrings currentAppTexts() => appTexts;

/// 当前语言下，主题模式的显示名称。
String themeModeLabel(AppThemeMode mode) => switch (mode) {
  AppThemeMode.system => S.themeSystem,
  AppThemeMode.light => S.themeLight,
  AppThemeMode.dark => S.themeDark,
};
