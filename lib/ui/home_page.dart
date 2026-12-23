import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../state/app_appearance.dart';
import '../state/settings_controller.dart';
import '../theme/app_theme.dart';
import 'demos/algorithm_info.dart';
import 'demos/demo_catalog.dart';
import 'settings/settings_page.dart';
import 'templates/templates_page.dart';

/// 应用首页：演示 / 模板 / 设置三个入口。
///
/// 宽屏使用左侧导航栏，窄屏使用底部导航栏；「演示」tab 内嵌独立 Navigator，
/// 这样从列表进入演示详情页时外层导航栏仍然保留。
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.settings,
    this.initialTab = 0,
    this.initialDemo,
  });

  final SettingsController settings;

  /// 初始页面：0 演示，1 模板，2 设置。
  final int initialTab;

  /// 深链参数 `?demo=bubble-sort`。
  final String? initialDemo;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final Listenable _listenable = Listenable.merge([
    widget.settings,
    appAppearanceRevision,
  ]);
  final GlobalKey<NavigatorState> _demosNavKey = GlobalKey<NavigatorState>();
  late final _DemoNavigatorObserver _routeObserver;

  late int _tab;
  bool _demoCanPop = false;

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab.clamp(0, 2);
    _routeObserver = _DemoNavigatorObserver(_syncCanPop);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final id = widget.initialDemo;
      if (id == null) return;
      final demo = demoById[id];
      if (demo != null) _openDemo(demo);
    });
  }

  void _syncCanPop() {
    final canPop = _demosNavKey.currentState?.canPop() ?? false;
    if (canPop != _demoCanPop && mounted) {
      setState(() => _demoCanPop = canPop);
    }
  }

  void _openDemo(AlgorithmInfo demo, {bool switchTab = false}) {
    if (switchTab && _tab != 0) {
      setState(() => _tab = 0);
    }
    final navigator = _demosNavKey.currentState;
    if (navigator == null) return;
    navigator.push(
      MaterialPageRoute<void>(
        settings: RouteSettings(name: '/demo/${demo.id}'),
        builder: demo.pageBuilder,
      ),
    );
  }

  void _selectTab(int index) {
    if (index == _tab) return;
    setState(() => _tab = index);
  }

  void _handleBack() {
    if (_tab != 0) {
      _selectTab(0);
      return;
    }
    final navigator = _demosNavKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.maybePop();
    }
  }

  Widget _buildDemosNavigator() {
    return Navigator(
      key: _demosNavKey,
      observers: <NavigatorObserver>[_routeObserver],
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (_) =>
              DemosListPage(settings: widget.settings, onOpenDemo: _openDemo),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _listenable,
      builder: (context, _) {
        final wide = MediaQuery.sizeOf(context).width >= 900;
        final items = <_NavItem>[
          _NavItem(
            icon: Icons.play_circle_outline_rounded,
            selectedIcon: Icons.play_circle_fill_rounded,
            label: S.navDemos,
          ),
          _NavItem(
            icon: Icons.code_rounded,
            selectedIcon: Icons.code_rounded,
            label: S.navTemplates,
          ),
          _NavItem(
            icon: Icons.settings_outlined,
            selectedIcon: Icons.settings_rounded,
            label: S.navSettings,
          ),
        ];

        final tabs = IndexedStack(
          index: _tab,
          children: [
            _buildDemosNavigator(),
            TemplatesPage(
              settings: widget.settings,
              onOpenDemo: (demo) => _openDemo(demo, switchTab: true),
            ),
            SettingsPage(settings: widget.settings),
          ],
        );

        return PopScope<void>(
          canPop: _tab == 0 && !_demoCanPop,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) return;
            _handleBack();
          },
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              bottom: false,
              child: wide
                  ? Row(
                      children: [
                        _SideRail(
                          items: items,
                          selectedIndex: _tab,
                          onSelected: _selectTab,
                        ),
                        VerticalDivider(
                          width: 1,
                          thickness: 1,
                          color: AppColors.outline.withValues(alpha: 0.7),
                        ),
                        Expanded(child: tabs),
                      ],
                    )
                  : tabs,
            ),
            bottomNavigationBar: wide
                ? null
                : NavigationBar(
                    selectedIndex: _tab,
                    onDestinationSelected: _selectTab,
                    height: 64,
                    backgroundColor: AppColors.surface,
                    surfaceTintColor: Colors.transparent,
                    indicatorColor: AppColors.primary.withValues(alpha: 0.16),
                    destinations: [
                      for (final item in items)
                        NavigationDestination(
                          icon: Icon(item.icon),
                          selectedIcon: Icon(item.selectedIcon),
                          label: item.label,
                          tooltip: item.label,
                        ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class _DemoNavigatorObserver extends NavigatorObserver {
  _DemoNavigatorObserver(this.onChanged);

  final VoidCallback onChanged;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChanged();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChanged();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onChanged();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    onChanged();
  }
}

class _SideRail extends StatelessWidget {
  const _SideRail({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_NavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      color: AppColors.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 14),
            child: Column(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  S.appTitle,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    child: _RailButton(
                      item: items[i],
                      selected: i == selectedIndex,
                      onTap: () => onSelected(i),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RailButton extends StatelessWidget {
  const _RailButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textSecondary;
    return Material(
      color: selected
          ? AppColors.primary.withValues(alpha: 0.14)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  selected ? item.selectedIcon : item.icon,
                  size: 22,
                  color: color,
                ),
                const SizedBox(height: 4),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 「演示」tab 的列表页。
class DemosListPage extends StatefulWidget {
  const DemosListPage({
    super.key,
    required this.settings,
    required this.onOpenDemo,
  });

  final SettingsController settings;
  final ValueChanged<AlgorithmInfo> onOpenDemo;

  @override
  State<DemosListPage> createState() => _DemosListPageState();
}

class _DemosListPageState extends State<DemosListPage> {
  late final Listenable _listenable = Listenable.merge([
    widget.settings,
    appAppearanceRevision,
  ]);
  final TextEditingController _searchController = TextEditingController();
  DemoCategory? _category;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _togglePin(AlgorithmInfo demo) async {
    final ok = await widget.settings.togglePinned(demo.id);
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(S.demoPinLimit(widget.settings.pinnedLimit)),
            duration: const Duration(seconds: 2),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _listenable,
      builder: (context, _) {
        final settings = widget.settings;
        final query = _query.trim().toLowerCase();
        final visible = kDemos
            .where((demo) {
              if (_category != null && demo.category != _category) {
                return false;
              }
              if (query.isEmpty) return true;
              final name = S
                  .content('demo.name.${demo.id}', demo.name)
                  .toLowerCase();
              final tagline = S
                  .content('demo.tagline.${demo.id}', demo.tagline)
                  .toLowerCase();
              final description = S
                  .content('demo.description.${demo.id}', demo.description)
                  .toLowerCase();
              return name.contains(query) ||
                  tagline.contains(query) ||
                  description.contains(query) ||
                  demo.english.toLowerCase().contains(query) ||
                  demo.id.toLowerCase().contains(query);
            })
            .toList(growable: false);
        final pinned = visible
            .where((demo) => settings.pinnedDemos.contains(demo.id))
            .toList(growable: false);
        final others = visible
            .where((demo) => !settings.pinnedDemos.contains(demo.id))
            .toList(growable: false);

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 66,
            titleSpacing: 16,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.appTitle,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  S.appSubtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.tertiary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: AppColors.tertiary.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.offline_bolt_rounded,
                          size: 13,
                          color: AppColors.tertiary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          S.demosOffline,
                          style: TextStyle(
                            color: AppColors.tertiary,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 28),
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: S.demosSearchHint,
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 18,
                      color: AppColors.textSecondary,
                    ),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: S.clear,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 36,
                            ),
                            icon: Icon(
                              Icons.close_rounded,
                              size: 17,
                              color: AppColors.textSecondary,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
                const SizedBox(height: 10),
                _CategoryFilterBar(
                  selected: _category,
                  onSelect: (category) {
                    setState(() => _category = category);
                  },
                ),
                const SizedBox(height: 14),
                if (visible.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 48),
                    child: Column(
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 36,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          S.demosEmpty,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  if (pinned.isNotEmpty) ...[
                    _SectionHeader(
                      icon: Icons.push_pin_rounded,
                      title: S.demosPinned,
                      trailing: S.pinnedCount(
                        pinned.length,
                        settings.pinnedLimit,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _DemoGrid(
                      demos: pinned,
                      settings: settings,
                      onOpenDemo: widget.onOpenDemo,
                      onTogglePin: _togglePin,
                    ),
                    const SizedBox(height: 18),
                  ],
                  if (others.isNotEmpty) ...[
                    _SectionHeader(
                      icon: Icons.grid_view_rounded,
                      title: S.demosOthers,
                      trailing: S.demosCount(others.length),
                    ),
                    const SizedBox(height: 8),
                    _DemoGrid(
                      demos: others,
                      settings: settings,
                      onOpenDemo: widget.onOpenDemo,
                      onTogglePin: _togglePin,
                    ),
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CategoryFilterBar extends StatelessWidget {
  const _CategoryFilterBar({required this.selected, required this.onSelect});

  final DemoCategory? selected;
  final ValueChanged<DemoCategory?> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _CategoryChip(
            label: S.demosAll,
            icon: Icons.apps_rounded,
            selected: selected == null,
            onTap: () => onSelect(null),
          ),
          for (final category in DemoCategory.values)
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: _CategoryChip(
                label: category.localizedLabel,
                icon: category.icon,
                selected: selected == category,
                onTap: () => onSelect(category),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.primary.withValues(alpha: 0.16)
          : AppColors.surface,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.7)
                  : AppColors.outline.withValues(alpha: 0.85),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 14,
                color: selected ? AppColors.primary : AppColors.textSecondary,
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.trailing,
  });

  final IconData icon;
  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Text(
          trailing,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 10.5,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _DemoGrid extends StatelessWidget {
  const _DemoGrid({
    required this.demos,
    required this.settings,
    required this.onOpenDemo,
    required this.onTogglePin,
  });

  final List<AlgorithmInfo> demos;
  final SettingsController settings;
  final ValueChanged<AlgorithmInfo> onOpenDemo;
  final ValueChanged<AlgorithmInfo> onTogglePin;

  int _columnsFor(double width) {
    if (width >= 900) return 4;
    if (width >= 660) return 3;
    if (width >= 440) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = _columnsFor(constraints.maxWidth);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: demos.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: 112,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final demo = demos[index];
            return _DemoCard(
              key: ValueKey<String>('demo-card-${demo.id}'),
              demo: demo,
              pinned: settings.pinnedDemos.contains(demo.id),
              onOpen: () => onOpenDemo(demo),
              onTogglePin: () => onTogglePin(demo),
            );
          },
        );
      },
    );
  }
}

class _DemoCard extends StatelessWidget {
  const _DemoCard({
    super.key,
    required this.demo,
    required this.pinned,
    required this.onOpen,
    required this.onTogglePin,
  });

  final AlgorithmInfo demo;
  final bool pinned;
  final VoidCallback onOpen;
  final VoidCallback onTogglePin;

  @override
  Widget build(BuildContext context) {
    final accent = demo.color;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.outline.withValues(alpha: 0.85),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: accent.withValues(alpha: 0.35)),
                    ),
                    child: Icon(demo.icon, size: 18, color: accent),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              flex: 3,
                              child: Text(
                                S.content('demo.name.${demo.id}', demo.name),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              flex: 2,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 1.5,
                                ),
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Text(
                                  demo.category.localizedLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: accent,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          S.content('demo.tagline.${demo.id}', demo.tagline),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onTogglePin,
                    tooltip: pinned ? S.demoUnpin : S.demoPin,
                    padding: const EdgeInsets.all(4),
                    constraints: const BoxConstraints(
                      minWidth: 30,
                      minHeight: 30,
                    ),
                    visualDensity: VisualDensity.compact,
                    iconSize: 17,
                    icon: Icon(
                      pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                      color: pinned ? accent : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  S.content('demo.description.${demo.id}', demo.description),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
