import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

import '../l10n/app_language.dart';
import '../l10n/app_strings.dart';
import '../state/settings_controller.dart';
import '../theme/app_theme.dart';
import 'app_exit.dart';

/// 桌面系统托盘：图标随明暗主题切换，菜单随语言与主题设置实时重建。
class AppTray {
  AppTray(this.settings);

  final SettingsController settings;

  TrayIcon? _tray;
  Window? _window;
  ListenerId? _windowListenerId;
  ListenerId? _trayListenerId;
  final List<Menu> _submenus = <Menu>[];
  final List<MenuItem> _items = <MenuItem>[];
  bool _initialized = false;
  bool _quitting = false;

  /// 仅桌面三端启用托盘；Web 与移动端自动跳过。
  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS);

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
  void sync() {
    if (!_initialized) return;
    final tray = _tray;
    if (tray == null) return;
    final asset = AppColors.active.isDark
        ? 'assets/tray/tray_dark.png'
        : 'assets/tray/tray_light.png';
    final icon = ImageAsset.fromAsset(asset);
    if (icon != null) tray.icon = icon;
    tray.setTooltip(S.appTitle);
    _rebuildMenu(tray);
  }

  void _rebuildMenu(TrayIcon tray) {
    final menu = Menu.create();
    if (menu == null) return;
    final submenus = <Menu>[];
    final items = <MenuItem>[];

    void addItem(MenuItem? item) {
      if (item == null) return;
      items.add(item);
      menu.addItem(item);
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
    addItem(
      makeItem(
        label: visible ? S.trayHideWindow : S.trayShowWindow,
        onTap: visible ? _hideWindow : _showWindow,
      ),
    );
    menu.addSeparator();

    // 外观子菜单
    final appearanceMenu = Menu.create();
    if (appearanceMenu != null) {
      submenus.add(appearanceMenu);
      for (final mode in AppThemeMode.values) {
        final item = makeItem(
          label: _themeModeLabel(mode),
          type: MenuItemType.checkbox,
          checked: settings.themeMode == mode,
          onTap: () => settings.setThemeMode(mode),
        );
        if (item != null) {
          items.add(item);
          appearanceMenu.addItem(item);
        }
      }
      final parent = makeItem(
        label: S.trayAppearance,
        type: MenuItemType.submenu,
        onTap: () {},
      );
      if (parent != null) {
        parent.submenu = appearanceMenu;
        addItem(parent);
      }
    }

    // 语言子菜单
    final languageMenu = Menu.create();
    if (languageMenu != null) {
      submenus.add(languageMenu);
      for (final language in AppLanguage.values) {
        final item = makeItem(
          label: '${language.nativeLabel} (${language.englishLabel})',
          type: MenuItemType.checkbox,
          checked: settings.language == language,
          onTap: () => settings.setLanguage(language),
        );
        if (item != null) {
          items.add(item);
          languageMenu.addItem(item);
        }
      }
      final parent = makeItem(
        label: S.trayLanguage,
        type: MenuItemType.submenu,
        onTap: () {},
      );
      if (parent != null) {
        parent.submenu = languageMenu;
        addItem(parent);
      }
    }

    menu.addSeparator();
    addItem(makeItem(label: S.trayQuit, onTap: _quit));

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
    _submenus.clear();
    _items.clear();
  }
}
