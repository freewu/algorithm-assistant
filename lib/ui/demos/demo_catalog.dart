import 'package:flutter/material.dart';

import 'algorithm_info.dart';
import 'dp/knapsack_page.dart';
import 'dp/number_dp_page.dart';
import 'dp/table_dp_page.dart';
import 'dp/array_dp_page.dart';
import 'graph/pathfinding_models.dart';
import 'graph/pathfinding_page.dart';
import 'recursion/hanoi_page.dart';
import 'recursion/n_queens_page.dart';
import 'search/search_models.dart';
import 'search/search_page.dart';
import 'sorting/sorting_models.dart';
import 'sorting/sorting_page.dart';
import 'structures/b_tree_page.dart';
import 'structures/b_plus_tree_page.dart';
import 'structures/binary_heap_page.dart';
import 'structures/bloom_filter_page.dart';
import 'structures/bst_page.dart';
import 'structures/linked_list_page.dart';
import 'structures/queue_page.dart';
import 'structures/stack_page.dart';
import 'structures/avl_tree_page.dart';
import 'structures/deque_page.dart';
import 'structures/doubly_linked_list_page.dart';
import 'structures/dynamic_array_page.dart';
import 'structures/fenwick_tree_page.dart';
import 'structures/hash_table_page.dart';
import 'structures/segment_tree_page.dart';
import 'structures/skip_list_page.dart';
import 'structures/red_black_tree_page.dart';
import 'structures/trie_page.dart';
import 'structures/union_find_page.dart';
import 'graph/bipartite_matching_page.dart';
import 'graph/cycle_finding_page.dart';
import 'graph/graph_structure_page.dart';
import 'graph/graph_traversal_page.dart';
import 'graph/max_flow_page.dart';
import 'graph/mst_page.dart';
import 'graph/sssp_page.dart';
import 'graph/advanced_graph_page.dart';
import 'other/backtracking_page.dart';
import 'other/bitmask_page.dart';
import 'other/divide_conquer_page.dart';
import 'other/greedy_page.dart';
import 'other/string_extra_page.dart';
import 'other/convex_hull_page.dart';
import 'other/polygon_page.dart';
import 'other/reduction_page.dart';
import 'other/steiner_tree_page.dart';
import 'other/suffix_array_page.dart';
import 'other/suffix_tree_page.dart';
import 'other/tsp_page.dart';
import 'other/vertex_cover_page.dart';

AlgorithmInfo _sortDemo(
  String id, {
  required IconData icon,
  required DemoAccent accent,
}) {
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
      'shell-sort' => 'Shell Sort',
      'comb-sort' => 'Comb Sort',
      'cycle-sort' => 'Cycle Sort',
      'pancake-sort' => 'Pancake Sort',
      'counting-sort' => 'Counting Sort',
      'bucket-sort' => 'Bucket Sort',
      'radix-sort' => 'Radix Sort',
      'pigeonhole-sort' => 'Pigeonhole Sort',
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

AlgorithmInfo _searchDemo(
  String id, {
  required IconData icon,
  required DemoAccent accent,
}) {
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

AlgorithmInfo _pathDemo(
  String id, {
  required IconData icon,
  required DemoAccent accent,
}) {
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
  _sortDemo('quick-sort', icon: Icons.bolt_rounded, accent: DemoAccent.orange),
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

  AlgorithmInfo(
    id: 'dynamic-array',
    name: '动态数组',
    english: 'Dynamic Array',
    tagline: '连续内存，自动扩容与插入删除',
    description: '用连续内存保存元素，演示下标访问、尾部追加、插入删除以及容量不足时翻倍扩容的全过程。',
    category: DemoCategory.structure,
    icon: Icons.view_carousel_rounded,
    accent: DemoAccent.secondary,
    builder: (_) => const DynamicArrayPage(),
  ),
  AlgorithmInfo(
    id: 'deque',
    name: '双端队列',
    english: 'Deque',
    tagline: '两端都能入队出队',
    description: '在队首和队尾都支持插入与删除的线性结构，演示 push_front / push_back / pop_front / pop_back 操作。',
    category: DemoCategory.structure,
    icon: Icons.swap_horiz_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const DequePage(),
  ),
  AlgorithmInfo(
    id: 'doubly-linked-list',
    name: '双向链表',
    english: 'Doubly Linked List',
    tagline: '前后指针，双向遍历与头尾操作',
    description: '每个节点同时保存前驱与后继指针，演示头插、尾插、删除与双向查找时指针的变化。',
    category: DemoCategory.structure,
    icon: Icons.compare_arrows_rounded,
    accent: DemoAccent.violet,
    builder: (_) => const DoublyLinkedListPage(),
  ),
  AlgorithmInfo(
    id: 'hash-table',
    name: '哈希表',
    english: 'Hash Table',
    tagline: '哈希函数 + 链地址法解决冲突',
    description: '演示用 h(k) = k mod m 把键映射到桶中，使用链地址法处理冲突，以及插入、查找与删除过程。',
    category: DemoCategory.structure,
    icon: Icons.table_chart_rounded,
    accent: DemoAccent.primary,
    builder: (_) => const HashTablePage(),
  ),
  AlgorithmInfo(
    id: 'union-find',
    name: '并查集',
    english: 'Union-Find (DSU)',
    tagline: '路径压缩 + 按大小合并',
    description: '维护不相交集合，演示 find 路径压缩与 union 按大小合并，以及动态统计连通分量个数。',
    category: DemoCategory.structure,
    icon: Icons.device_hub_rounded,
    accent: DemoAccent.secondary,
    builder: (_) => const UnionFindPage(),
  ),
  AlgorithmInfo(
    id: 'fenwick-tree',
    name: '树状数组',
    english: 'Fenwick Tree',
    tagline: '单点更新 + 前缀和查询，O(log n)',
    description: '用 lowbit 在树形结构的索引间跳转，演示单点加法更新与前缀和查询的 O(log n) 过程。',
    category: DemoCategory.structure,
    icon: Icons.stacked_line_chart_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const FenwickTreePage(),
  ),
  AlgorithmInfo(
    id: 'segment-tree',
    name: '线段树',
    english: 'Segment Tree',
    tagline: '区间查询 + 单点更新，O(log n)',
    description: '用完全二叉树维护区间信息，演示区间求和查询向下拆分与单点更新向上回溯合并的过程。',
    category: DemoCategory.structure,
    icon: Icons.account_tree_outlined,
    accent: DemoAccent.warning,
    builder: (_) => const SegmentTreePage(),
  ),
  AlgorithmInfo(
    id: 'avl-tree',
    name: 'AVL 树',
    english: 'AVL Tree',
    tagline: '自平衡二叉搜索树，四种旋转',
    description: '通过 LL、LR、RL、RR 四种旋转维持左右子树高度差不超过 1，动态演示插入与重平衡过程。',
    category: DemoCategory.structure,
    icon: Icons.balance_rounded,
    accent: DemoAccent.violet,
    builder: (_) => const AvlTreePage(),
  ),
  AlgorithmInfo(
    id: 'skip-list',
    name: '跳表',
    english: 'Skip List',
    tagline: '多层索引链表，查找插入平均 O(log n)',
    description: '在有序链表上建立多级随机索引，演示查找、插入与删除时如何从最高层逐层跳跃并下降到最底层。',
    category: DemoCategory.structure,
    icon: Icons.view_list_rounded,
    accent: DemoAccent.secondary,
    builder: (_) => const SkipListPage(),
  ),
  AlgorithmInfo(
    id: 'trie',
    name: '字典树（Trie）',
    english: 'Trie (Prefix Tree)',
    tagline: '公共前缀树，插入查找均为 O(L)',
    description: '按字符逐层构建前缀树，共享公共前缀，支持插入、查找、前缀查询与删除单词。',
    category: DemoCategory.structure,
    icon: Icons.text_fields_rounded,
    accent: DemoAccent.orange,
    builder: (_) => const TriePage(),
  ),
  AlgorithmInfo(
    id: 'b-tree',
    name: 'B 树',
    english: 'B-Tree',
    tagline: '多路平衡搜索树，节点满时分裂提升中位数',
    description:
        '展示阶为 4 的 B 树（2-3-4 树）的插入与查找：节点最多保存 3 个键，遇到满子节点先分裂并提升中位数，保证所有叶子位于同一层。',
    category: DemoCategory.structure,
    icon: Icons.account_tree_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const BTreePage(),
  ),
  AlgorithmInfo(
    id: 'b-plus-tree',
    name: 'B+ 树',
    english: 'B+ Tree',
    tagline: '内部节点只存分隔键，叶子链表支持范围查询',
    description: '展示阶为 4 的 B+ 树的插入、查找与范围查询：所有键都在同一层叶子节点中，内部节点只保存导航用的分隔键，叶子之间用 next 指针按序相连。',
    category: DemoCategory.structure,
    icon: Icons.hub_rounded,
    accent: DemoAccent.violet,
    builder: (_) => const BPlusTreePage(),
  ),
  AlgorithmInfo(
    id: 'red-black-tree',
    name: '红黑树',
    english: 'Red-Black Tree',
    tagline: '自平衡二叉搜索树，重着色与旋转保持黑高',
    description: '展示红黑树插入与查找：新节点染红后沿父链向上重着色，必要时左旋 / 右旋，始终满足根黑、红节点无红孩子与黑高相同。',
    category: DemoCategory.structure,
    icon: Icons.park_rounded,
    accent: DemoAccent.error,
    builder: (_) => const RedBlackTreePage(),
  ),
  AlgorithmInfo(
    id: 'bloom-filter',
    name: '布隆过滤器',
    english: 'Bloom Filter',
    tagline: '位数组 + 多个哈希函数，空间高效的概率集合',
    description: '用 m 位位数组与 k 个哈希函数判断元素是否存在：不存在一定准确，存在可能存在假阳性，展示插入、查询与误判过程。',
    category: DemoCategory.structure,
    icon: Icons.blur_on_rounded,
    accent: DemoAccent.warning,
    builder: (_) => const BloomFilterPage(),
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
  AlgorithmInfo(
    id: 'bitmask',
    name: '位掩码',
    english: 'Bitmask',
    tagline: '位运算、lowbit 与 popcount',
    description: '用一个整数的二进制位表示集合或状态，演示设置、清除、翻转、lowbit 以及统计 1 的个数等经典位运算。',
    category: DemoCategory.dp,
    icon: Icons.grid_on_rounded,
    accent: DemoAccent.primary,
    builder: (_) => const BitmaskPage(),
  ),
  // 图与路径
  _pathDemo('dijkstra', icon: Icons.route_rounded, accent: DemoAccent.primary),
  _pathDemo('astar', icon: Icons.near_me_rounded, accent: DemoAccent.tertiary),
  _pathDemo('bfs', icon: Icons.waves_rounded, accent: DemoAccent.secondary),
  _pathDemo(
    'dfs',
    icon: Icons.account_tree_outlined,
    accent: DemoAccent.orange,
  ),
  AlgorithmInfo(
    id: 'graph-structure',
    name: '图的存储结构',
    english: 'Graph Representation',
    tagline: '邻接矩阵 / 邻接表 / 边列表',
    description: '对比同一张无向带权图的三种存储方式，演示邻接矩阵、邻接表与边列表的布局和查询差异。',
    category: DemoCategory.graph,
    icon: Icons.grid_view_rounded,
    accent: DemoAccent.secondary,
    builder: (_) => const GraphStructurePage(),
  ),
  AlgorithmInfo(
    id: 'graph-traversal',
    name: '图遍历',
    english: 'Graph Traversal',
    tagline: 'BFS 队列与 DFS 递归栈',
    description: '在同一张无向图上对比广度优先搜索与深度优先搜索的访问顺序、队列与递归栈变化过程。',
    category: DemoCategory.graph,
    icon: Icons.account_tree_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const GraphTraversalPage(),
  ),
  AlgorithmInfo(
    id: 'cycle-finding',
    name: '循环查找',
    english: 'Cycle Finding',
    tagline: 'Floyd 龟兔赛跑判环',
    description: '用快慢指针判断链表 / 函数图中是否存在环，并进一步找到环的入口与环的长度。',
    category: DemoCategory.graph,
    icon: Icons.loop_rounded,
    accent: DemoAccent.violet,
    builder: (_) => const CycleFindingPage(),
  ),
  AlgorithmInfo(
    id: 'mst',
    name: '最小生成树',
    english: 'Minimum Spanning Tree',
    tagline: 'Kruskal 并查集与 Prim 扩张',
    description: '在带权无向图上对比 Kruskal（按边排序 + 并查集）与 Prim（从起点扩张）求最小生成树的过程。',
    category: DemoCategory.graph,
    icon: Icons.share_rounded,
    accent: DemoAccent.warning,
    builder: (_) => const MstPage(),
  ),
  AlgorithmInfo(
    id: 'sssp',
    name: '单源最短路径',
    english: 'Single-Source Shortest Path',
    tagline: 'Dijkstra 与 Bellman-Ford',
    description:
        '对比 Dijkstra 贪心选择与 Bellman-Ford 松弛所有边两种单源最短路径算法，展示 dist 与 prev 数组更新。',
    category: DemoCategory.graph,
    icon: Icons.alt_route_rounded,
    accent: DemoAccent.orange,
    builder: (_) => const SsspPage(),
  ),
  AlgorithmInfo(
    id: 'max-flow',
    name: '最大流',
    english: 'Maximum Flow',
    tagline: 'Edmonds-Karp 增广路',
    description: '在容量网络上用 BFS 不断寻找增广路并更新残量，演示 Edmonds-Karp 算法求最大流的过程。',
    category: DemoCategory.graph,
    icon: Icons.water_drop_rounded,
    accent: DemoAccent.primary,
    builder: (_) => const MaxFlowPage(),
  ),
  AlgorithmInfo(
    id: 'bipartite-matching',
    name: '二分图匹配',
    english: 'Bipartite Matching',
    tagline: 'Kuhn 算法寻找最大匹配',
    description: '在左右两侧顶点间用 Kuhn 增广路算法反复尝试匹配，演示每个左顶点的 DFS 搜索与增广过程。',
    category: DemoCategory.graph,
    icon: Icons.people_alt_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const BipartiteMatchingPage(),
  ),
  AlgorithmInfo(
    id: 'mvc',
    name: '最小顶点覆盖',
    english: 'Minimum Vertex Cover',
    tagline: '枚举子集，覆盖所有边',
    description: '枚举顶点子集直到找到能覆盖所有边的最小集合，并对比二分图 König 定理的多项式解法。',
    category: DemoCategory.graph,
    icon: Icons.hub_rounded,
    accent: DemoAccent.error,
    builder: (_) => const VertexCoverPage(),
  ),
  AlgorithmInfo(
    id: 'steiner-tree',
    name: 'Steiner 树',
    english: 'Steiner Tree',
    tagline: '枚举 Steiner 顶点 + Kruskal',
    description: '在允许经过额外 Steiner 顶点的条件下连通所有终端顶点，演示枚举非终端子集并求最小生成树的过程。',
    category: DemoCategory.graph,
    icon: Icons.account_tree_rounded,
    accent: DemoAccent.secondary,
    builder: (_) => const SteinerTreePage(),
  ),
  AlgorithmInfo(
    id: 'tsp',
    name: '旅行商问题',
    english: 'Travelling Salesman Problem',
    tagline: '状态压缩 DP（Held-Karp）',
    description: '用二进制位掩码记录已访问城市集合，演示 Held-Karp 状态压缩 DP 求经过所有城市恰好一次的最短回路。',
    category: DemoCategory.graph,
    icon: Icons.route_rounded,
    accent: DemoAccent.orange,
    builder: (_) => const TspPage(),
  ),
  AlgorithmInfo(
    id: 'suffix-array',
    name: '后缀数组',
    english: 'Suffix Array',
    tagline: '倍增法排序所有后缀',
    description: '用倍增法逐步扩大排序键长度，展示每轮按 (rank[i], rank[i+k]) 排序并压缩名次构建后缀数组的过程。',
    category: DemoCategory.string,
    icon: Icons.sort_by_alpha_rounded,
    accent: DemoAccent.primary,
    builder: (_) => const SuffixArrayPage(),
  ),
  AlgorithmInfo(
    id: 'suffix-tree',
    name: '后缀树',
    english: 'Suffix Tree',
    tagline: '逐字符插入所有后缀',
    description: '用朴素后缀 Trie 的逐步插入直观展示一棵后缀树的构建过程，并说明压缩后缀树与 Ukkonen 算法。',
    category: DemoCategory.string,
    icon: Icons.account_tree_rounded,
    accent: DemoAccent.tertiary,
    builder: (_) => const SuffixTreePage(),
  ),
  AlgorithmInfo(
    id: 'polygon',
    name: '计算几何',
    english: 'Computational Geometry',
    tagline: '鞋带公式面积与射线法点定位',
    description: '演示用鞋带公式逐边计算多边形面积，以及用水平射线法判断一个点是否位于多边形内部。',
    category: DemoCategory.geometry,
    icon: Icons.polyline_rounded,
    accent: DemoAccent.secondary,
    builder: (_) => const PolygonPage(),
  ),
  AlgorithmInfo(
    id: 'convex-hull',
    name: '凸包',
    english: 'Convex Hull',
    tagline: 'Andrew 单调链 + 叉积转向',
    description: '使用 Andrew 单调链算法按坐标排序后用栈维护上下凸壳，通过叉积判断转向并合并得到凸包。',
    category: DemoCategory.geometry,
    icon: Icons.pentagon_rounded,
    accent: DemoAccent.warning,
    builder: (_) => const ConvexHullPage(),
  ),
  AlgorithmInfo(
    id: 'reductions',
    name: 'NP 完全归约',
    english: 'NP-Completeness Reduction',
    tagline: '3-SAT 归约到 CLIQUE',
    description: '将 3-SAT 公式的每个文字映射为顶点并连接不冲突的文字对，演示如何通过寻找 3-clique 判定公式可满足性。',
    category: DemoCategory.theory,
    icon: Icons.psychology_rounded,
    accent: DemoAccent.error,
    builder: (_) => const ReductionPage(),
  ),
  // algorithm-visualizer 补充：排序
  _sortDemo(
    'shell-sort',
    icon: Icons.unfold_more_rounded,
    accent: DemoAccent.primary,
  ),
  _sortDemo(
    'comb-sort',
    icon: Icons.grain_rounded,
    accent: DemoAccent.secondary,
  ),
  _sortDemo(
    'cycle-sort',
    icon: Icons.loop_rounded,
    accent: DemoAccent.tertiary,
  ),
  _sortDemo(
    'pancake-sort',
    icon: Icons.restaurant_rounded,
    accent: DemoAccent.orange,
  ),
  _sortDemo(
    'counting-sort',
    icon: Icons.pin_rounded,
    accent: DemoAccent.violet,
  ),
  _sortDemo(
    'bucket-sort',
    icon: Icons.inbox_rounded,
    accent: DemoAccent.warning,
  ),
  _sortDemo(
    'radix-sort',
    icon: Icons.format_list_numbered_rounded,
    accent: DemoAccent.primary,
  ),
  _sortDemo(
    'pigeonhole-sort',
    icon: Icons.grid_view_rounded,
    accent: DemoAccent.secondary,
  ),
  // algorithm-visualizer 补充：DP / 回溯 / 贪心 / 分治 / 进阶图论 / 字符串
  ..._extraModeDemos(),
];

AlgorithmInfo _modeDemo({
  required String id,
  required String name,
  required String english,
  required String tagline,
  required String description,
  required DemoCategory category,
  required IconData icon,
  required DemoAccent accent,
  required WidgetBuilder builder,
}) {
  return AlgorithmInfo(
    id: id,
    name: name,
    english: english,
    tagline: tagline,
    description: description,
    category: category,
    icon: icon,
    accent: accent,
    builder: builder,
  );
}

List<AlgorithmInfo> _extraModeDemos() {
  final demos = <AlgorithmInfo>[];
  for (final mode in NumberDpMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，逐步展示状态定义、转移顺序与最终答案。',
        category: DemoCategory.dp,
        icon: Icons.functions_rounded,
        accent: DemoAccent.primary,
        builder: (_) => NumberDpPage(initialMode: mode),
      ),
    );
  }
  for (final mode in TableDpMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，在二维表格中逐格填充并追踪依赖关系。',
        category: DemoCategory.dp,
        icon: Icons.table_chart_rounded,
        accent: DemoAccent.tertiary,
        builder: (_) => TableDpPage(initialMode: mode),
      ),
    );
  }
  for (final mode in ArrayDpMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，在数组上逐步维护状态与最优解。',
        category: DemoCategory.dp,
        icon: Icons.show_chart_rounded,
        accent: DemoAccent.secondary,
        builder: (_) => ArrayDpPage(initialMode: mode),
      ),
    );
  }
  for (final mode in BacktrackingMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，逐步展示选择、剪枝与回溯撤销的过程。',
        category: DemoCategory.recursion,
        icon: Icons.alt_route_rounded,
        accent: DemoAccent.orange,
        builder: (_) => BacktrackingPage(initialMode: mode),
      ),
    );
  }
  for (final mode in GreedyMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，比较候选的局部最优并累计全局收益。',
        category: DemoCategory.theory,
        icon: Icons.trending_up_rounded,
        accent: DemoAccent.warning,
        builder: (_) => GreedyPage(initialMode: mode),
      ),
    );
  }
  for (final mode in DivideConquerMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，展示拆分、递归求解与合并结果的全过程。',
        category: DemoCategory.theory,
        icon: Icons.call_split_rounded,
        accent: DemoAccent.violet,
        builder: (_) => DivideConquerPage(initialMode: mode),
      ),
    );
  }
  for (final mode in AdvancedGraphMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，在图结构上逐步更新辅助数组与结果。',
        category: DemoCategory.graph,
        icon: Icons.hub_outlined,
        accent: DemoAccent.primary,
        builder: (_) => AdvancedGraphPage(initialMode: mode),
      ),
    );
  }
  for (final mode in StringExtraMode.values) {
    demos.add(
      _modeDemo(
        id: mode.id,
        name: mode.label,
        english: mode.english,
        tagline: mode.tagline,
        description: '${mode.tagline}，展示字符串算法中每一步指针与状态的变化。',
        category: DemoCategory.string,
        icon: Icons.text_fields_rounded,
        accent: DemoAccent.secondary,
        builder: (_) => StringExtraPage(initialMode: mode),
      ),
    );
  }
  return demos;
}

/// 按稳定 id 查找演示。
final Map<String, AlgorithmInfo> demoById = <String, AlgorithmInfo>{
  for (final demo in kDemos) demo.id: demo,
};

/// 某个分类下的演示。
List<AlgorithmInfo> demosInCategory(DemoCategory category) =>
    kDemos.where((demo) => demo.category == category).toList(growable: false);
