import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

import '../l10n/app_language.dart';
import '../l10n/app_strings.dart';
import '../state/settings_controller.dart';
import '../ui/widgets/ui_kit.dart';
import 'app_exit.dart';
import 'tray_host.dart';

/// 桌面系统托盘：图标统一使用应用图标，菜单随语言与主题设置实时重建。
class AppTray implements AppTrayHost {
  AppTray(this.settings);

  /// 托盘图标与顶部版本项共用的应用图标（由 `just icons` 从 logo.jpg 生成）。
  static const String _appIconAsset = 'assets/tray/app_icon.png';

  final SettingsController settings;

  TrayIcon? _tray;
  Window? _window;
  ListenerId? _windowListenerId;
  ListenerId? _trayListenerId;
  Image? _trayIcon;
  final List<Menu> _submenus = <Menu>[];
  final List<MenuItem> _items = <MenuItem>[];
  final Map<String, Image> _menuIcons = <String, Image>{};
  bool _initialized = false;
  bool _quitting = false;

  /// 仅桌面三端启用托盘；Web 与移动端自动跳过。
  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS);

  @override
  void init() {
    if (!supported || _initialized) return;
    _initialized = true;
    _window = WindowManager.instance.getCurrent();
    final window = _window;
    if (window != null) {
      _windowListenerId = window.addListener(_onWindowEvent);
    }
    final tray = TrayIcon.create();
    if (tray != null) {
      _tray = tray;
      _trayListenerId = tray.addListener(_onTrayEvent);
    }
    sync();
  }

  /// 根据当前语言与配色刷新图标、提示文字与上下文菜单。
  @override
  void sync() {
    if (!_initialized) return;
    final tray = _tray;
    if (tray == null) return;
    // 托盘图标直接使用应用图标，不再按明暗主题切换。
    _trayIcon ??= ImageAsset.fromAsset(_appIconAsset);
    final icon = _trayIcon;
    if (icon != null) tray.icon = icon;
    final title = '${S.appTitle} v$kAppVersion';
    tray.setTooltip(title);
    final window = _window;
    if (window != null) {
      try {
        if (window.title != title) window.title = title;
      } catch (_) {
        // 部分平台在窗口尚未就绪时会拒绝设置标题，忽略即可。
      }
    }
    _rebuildMenu(tray);
  }

  void _rebuildMenu(TrayIcon tray) {
    final menu = Menu.create();
    if (menu == null) return;
    final submenus = <Menu>[];
    final items = <MenuItem>[];

    void place(Menu target, MenuItem? item, {String? icon}) {
      if (item == null) return;
      items.add(item);
      target.addItem(item);
      // Windows 的原生实现只有在菜单项挂到父菜单后才能设置图标，
      // 因此必须先 addItem，再设置 icon。
      if (icon != null) {
        final image = _menuIcon(icon);
        if (image != null) item.icon = image;
      }
    }

    MenuItem? makeItem({
      required String label,
      required VoidCallback onTap,
      MenuItemType type = MenuItemType.normal,
      bool checked = false,
    }) {
      final item = MenuItem.createWithLabelAndType(label, type);
      if (item == null) return null;
      if (type == MenuItemType.checkbox) {
        item.state = checked ? MenuItemState.checked : MenuItemState.unchecked;
      }
      item.addListener((event) {
        if (event is MenuItemClickedEvent) onTap();
      });
      return item;
    }

    final visible = _window?.isVisible ?? true;
    // 顶部版本信息：置顶展示应用名称与版本号，使用应用图标且不可点击。
    final versionItem = makeItem(
      label: '${S.appTitle} v$kAppVersion',
      onTap: () {},
    );
    if (versionItem != null) {
      versionItem.isEnabled = false;
      place(menu, versionItem, icon: _appIconAsset);
      menu.addSeparator();
    }
    place(
      menu,
      makeItem(
        label: visible ? S.trayHideWindow : S.trayShowWindow,
        onTap: visible ? _hideWindow : _showWindow,
      ),
      icon: visible ? 'assets/tray/menu_hide.png' : 'assets/tray/menu_show.png',
    );
    menu.addSeparator();

    // 外观子菜单
    final appearanceMenu = Menu.create();
    if (appearanceMenu != null) {
      submenus.add(appearanceMenu);
      for (final mode in AppThemeMode.values) {
        place(
          appearanceMenu,
          makeItem(
            label: _themeModeLabel(mode),
            type: MenuItemType.checkbox,
            checked: settings.themeMode == mode,
            onTap: () => settings.setThemeMode(mode),
          ),
          icon: switch (mode) {
            AppThemeMode.system => 'assets/tray/menu_theme_system.png',
            AppThemeMode.light => 'assets/tray/menu_theme_light.png',
            AppThemeMode.dark => 'assets/tray/menu_theme_dark.png',
          },
        );
      }
      final parent = makeItem(
        label: S.trayAppearance,
        type: MenuItemType.submenu,
        onTap: () {},
      );
      if (parent != null) {
        // Windows 下先以普通菜单项加入并设置图标，再挂载子菜单，
        // 这样图标位图会在转成 popup 项时被保留。
        place(menu, parent, icon: 'assets/tray/menu_appearance.png');
        parent.submenu = appearanceMenu;
      }
    }

    // 语言子菜单
    final languageMenu = Menu.create();
    if (languageMenu != null) {
      submenus.add(languageMenu);
      for (final language in AppLanguage.values) {
        place(
          languageMenu,
          makeItem(
            label: '${language.nativeLabel} (${language.englishLabel})',
            type: MenuItemType.checkbox,
            checked: settings.language == language,
            onTap: () => settings.setLanguage(language),
          ),
          icon: switch (language) {
            AppLanguage.zhHans => 'assets/tray/menu_lang_zh_hans.png',
            AppLanguage.zhHant => 'assets/tray/menu_lang_zh_hant.png',
            AppLanguage.en => 'assets/tray/menu_lang_en.png',
            AppLanguage.ja => 'assets/tray/menu_lang_ja.png',
            AppLanguage.es => 'assets/tray/menu_lang_es.png',
          },
        );
      }
      final parent = makeItem(
        label: S.trayLanguage,
        type: MenuItemType.submenu,
        onTap: () {},
      );
      if (parent != null) {
        place(menu, parent, icon: 'assets/tray/menu_language.png');
        parent.submenu = languageMenu;
      }
    }

    menu.addSeparator();
    place(
      menu,
      makeItem(label: S.trayQuit, onTap: _quit),
      icon: 'assets/tray/menu_quit.png',
    );

    _submenus
      ..clear()
      ..addAll(submenus);
    _items
      ..clear()
      ..addAll(items);
    tray.setContextMenu(menu);
    tray.setContextMenuTrigger(ContextMenuTrigger.rightClicked);
    if (!tray.isVisible()) tray.setVisible(true);
  }

  Image? _menuIcon(String asset) {
    final cached = _menuIcons[asset];
    if (cached != null) return cached;
    final image = ImageAsset.fromAsset(asset);
    if (image != null) _menuIcons[asset] = image;
    return image;
  }

  String _themeModeLabel(AppThemeMode mode) => switch (mode) {
    AppThemeMode.system => S.themeSystem,
    AppThemeMode.light => S.themeLight,
    AppThemeMode.dark => S.themeDark,
  };

  void _onTrayEvent(TrayIconEvent event) {
    if (event is TrayIconClickedEvent || event is TrayIconDoubleClickedEvent) {
      _showWindow();
    }
  }

  void _onWindowEvent(WindowEvent event) {
    if (event is WindowCloseRequestedEvent && !_quitting) {
      if (event.request.isCancelable) event.request.cancel();
      Future<void>.microtask(_hideWindow);
    } else if (event is WindowFocusedEvent) {
      sync();
    }
  }

  void _showWindow() {
    final window = _window;
    if (window == null) return;
    if (window.isMinimized) window.restore();
    window.show();
    window.focus();
    sync();
  }

  void _hideWindow() {
    if (_quitting) return;
    _window?.hide();
    sync();
  }

  void _quit() {
    if (_quitting) return;
    _quitting = true;
    Future<void>.microtask(() {
      dispose();
      exitApplication();
    });
  }

  @override
  void dispose() {
    if (!_initialized) return;
    _initialized = false;
    final window = _window;
    final windowListenerId = _windowListenerId;
    if (window != null && windowListenerId != null) {
      window.removeListener(windowListenerId);
    }
    final tray = _tray;
    final trayListenerId = _trayListenerId;
    if (tray != null && trayListenerId != null) {
      tray.removeListener(trayListenerId);
    }
    try {
      tray?.setContextMenu(null);
      tray?.setVisible(false);
      tray?.dispose();
    } catch (_) {
      // 退出阶段原生侧可能已释放托盘，忽略清理异常。
    }
    _tray = null;
    _window = null;
    _windowListenerId = null;
    _trayListenerId = null;
    _trayIcon?.dispose();
    _trayIcon = null;
    _submenus.clear();
    _items.clear();
    for (final image in _menuIcons.values) {
      image.dispose();
    }
    _menuIcons.clear();
  }
}
