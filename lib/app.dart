import 'package:flutter/material.dart';

import 'l10n/app_strings.dart';
import 'state/app_appearance.dart';
import 'state/settings_controller.dart';
import 'theme/app_theme.dart';
import 'ui/home_page.dart';

class AlgorithmAssistantApp extends StatefulWidget {
  const AlgorithmAssistantApp({
    super.key,
    this.settings,
    this.initialTab = 0,
    this.initialDemo,
  });

  final SettingsController? settings;

  /// 初始页面：0 演示，1 模板，2 设置。
  final int initialTab;

  /// Web 深链参数 `?demo=bubble-sort`，启动时直接打开对应演示。
  final String? initialDemo;

  @override
  State<AlgorithmAssistantApp> createState() => _AlgorithmAssistantAppState();
}

class _AlgorithmAssistantAppState extends State<AlgorithmAssistantApp>
    with WidgetsBindingObserver {
  late final SettingsController _settings =
      widget.settings ?? SettingsController();
  late final bool _ownsSettings = widget.settings == null;

  AppThemeMode? _appliedThemeMode;
  bool _themeChangePending = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    currentSettings = _settings;
    _settings.addListener(_onSettingsChanged);
    _syncGlobals();
    _settings.load();
  }

  @override
  void dispose() {
    _settings.removeListener(_onSettingsChanged);
    WidgetsBinding.instance.removeObserver(this);
    if (currentSettings == _settings) currentSettings = null;
    if (_ownsSettings) _settings.dispose();
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    if (_settings.themeMode == AppThemeMode.system) _refresh();
  }

  void _onSettingsChanged() {
    // 页面重建前先更新全局入口，等下一帧再刷新其它已压栈页面。
    _refresh();
  }

  void _refresh() {
    final palette = _settings.paletteFor(
      WidgetsBinding.instance.platformDispatcher.platformBrightness,
    );
    final applied = _appliedThemeMode;
    if (applied != null && applied != _settings.themeMode) {
      _themeChangePending = true;
    }
    _appliedThemeMode = _settings.themeMode;
    AppColors.apply(palette);
    if (_themeChangePending && mounted) {
      // 在 build 之外通知，避免构建期间改 notifier。
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_themeChangePending) return;
        _themeChangePending = false;
        appAppearanceRevision.value++;
      });
    }
    if (mounted) setState(() {});
  }

  void _syncGlobals() {
    final palette = _settings.paletteFor(
      WidgetsBinding.instance.platformDispatcher.platformBrightness,
    );
    _appliedThemeMode = _settings.themeMode;
    AppColors.apply(palette);
  }

  @override
  Widget build(BuildContext context) {
    final palette = _settings.paletteFor(
      WidgetsBinding.instance.platformDispatcher.platformBrightness,
    );
    AppColors.apply(palette);

    return MaterialApp(
      title: S.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.of(palette),
      home: HomePage(
        settings: _settings,
        initialTab: widget.initialTab,
        initialDemo: widget.initialDemo,
      ),
    );
  }
}
