import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../state/app_appearance.dart';
import '../../theme/app_theme.dart';

/// 演示分类：用于卡片筛选与模板分组。
enum DemoCategory {
  sort('排序', Icons.swap_vert_rounded),
  search('查找', Icons.search_rounded),
  structure('数据结构', Icons.account_tree_outlined),
  recursion('递归与回溯', Icons.account_tree_rounded),
  dp('动态规划', Icons.grid_on_rounded),
  graph('图与路径', Icons.route_outlined),
  string('字符串', Icons.text_fields_rounded),
  geometry('计算几何', Icons.polyline_rounded),
  theory('算法理论', Icons.psychology_rounded);

  const DemoCategory(this.label, this.icon);

  final String label;
  final IconData icon;

  /// 随界面语言切换的分类名称；未收录语言回落中文。
  String get localizedLabel => S.content('category.$name', label);
}

/// 卡片强调色（切换主题时随 [AppColors] 更新）。
enum DemoAccent { primary, secondary, tertiary, violet, orange, warning, error }

Color accentColor(DemoAccent accent) => switch (accent) {
  DemoAccent.primary => AppColors.primary,
  DemoAccent.secondary => AppColors.secondary,
  DemoAccent.tertiary => AppColors.tertiary,
  DemoAccent.violet => AppColors.violet,
  DemoAccent.orange => AppColors.orange,
  DemoAccent.warning => AppColors.warning,
  DemoAccent.error => AppColors.error,
};

/// 「演示」页一张算法卡片的元数据。
class AlgorithmInfo {
  const AlgorithmInfo({
    required this.id,
    required this.name,
    required this.english,
    required this.tagline,
    required this.description,
    required this.category,
    required this.icon,
    required this.accent,
    required this.builder,
  });

  /// 深链与模板共用的稳定标识（如 `bubble-sort`）。
  final String id;

  final String name;
  final String english;

  /// 一句话卖点，显示在卡片标题下方。
  final String tagline;

  /// 更长的说明，卡片里最多两行。
  final String description;

  final DemoCategory category;
  final IconData icon;
  final DemoAccent accent;

  /// 打开演示页面的构造器。
  final WidgetBuilder builder;

  Color get color => accentColor(accent);

  /// 打开页面时包一层监听：切主题 / 语言后已压栈页面也重建。
  WidgetBuilder get pageBuilder =>
      (context) => ListenableBuilder(
        listenable: appAppearanceRevision,
        builder: (context, _) => builder(context),
      );
}
