import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../demos/algorithm_info.dart';

/// LeetCode 题目的算法类型（用作类型筛选与卡片标签）。
enum LeetCodeType {
  array('数组', Icons.data_array_rounded, DemoAccent.primary),
  hashTable('哈希表', Icons.tag_rounded, DemoAccent.secondary),
  twoPointers('双指针', Icons.compare_arrows_rounded, DemoAccent.tertiary),
  slidingWindow('滑动窗口', Icons.crop_free_rounded, DemoAccent.violet),
  string('字符串', Icons.text_fields_rounded, DemoAccent.orange),
  linkedList('链表', Icons.link_rounded, DemoAccent.primary),
  stack('栈', Icons.layers_outlined, DemoAccent.secondary),
  queue('队列', Icons.swap_horiz_rounded, DemoAccent.tertiary),
  tree('树', Icons.account_tree_rounded, DemoAccent.primary),
  graph('图', Icons.hub_rounded, DemoAccent.violet),
  heap('堆', Icons.bar_chart_rounded, DemoAccent.orange),
  trie('前缀树', Icons.account_tree_outlined, DemoAccent.secondary),
  binarySearch('二分查找', Icons.search_rounded, DemoAccent.tertiary),
  backtracking('回溯', Icons.alt_route_rounded, DemoAccent.violet),
  dynamicProgramming('动态规划', Icons.grid_on_rounded, DemoAccent.primary),
  greedy('贪心', Icons.trending_up_rounded, DemoAccent.orange),
  sorting('排序', Icons.swap_vert_rounded, DemoAccent.secondary),
  bitManipulation('位运算', Icons.memory_rounded, DemoAccent.tertiary),
  matrix('矩阵', Icons.grid_4x4_rounded, DemoAccent.violet),
  design('设计', Icons.settings_suggest_outlined, DemoAccent.primary);

  const LeetCodeType(this.label, this.icon, this.accent);

  final String label;
  final IconData icon;
  final DemoAccent accent;

  Color get color => accentColor(accent);

  /// 随界面语言切换的类型名称，未收录语言回落中文。
  String get localizedLabel => S.content('leetcodeType.$name', label);
}
