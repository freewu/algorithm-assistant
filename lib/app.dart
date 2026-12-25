import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_language.dart';
import 'l10n/app_strings.dart';
import 'services/tray_host.dart';
import 'state/app_appearance.dart';
import 'state/settings_controller.dart';
import 'theme/app_theme.dart';
import 'ui/home_page.dart';
import 'ui/widgets/ui_kit.dart';

class AlgorithmAssistantApp extends StatefulWidget {
  const AlgorithmAssistantApp({
    super.key,
    this.settings,
    this.initialTab = 0,
    this.initialDemo,
    this.initialLanguage,
    this.trayHost,
  });

  final SettingsController? settings;

  /// 初始页面：0 演示，1 模板，2 力扣，3 设置。
  final int initialTab;

  /// Web 深链参数 `?demo=bubble-sort`，启动时直接打开对应演示。
  final String? initialDemo;

  /// 深链参数 `?lang=en`，启动时覆盖已保存的语言。
  final AppLanguage? initialLanguage;

  /// 桌面托盘宿主；为空时使用空实现（移动端与测试）。
  final AppTrayHost? trayHost;

  @override
  State<AlgorithmAssistantApp> createState() => _AlgorithmAssistantAppState();
}

class _AlgorithmAssistantAppState extends State<AlgorithmAssistantApp>
    with WidgetsBindingObserver {
  late final SettingsController _settings =
      widget.settings ?? SettingsController();
  late final bool _ownsSettings = widget.settings == null;

  AppThemeMode? _appliedThemeMode;
  AppLanguage? _appliedLanguage;
  bool _appearanceChangePending = false;
  late final AppTrayHost _tray = widget.trayHost ?? const NoopTrayHost();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    currentSettings = _settings;
    _settings.addListener(_onSettingsChanged);
    if (widget.initialLanguage != null) {
      _settings.language = widget.initialLanguage!;
    }
    _syncGlobals();
    _tray.init();
    _settings.load();
  }

  @override
  void dispose() {
    _settings.removeListener(_onSettingsChanged);
    _tray.dispose();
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
    final appliedTheme = _appliedThemeMode;
    final appliedLanguage = _appliedLanguage;
    if ((appliedTheme != null && appliedTheme != _settings.themeMode) ||
        (appliedLanguage != null && appliedLanguage != _settings.language)) {
      _appearanceChangePending = true;
    }
    _appliedThemeMode = _settings.themeMode;
    _appliedLanguage = _settings.language;
    applyAppLanguage(_settings.language);
    AppColors.apply(palette);
    _tray.sync();
    if (_appearanceChangePending && mounted) {
      // 在 build 之外通知，避免构建期间改 notifier。
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_appearanceChangePending) return;
        _appearanceChangePending = false;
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
    _appliedLanguage = _settings.language;
    applyAppLanguage(_settings.language);
    AppColors.apply(palette);
  }

  @override
  Widget build(BuildContext context) {
    final palette = _settings.paletteFor(
      WidgetsBinding.instance.platformDispatcher.platformBrightness,
    );
    applyAppLanguage(_settings.language);
    AppColors.apply(palette);

    return MaterialApp(
      title: '${S.appTitle} v$kAppVersion',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.of(palette),
      locale: _settings.language.locale,
      supportedLocales: [
        for (final language in AppLanguage.values) language.locale,
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: HomePage(
        settings: _settings,
        initialTab: widget.initialTab,
        initialDemo: widget.initialDemo,
      ),
    );
  }
}
