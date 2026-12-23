import 'package:flutter/material.dart';

import 'algorithm_info.dart';
import 'dp/knapsack_page.dart';
import 'graph/pathfinding_models.dart';
import 'graph/pathfinding_page.dart';
import 'recursion/hanoi_page.dart';
import 'recursion/n_queens_page.dart';
import 'search/search_models.dart';
import 'search/search_page.dart';
import 'sorting/sorting_models.dart';
import 'sorting/sorting_page.dart';
import 'structures/binary_heap_page.dart';
import 'structures/bst_page.dart';
import 'structures/linked_list_page.dart';
import 'structures/queue_page.dart';
import 'structures/stack_page.dart';

AlgorithmInfo _sortDemo(String id, {required IconData icon, required DemoAccent accent}) {
  final spec = kSortSpecs[id]!;
  return AlgorithmInfo(
    id: spec.id,
    name: spec.name,
    english: switch (id) {
      'bubble-sort' => 'Bubble Sort',
      'selection-sort' => 'Selection Sort',
      'insertion-sort' => 'Insertion Sort',
      'merge-sort' => 'Merge Sort',
      'quick-sort' => 'Quick Sort',
      'heap-sort' => 'Heap Sort',
      _ => 'Sorting',
    },
    tagline: spec.tagline,
    description: spec.description,
    category: DemoCategory.sort,
    icon: icon,
    accent: accent,
    builder: (_) => SortingPage(spec: spec),
  );
}

AlgorithmInfo _searchDemo(String id, {required IconData icon, required DemoAccent accent}) {
  final spec = kSearchSpecs[id]!;
  return AlgorithmInfo(
    id: spec.id,
    name: spec.name,
    english: switch (id) {
      'binary-search' => 'Binary Search',
      'linear-search' => 'Linear Search',
      _ => 'Search',
    },
    tagline: spec.tagline,
    description: spec.description,
    category: DemoCategory.search,
    icon: icon,
    accent: accent,
    builder: (_) => SearchPage(spec: spec),
  );
}

AlgorithmInfo _pathDemo(String id, {required IconData icon, required DemoAccent accent}) {
  final spec = kPathSpecs[id]!;
  return AlgorithmInfo(
    id: spec.id,
    name: spec.name,
    english: switch (id) {
      'dijkstra' => 'Dijkstra',
      'astar' => 'A* Search',
      'bfs' => 'Breadth-First Search',
      'dfs' => 'Depth-First Search',
      _ => 'Pathfinding',
    },
    tagline: spec.tagline,
    description: spec.description,
    category: DemoCategory.graph,
    icon: icon,
    accent: accent,
    builder: (_) => PathfindingPage(spec: spec),
  );
}

/// 20 个算法演示，顺序与 geek.cab 算法分类保持一致（按分类分组）。
final List<AlgorithmInfo> kDemos = <AlgorithmInfo>[
  // 排序
  _sortDemo(
    'bubble-sort',
    icon: Icons.bubble_chart_rounded,
    accent: DemoAccent.primary,
  ),
  _sortDemo(
    'selection-sort',
    icon: Icons.checklist_rounded,
    accent: DemoAccent.secondary,
  ),
  _sortDemo(
    'insertion-sort',
    icon: Icons.playlist_add_rounded,
    accent: DemoAccent.tertiary,
  ),
  _sortDemo(
    'merge-sort',
    icon: Icons.call_merge_rounded,
    accent: DemoAccent.violet,
  ),
  _sortDemo(
    'quick-sort',
    icon: Icons.bolt_rounded,
    accent: DemoAccent.orange,
  ),
  _sortDemo(
    'heap-sort',
    icon: Icons.stacked_bar_chart_rounded,
    accent: DemoAccent.warning,
  ),
  // 查找
  _searchDemo(
    'binary-search',
    icon: Icons.manage_search_rounded,
    accent: DemoAccent.primary,
  ),
  _searchDemo(
    'linear-search',
    icon: Icons.search_rounded,
    accent: DemoAccent.secondary,
  ),
  // 数据结构
  AlgorithmInfo(
    id: 'stack',
    name: '堆栈',
    english: 'Stack',
    tagline: '后进先出，压栈 / 弹栈 / 查看栈顶',
    description: '只允许在栈顶进行压栈和弹栈操作的数据结构，可视化展示元素进出栈的全过程。',
    category: DemoCategory.structure,
    icon: Icons.layers_rounded,
    accent: DemoAccent.primary,
    builder: (_) => const StackPage(),
  ),
  AlgorithmInfo(
    id: 'queue',
    name: '队列',
    english: 'Queue',
    tagline: '先进先出，入队 / 出队 / 查看队首',
    description: '在队尾入队、队首出队的数据结构，动画展示 front 与 rear 指针的移动。',
    category: DemoCategory.structure,
    icon: Icons.swap_horiz_rounded,
    accent: DemoAccent.secondary,
    builder: (_) => const QueuePage(),
  ),
  AlgorithmInfo(
    id: 'linked-list',
    name: '链表',
    english: 'Linked List',
    tagline: '节点与指针，头插 / 尾插 / 查找 / 删除',
    description: '通过指针串联的线性结构，演示节点插入、查找与删除时指针的变化。',
    category: DemoCategory.structure,
    icon: Icons.link_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const LinkedListPage(),
  ),
  AlgorithmInfo(
    id: 'bst',
    name: '二叉搜索树',
    english: 'Binary Search Tree',
    tagline: '左小右大，插入 / 查找 / 删除',
    description: '左子树所有节点小于根、右子树所有节点大于根的二叉树，动态演示插入、查找与删除节点。',
    category: DemoCategory.structure,
    icon: Icons.account_tree_rounded,
    accent: DemoAccent.violet,
    builder: (_) => const BstPage(),
  ),
  AlgorithmInfo(
    id: 'binary-heap',
    name: '二叉堆',
    english: 'Binary Heap',
    tagline: '完全二叉树，插入上浮与提取最大值',
    description: '用数组存储的完全二叉树，演示插入元素上浮与取出堆顶元素后下沉调整的过程。',
    category: DemoCategory.structure,
    icon: Icons.change_history_rounded,
    accent: DemoAccent.warning,
    builder: (_) => const BinaryHeapPage(),
  ),
  // 递归与回溯
  AlgorithmInfo(
    id: 'hanoi',
    name: '汉诺塔',
    english: 'Tower of Hanoi',
    tagline: '递归移动圆盘，2ⁿ - 1 步完成',
    description: '把一根柱子上的圆盘借助辅助柱全部移动到目标柱，每次只能移动一个且大圆盘不能压在小圆盘上。',
    category: DemoCategory.recursion,
    icon: Icons.view_week_rounded,
    accent: DemoAccent.orange,
    builder: (_) => const HanoiPage(),
  ),
  AlgorithmInfo(
    id: 'n-queens',
    name: 'N 皇后',
    english: 'N-Queens',
    tagline: '回溯搜索，逐行放置互不攻击的皇后',
    description: '在 N×N 棋盘上放置 N 个皇后，使它们互不攻击；演示逐行尝试、冲突检测与回溯过程。',
    category: DemoCategory.recursion,
    icon: Icons.grid_on_rounded,
    accent: DemoAccent.error,
    builder: (_) => const NQueensPage(),
  ),
  // 动态规划
  AlgorithmInfo(
    id: 'knapsack',
    name: '0/1 背包',
    english: '0/1 Knapsack',
    tagline: '逐格填写 DP 表，再回溯选中的物品',
    description: '每件物品最多选一次，在容量限制下求最大价值；可视化 dp 表逐格填写与最优解回溯。',
    category: DemoCategory.dp,
    icon: Icons.backpack_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const KnapsackPage(),
  ),
  // 图与路径
  _pathDemo(
    'dijkstra',
    icon: Icons.route_rounded,
    accent: DemoAccent.primary,
  ),
  _pathDemo(
    'astar',
    icon: Icons.near_me_rounded,
    accent: DemoAccent.tertiary,
  ),
  _pathDemo(
    'bfs',
    icon: Icons.waves_rounded,
    accent: DemoAccent.secondary,
  ),
  _pathDemo(
    'dfs',
    icon: Icons.account_tree_outlined,
    accent: DemoAccent.orange,
  ),
];

/// 按稳定 id 查找演示。
final Map<String, AlgorithmInfo> demoById = <String, AlgorithmInfo>{
  for (final demo in kDemos) demo.id: demo,
};

/// 某个分类下的演示。
List<AlgorithmInfo> demosInCategory(DemoCategory category) =>
    kDemos.where((demo) => demo.category == category).toList(growable: false);
