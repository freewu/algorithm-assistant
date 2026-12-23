import 'dart:async';

import 'package:flutter/foundation.dart';

import '../l10n/app_language.dart';
import '../services/settings_store.dart';
import '../theme/app_theme.dart';

/// 当前生效的设置控制器。
SettingsController? currentSettings;

/// 主题模式：跟随系统、浅色、深色。
enum AppThemeMode {
  system('system'),
  light('light'),
  dark('dark');

  const AppThemeMode(this.code);

  final String code;

  static AppThemeMode? fromCode(String? code) {
    if (code == null) return null;
    for (final mode in AppThemeMode.values) {
      if (mode.code == code) return mode;
    }
    return null;
  }
}

/// 应用设置：主题、演示默认参数、置顶与模板语言。
///
/// 改动后立即生效并写回本地；读取本地配置前的默认值在构造时给出。
class SettingsController extends ChangeNotifier {
  SettingsController({
    SettingsStore? store,
    this.themeMode = AppThemeMode.system,
    this.pinnedDemos = const <String>[],
    this.pinnedLimit = defaultPinnedLimit,
    this.demoSpeed = 1.0,
    this.demoSize = 20,
    this.templateLanguage = 'go',
    this.templateShowLineNumbers = true,
    this.language = AppLanguage.zhHans,
  }) : _store = store ?? defaultStore ?? const SettingsStore();

  /// 测试用：不显式传 `store` 时改用这个存储。
  @visibleForTesting
  static SettingsStore? defaultStore;

  static const String _themeKey = 'theme_mode';
  static const String _pinnedKey = 'pinned_demos';
  static const String _pinnedLimitKey = 'pinned_limit';
  static const String _speedKey = 'demo_speed';
  static const String _sizeKey = 'demo_size';
  static const String _templateLanguageKey = 'template_language';
  static const String _templateShowLineNumbersKey =
      'template_show_line_numbers';
  static const String _languageKey = 'language';

  static const int minPinnedLimit = 2;
  static const int maxPinnedLimit = 5;
  static const int defaultPinnedLimit = 3;
  static const List<int> pinnedLimitOptions = <int>[2, 3, 4, 5];

  /// 演示速度可选项（倍速）。
  static const List<double> speedOptions = <double>[0.5, 1, 2, 4, 8];

  /// 默认数据规模的取值范围。
  static const int minDemoSize = 8;
  static const int maxDemoSize = 40;
  static const int defaultDemoSize = 20;

  /// 模板语言选项；默认语言为 Go。
  static const List<String> templateLanguages = <String>[
    'go',
    'php',
    'javascript',
    'typescript',
    'ruby',
    'rust',
    'kotlin',
    'swift',
    'cpp',
    'python',
    'java',
  ];

  static const List<String> templateLanguageLabels = <String>[
    'Go',
    'PHP',
    'JavaScript',
    'TypeScript',
    'Ruby',
    'Rust',
    'Kotlin',
    'Swift',
    'C++',
    'Python',
    'Java',
  ];

  String _formatSpeed(double value) {
    if (value == value.roundToDouble()) return '${value.toInt()}×';
    return '${value.toStringAsFixed(1)}×';
  }

  String get demoSizeLabel => '$demoSize';

  String get demoSpeedLabel => _formatSpeed(demoSpeed);

  static String labelForTemplateLanguage(String code) {
    final index = templateLanguages.indexOf(code);
    return index < 0 ? templateLanguages.first : templateLanguageLabels[index];
  }

  final SettingsStore _store;

  AppThemeMode themeMode;

  /// 置顶的演示 id（按添加顺序保存，展示时仍按演示表顺序）。
  final List<String> pinnedDemos;

  int pinnedLimit;

  /// 演示默认速度（倍速）。
  double demoSpeed;

  /// 排序 / 查找演示默认数组大小。
  int demoSize;

  /// 模板页默认代码语言。
  String templateLanguage;

  /// 模板详情代码块是否显示行号。
  bool templateShowLineNumbers;

  /// 界面与托盘语言。
  AppLanguage language;

  Timer? _saveTimer;
  final List<String> _pendingKeys = <String>[];

  Future<void> load() async {
    final values = await _store.readAll();
    var changed = false;

    final storedMode = AppThemeMode.fromCode(values[_themeKey]);
    if (storedMode != null && storedMode != themeMode) {
      themeMode = storedMode;
      changed = true;
    }

    final storedPinned = values[_pinnedKey];
    if (storedPinned != null) {
      final list = <String>[
        for (final id in storedPinned.split(','))
          if (id.trim().isNotEmpty) id.trim(),
      ];
      if (!listEquals(list, pinnedDemos)) {
        pinnedDemos
          ..clear()
          ..addAll(list);
        changed = true;
      }
    }

    final storedLimit = int.tryParse(values[_pinnedLimitKey] ?? '');
    if (storedLimit != null &&
        storedLimit >= minPinnedLimit &&
        storedLimit <= maxPinnedLimit &&
        storedLimit != pinnedLimit) {
      pinnedLimit = storedLimit;
      changed = true;
    }

    final storedSpeed = double.tryParse(values[_speedKey] ?? '');
    if (storedSpeed != null &&
        storedSpeed >= speedOptions.first &&
        storedSpeed <= speedOptions.last &&
        storedSpeed != demoSpeed) {
      demoSpeed = storedSpeed;
      changed = true;
    }

    final storedSize = int.tryParse(values[_sizeKey] ?? '');
    if (storedSize != null &&
        storedSize >= minDemoSize &&
        storedSize <= maxDemoSize &&
        storedSize != demoSize) {
      demoSize = storedSize;
      changed = true;
    }

    final storedLanguage = values[_templateLanguageKey];
    if (storedLanguage != null &&
        templateLanguages.contains(storedLanguage) &&
        storedLanguage != templateLanguage) {
      templateLanguage = storedLanguage;
      changed = true;
    }

    final storedLineNumbers = values[_templateShowLineNumbersKey];
    if (storedLineNumbers != null) {
      final parsed = storedLineNumbers == 'true'
          ? true
          : storedLineNumbers == 'false'
          ? false
          : null;
      if (parsed != null && parsed != templateShowLineNumbers) {
        templateShowLineNumbers = parsed;
        changed = true;
      }
    }

    final storedAppLanguage = AppLanguage.fromCode(values[_languageKey]);
    if (storedAppLanguage != null && storedAppLanguage != language) {
      language = storedAppLanguage;
      changed = true;
    }

    if (changed) notifyListeners();
  }

  void setThemeMode(AppThemeMode mode) {
    if (mode == themeMode) return;
    themeMode = mode;
    _write(_themeKey, mode.code);
    notifyListeners();
  }

  /// 切换置顶状态；达到上限时返回 false 且不修改。
  Future<bool> togglePinned(String id) async {
    if (pinnedDemos.contains(id)) {
      pinnedDemos.remove(id);
      _write(_pinnedKey, pinnedDemos.join(','));
      notifyListeners();
      return true;
    }
    if (pinnedDemos.length >= pinnedLimit) return false;
    pinnedDemos.add(id);
    _write(_pinnedKey, pinnedDemos.join(','));
    notifyListeners();
    return true;
  }

  void setPinnedLimit(int limit) {
    final clamped = limit.clamp(minPinnedLimit, maxPinnedLimit);
    if (clamped == pinnedLimit) return;
    pinnedLimit = clamped;
    // 调小上限时从末尾丢掉多出来的置顶项。
    while (pinnedDemos.length > pinnedLimit) {
      pinnedDemos.removeLast();
    }
    _write(_pinnedLimitKey, '$pinnedLimit');
    _write(_pinnedKey, pinnedDemos.join(','));
    notifyListeners();
  }

  void setDemoSpeed(double speed) {
    if (speed == demoSpeed) return;
    demoSpeed = speed;
    _write(_speedKey, '$speed');
    notifyListeners();
  }

  void setDemoSize(int size) {
    final clamped = size.clamp(minDemoSize, maxDemoSize);
    if (clamped == demoSize) return;
    demoSize = clamped;
    _write(_sizeKey, '$clamped');
    notifyListeners();
  }

  void setTemplateLanguage(String code) {
    if (!templateLanguages.contains(code) || code == templateLanguage) return;
    templateLanguage = code;
    _write(_templateLanguageKey, code);
    notifyListeners();
  }

  void setTemplateShowLineNumbers(bool value) {
    if (value == templateShowLineNumbers) return;
    templateShowLineNumbers = value;
    _write(_templateShowLineNumbersKey, '$value');
    notifyListeners();
  }

  void setLanguage(AppLanguage value) {
    if (value == language) return;
    language = value;
    _write(_languageKey, value.code);
    notifyListeners();
  }

  /// 恢复默认设置（保留已保存的草稿类数据之外的全部偏好重置）。
  void resetToDefaults() {
    themeMode = AppThemeMode.system;
    language = AppLanguage.zhHans;
    pinnedDemos.clear();
    pinnedLimit = defaultPinnedLimit;
    demoSpeed = 1.0;
    demoSize = defaultDemoSize;
    templateLanguage = templateLanguages.first;
    templateShowLineNumbers = true;
    for (final entry in <String, String>{
      _themeKey: themeMode.code,
      _pinnedKey: '',
      _pinnedLimitKey: '$pinnedLimit',
      _speedKey: '$demoSpeed',
      _sizeKey: '$demoSize',
      _templateLanguageKey: templateLanguage,
      _templateShowLineNumbersKey: '$templateShowLineNumbers',
      _languageKey: language.code,
    }.entries) {
      _write(entry.key, entry.value);
    }
    notifyListeners();
  }

  void _write(String key, String value) {
    _pendingKeys.add(key);
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 120), () {
      final keys = List<String>.of(_pendingKeys);
      _pendingKeys.clear();
      final values = <String, String>{
        _themeKey: themeMode.code,
        _pinnedKey: pinnedDemos.join(','),
        _pinnedLimitKey: '$pinnedLimit',
        _speedKey: '$demoSpeed',
        _sizeKey: '$demoSize',
        _templateLanguageKey: templateLanguage,
        _templateShowLineNumbersKey: '$templateShowLineNumbers',
        _languageKey: language.code,
      };
      for (final key in keys) {
        final value = values[key];
        if (value != null) _store.write(key, value);
      }
    });
  }

  AppPalette paletteFor(Brightness platformBrightness) {
    return switch (themeMode) {
      AppThemeMode.light => kLightPalette,
      AppThemeMode.dark => kDarkPalette,
      AppThemeMode.system =>
        platformBrightness == Brightness.dark ? kDarkPalette : kLightPalette,
    };
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    super.dispose();
  }
}
