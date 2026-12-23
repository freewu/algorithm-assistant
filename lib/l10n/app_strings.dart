import 'app_language.dart';

/// 当前生效的界面语言。
AppLanguage _currentLanguage = AppLanguage.zhHans;

AppLanguage get appLanguage => _currentLanguage;

/// 切换当前语言（只改数据，重建由调用方负责）。
void applyAppLanguage(AppLanguage language) => _currentLanguage = language;

/// 当前语言的界面文案实现。
AppStrings get appTexts => AppStrings.of(_currentLanguage);

/// 界面文案全集。每种语言一份实现，缺失的条目使用默认回落。
abstract class AppStrings {
  const AppStrings();

  static AppStrings of(AppLanguage language) => switch (language) {
    AppLanguage.zhHans => const _ZhHans(),
    AppLanguage.zhHant => const _ZhHant(),
    AppLanguage.en => const _En(),
    AppLanguage.ja => const _Ja(),
    AppLanguage.es => const _Es(),
  };

  String get appTitle;
  String get appSubtitle;
  String get navDemos;
  String get navTemplates;
  String get navSettings;

  String get demosTitle;
  String get demosOffline;
  String get demosPinned;
  String get demosOthers;
  String get demosAll;
  String get demosEmpty;
  String get demoPin;
  String get demoUnpin;
  String demoPinLimit(int limit);
  String demosCount(int count);
  String pinnedCount(int count, int limit);

  String get templatesTitle;
  String get templatesSubtitle;
  String get templatesSearchHint;
  String get templatesEmpty;
  String get templatesLanguage;
  String get templatesCopy;
  String get templatesCopied;
  String get templatesOpenDemo;
  String get templatesShowCode;
  String get templatesHideCode;
  String get templatesLines;
  String templatesCount(int count);

  String get settingsTitle;
  String get settingsSubtitle;
  String get settingsAppearance;
  String get settingsThemeMode;
  String get settingsLanguage;
  String get settingsLanguageHint;
  String get settingsAppearanceHint;
  String get settingsDemoPrefs;
  String get settingsDemoSpeed;
  String get settingsDemoSize;
  String get settingsDemoPrefsHint;
  String get settingsPinned;
  String get settingsPinnedLimit;
  String pinnedLimitOption(int limit);
  String get settingsPinnedHint;
  String get settingsTemplate;
  String get settingsTemplateHint;
  String get settingsAbout;
  String get settingsReset;
  String get settingsResetConfirm;
  String get settingsResetDone;
  String get cancel;
  String get confirm;
  String get aboutDescription;
  String get aboutVersion;
  String get aboutRepo;
  String get aboutRepoAction;
  String get aboutLinkCopied;
  String get settingsFootnote;

  String get play;
  String get pause;
  String get step;
  String get prevStep;
  String get nextStep;
  String get reset;
  String get random;
  String get clear;
  String get run;
  String get speed;
  String get size;
  String get customInput;
  String get apply;
  String get pseudoCode;
  String get complexity;
  String get legend;
  String get progress;
  String get inputInvalid;
  String get noData;
  String get cannotUndo;
  String get visualization;
  String get controls;
  String get operations;
  String aboutTitle(String name);

  String get themeSystem;
  String get themeLight;
  String get themeDark;
  String get trayShowWindow;
  String get trayHideWindow;
  String get trayAppearance;
  String get trayLanguage;
  String get trayQuit;

  /// 演示 / 模板元数据等可延迟翻译的内容。
  String content(String key, String fallback) => fallback;
}

class _ZhHans extends AppStrings {
  const _ZhHans();

  @override
  String get appTitle => '算法助手';
  @override
  String get appSubtitle => '算法演示 · 代码模板 · 学习助手';
  @override
  String get navDemos => '演示';
  @override
  String get navTemplates => '模板';
  @override
  String get navSettings => '设置';

  @override
  String get demosTitle => '算法演示';
  @override
  String get demosOffline => '全部离线运行';
  @override
  String get demosPinned => '置顶演示';
  @override
  String get demosOthers => '全部演示';
  @override
  String get demosAll => '全部';
  @override
  String get demosEmpty => '没有符合条件的演示';
  @override
  String get demoPin => '置顶';
  @override
  String get demoUnpin => '取消置顶';
  @override
  String demoPinLimit(int limit) => '置顶已满，最多可置顶 $limit 个，可在设置中调整上限';
  @override
  String demosCount(int count) => '$count 个演示';
  @override
  String pinnedCount(int count, int limit) => '已置顶 $count / $limit';

  @override
  String get templatesTitle => '代码模板';
  @override
  String get templatesSubtitle => '常用算法实现，即拿即用';
  @override
  String get templatesSearchHint => '搜索算法名称或关键字';
  @override
  String get templatesEmpty => '没有匹配的模板';
  @override
  String get templatesLanguage => '语言';
  @override
  String get templatesCopy => '复制代码';
  @override
  String get templatesCopied => '代码已复制到剪贴板';
  @override
  String get templatesOpenDemo => '查看演示';
  @override
  String get templatesShowCode => '查看代码';
  @override
  String get templatesHideCode => '收起代码';
  @override
  String get templatesLines => '行';
  @override
  String templatesCount(int count) => '$count 个模板';

  @override
  String get settingsTitle => '设置';
  @override
  String get settingsSubtitle => '主题、语言、演示偏好与关于';
  @override
  String get settingsAppearance => '外观';
  @override
  String get settingsThemeMode => '主题模式';
  @override
  String get settingsLanguage => '界面语言';
  @override
  String get settingsLanguageHint => '选择后立即切换界面语言并同步到托盘菜单。';
  @override
  String get settingsAppearanceHint => '切换浅色 / 深色配色与界面语言，所有页面即时生效。';
  @override
  String get settingsDemoPrefs => '演示偏好';
  @override
  String get settingsDemoSpeed => '默认播放速度';
  @override
  String get settingsDemoSize => '默认数据规模';
  @override
  String get settingsDemoPrefsHint => '新建排序 / 查找演示时使用，演示页内仍可随时调整。';
  @override
  String get settingsPinned => '置顶演示';
  @override
  String get settingsPinnedLimit => '置顶数量上限';
  @override
  String pinnedLimitOption(int limit) => '$limit 个';
  @override
  String get settingsPinnedHint => '演示卡片右上角的图钉可以置顶常用算法，置顶项排在演示页最前面。';
  @override
  String get settingsTemplate => '模板默认语言';
  @override
  String get settingsTemplateHint => '打开模板页时默认选中的编程语言。';
  @override
  String get settingsAbout => '关于';
  @override
  String get settingsReset => '恢复默认设置';
  @override
  String get settingsResetConfirm => '确定要恢复默认设置吗？置顶、主题、语言与演示偏好都会被重置。';
  @override
  String get settingsResetDone => '已恢复默认设置';
  @override
  String get cancel => '取消';
  @override
  String get confirm => '确定';
  @override
  String get aboutDescription =>
      '算法助手是一个离线算法学习工具：通过分步动画演示经典算法的执行过程，'
      '同步高亮伪代码与复杂度信息，并提供多语言参考实现模板。';
  @override
  String get aboutVersion => '版本';
  @override
  String get aboutRepo => '仓库';
  @override
  String get aboutRepoAction => '复制仓库地址';
  @override
  String get aboutLinkCopied => '仓库地址已复制';
  @override
  String get settingsFootnote => '全部计算与演示均在本地完成';

  @override
  String get play => '播放';
  @override
  String get pause => '暂停';
  @override
  String get step => '单步';
  @override
  String get prevStep => '上一步';
  @override
  String get nextStep => '下一步';
  @override
  String get reset => '重置';
  @override
  String get random => '随机';
  @override
  String get clear => '清除';
  @override
  String get run => '运行';
  @override
  String get speed => '速度';
  @override
  String get size => '大小';
  @override
  String get customInput => '自定义输入（逗号或空格分隔）';
  @override
  String get apply => '应用';
  @override
  String get pseudoCode => '伪代码';
  @override
  String get complexity => '复杂度';
  @override
  String get legend => '图例';
  @override
  String get progress => '进度';
  @override
  String get inputInvalid => '请输入至少 2 个有效数字';
  @override
  String get noData => '还没有数据';
  @override
  String get cannotUndo => '已经回到起点';
  @override
  String get visualization => '可视化';
  @override
  String get controls => '控制';
  @override
  String get operations => '操作';
  @override
  String aboutTitle(String name) => '关于 $name';

  @override
  String get themeSystem => '跟随系统';
  @override
  String get themeLight => '浅色';
  @override
  String get themeDark => '深色';
  @override
  String get trayShowWindow => '显示主窗口';
  @override
  String get trayHideWindow => '隐藏主窗口';
  @override
  String get trayAppearance => '外观';
  @override
  String get trayLanguage => '语言';
  @override
  String get trayQuit => '退出';
}

class _ZhHant extends AppStrings {
  const _ZhHant();

  @override
  String get appTitle => '演算法助手';
  @override
  String get appSubtitle => '演算法演示 · 程式碼範本 · 學習助手';
  @override
  String get navDemos => '演示';
  @override
  String get navTemplates => '範本';
  @override
  String get navSettings => '設定';

  @override
  String get demosTitle => '演算法演示';
  @override
  String get demosOffline => '全部離線執行';
  @override
  String get demosPinned => '置頂演示';
  @override
  String get demosOthers => '全部演示';
  @override
  String get demosAll => '全部';
  @override
  String get demosEmpty => '沒有符合條件的演示';
  @override
  String get demoPin => '置頂';
  @override
  String get demoUnpin => '取消置頂';
  @override
  String demoPinLimit(int limit) => '置頂已滿，最多可置頂 $limit 個，可在設定中調整上限';
  @override
  String demosCount(int count) => '$count 個演示';
  @override
  String pinnedCount(int count, int limit) => '已置頂 $count / $limit';

  @override
  String get templatesTitle => '程式碼範本';
  @override
  String get templatesSubtitle => '常用演算法實作，即拿即用';
  @override
  String get templatesSearchHint => '搜尋演算法名稱或關鍵字';
  @override
  String get templatesEmpty => '沒有符合的範本';
  @override
  String get templatesLanguage => '語言';
  @override
  String get templatesCopy => '複製程式碼';
  @override
  String get templatesCopied => '程式碼已複製到剪貼簿';
  @override
  String get templatesOpenDemo => '查看演示';
  @override
  String get templatesShowCode => '查看程式碼';
  @override
  String get templatesHideCode => '收起程式碼';
  @override
  String get templatesLines => '行';
  @override
  String templatesCount(int count) => '$count 個範本';

  @override
  String get settingsTitle => '設定';
  @override
  String get settingsSubtitle => '主題、語言、演示偏好與關於';
  @override
  String get settingsAppearance => '外觀';
  @override
  String get settingsThemeMode => '主題模式';
  @override
  String get settingsLanguage => '介面語言';
  @override
  String get settingsLanguageHint => '選擇後立即切換介面語言並同步到托盤選單。';
  @override
  String get settingsAppearanceHint => '切換淺色 / 深色配色與介面語言，所有頁面即時生效。';
  @override
  String get settingsDemoPrefs => '演示偏好';
  @override
  String get settingsDemoSpeed => '預設播放速度';
  @override
  String get settingsDemoSize => '預設資料規模';
  @override
  String get settingsDemoPrefsHint => '新建排序 / 搜尋演示時使用，演示頁內仍可隨時調整。';
  @override
  String get settingsPinned => '置頂演示';
  @override
  String get settingsPinnedLimit => '置頂數量上限';
  @override
  String pinnedLimitOption(int limit) => '$limit 個';
  @override
  String get settingsPinnedHint => '演示卡片右上角的圖釘可以置頂常用演算法，置頂項排在演示頁最前面。';
  @override
  String get settingsTemplate => '範本預設語言';
  @override
  String get settingsTemplateHint => '開啟範本頁時預設選中的程式語言。';
  @override
  String get settingsAbout => '關於';
  @override
  String get settingsReset => '恢復預設設定';
  @override
  String get settingsResetConfirm => '確定要恢復預設設定嗎？置頂、主題、語言與演示偏好都會被重置。';
  @override
  String get settingsResetDone => '已恢復預設設定';
  @override
  String get cancel => '取消';
  @override
  String get confirm => '確定';
  @override
  String get aboutDescription =>
      '演算法助手是一個離線演算法學習工具：透過分步動畫演示經典演算法的執行過程，'
      '同步高亮虛擬碼與複雜度資訊，並提供多語言參考實作範本。';
  @override
  String get aboutVersion => '版本';
  @override
  String get aboutRepo => '倉庫';
  @override
  String get aboutRepoAction => '複製倉庫網址';
  @override
  String get aboutLinkCopied => '倉庫網址已複製';
  @override
  String get settingsFootnote => '全部計算與演示均在本機完成';

  @override
  String get play => '播放';
  @override
  String get pause => '暫停';
  @override
  String get step => '單步';
  @override
  String get prevStep => '上一步';
  @override
  String get nextStep => '下一步';
  @override
  String get reset => '重設';
  @override
  String get random => '隨機';
  @override
  String get clear => '清除';
  @override
  String get run => '執行';
  @override
  String get speed => '速度';
  @override
  String get size => '大小';
  @override
  String get customInput => '自訂輸入（逗號或空格分隔）';
  @override
  String get apply => '套用';
  @override
  String get pseudoCode => '虛擬碼';
  @override
  String get complexity => '複雜度';
  @override
  String get legend => '圖例';
  @override
  String get progress => '進度';
  @override
  String get inputInvalid => '請輸入至少 2 個有效數字';
  @override
  String get noData => '還沒有資料';
  @override
  String get cannotUndo => '已經回到起點';
  @override
  String get visualization => '視覺化';
  @override
  String get controls => '控制';
  @override
  String get operations => '操作';
  @override
  String aboutTitle(String name) => '關於 $name';

  @override
  String get themeSystem => '跟隨系統';
  @override
  String get themeLight => '淺色';
  @override
  String get themeDark => '深色';
  @override
  String get trayShowWindow => '顯示主視窗';
  @override
  String get trayHideWindow => '隱藏主視窗';
  @override
  String get trayAppearance => '外觀';
  @override
  String get trayLanguage => '語言';
  @override
  String get trayQuit => '結束';
}

const Map<String, String> _enContent = <String, String>{
  'category.sort': 'Sorting',
  'category.search': 'Search',
  'category.structure': 'Data Structures',
  'category.recursion': 'Recursion & Backtracking',
  'category.dp': 'Dynamic Programming',
  'category.graph': 'Graphs & Paths',
  'demo.name.bubble-sort': 'Bubble Sort',
  'demo.tagline.bubble-sort':
      'Compare neighbors; the largest value bubbles to the end each round',
  'demo.description.bubble-sort': 'Repeatedly traverse the array, compare adjacent items and swap them when out of order; after each pass the maximum settles at the end.',
  'demo.name.selection-sort': 'Selection Sort',
  'demo.tagline.selection-sort': 'Pick the minimum each round; fewest swaps',
  'demo.description.selection-sort': 'Each round selects the smallest element from the unsorted range and appends it to the sorted prefix.',
  'demo.name.insertion-sort': 'Insertion Sort',
  'demo.tagline.insertion-sort':
      'Insert into the sorted prefix; near-linear on almost sorted data',
  'demo.description.insertion-sort': 'Take elements one by one and insert them into the sorted left part, shifting larger elements to make room.',
  'demo.name.merge-sort': 'Merge Sort',
  'demo.tagline.merge-sort': 'Divide, sort and merge; stable O(n log n)',
  'demo.description.merge-sort': 'Recursively split the array into halves, sort each half, then merge the two sorted halves.',
  'demo.name.quick-sort': 'Quick Sort',
  'demo.tagline.quick-sort':
      'Partition around a pivot; great average performance',
  'demo.description.quick-sort': 'Choose a pivot, partition into smaller and larger parts, then recursively sort both sides.',
  'demo.name.heap-sort': 'Heap Sort',
  'demo.tagline.heap-sort': 'In-place max-heap sort; worst case O(n log n)',
  'demo.description.heap-sort': 'Build a max heap, then repeatedly swap the root to the end and sift down.',
  'demo.name.binary-search': 'Binary Search',
  'demo.tagline.binary-search': 'Halve the range each comparison, O(log n)',
  'demo.description.binary-search': 'On a sorted array, compare the middle element with the target and discard half the range.',
  'demo.name.linear-search': 'Linear Search',
  'demo.tagline.linear-search': 'Scan one by one; no sorted input required',
  'demo.description.linear-search': 'Compare from the first element until the target is found or the array ends.',
  'demo.name.stack': 'Stack',
  'demo.tagline.stack': 'LIFO: push, pop and peek the top',
  'demo.description.stack': 'Elements are pushed and popped only at the top; watch the full push and pop sequence.',
  'demo.name.queue': 'Queue',
  'demo.tagline.queue': 'FIFO: enqueue, dequeue and peek the front',
  'demo.description.queue': 'Enqueue at the rear and dequeue from the front while the front and rear pointers move.',
  'demo.name.linked-list': 'Linked List',
  'demo.tagline.linked-list': 'Nodes and pointers: insert, search and delete',
  'demo.description.linked-list': 'A linear structure linked by pointers; watch how pointers change during insertion, search and deletion.',
  'demo.name.bst': 'Binary Search Tree',
  'demo.tagline.bst': 'Left smaller, right larger: insert, search and delete',
  'demo.description.bst': 'A binary tree where all left subtree keys are smaller and right subtree keys larger; insert, find and delete nodes.',
  'demo.name.binary-heap': 'Binary Heap',
  'demo.tagline.binary-heap': 'Complete binary tree: sift up and extract max',
  'demo.description.binary-heap': 'An array-backed complete binary tree showing sift-up on insert and sift-down after extracting the root.',
  'demo.name.hanoi': 'Tower of Hanoi',
  'demo.tagline.hanoi': 'Recursive disk moves in 2ⁿ - 1 steps',
  'demo.description.hanoi': 'Move all disks to another peg using an auxiliary peg, one disk at a time and never a larger disk on a smaller one.',
  'demo.name.n-queens': 'N-Queens',
  'demo.tagline.n-queens':
      'Backtracking search placing non-attacking queens row by row',
  'demo.description.n-queens': 'Place N queens on an N×N board so none attack each other; watch row-by-row placement, conflict checks and backtracking.',
  'demo.name.knapsack': '0/1 Knapsack',
  'demo.tagline.knapsack':
      'Fill the DP table cell by cell, then backtrack chosen items',
  'demo.description.knapsack': 'Choose each item at most once to maximize value within capacity; visualize the DP table and optimal backtracking.',
  'demo.name.dijkstra': 'Dijkstra',
  'demo.tagline.dijkstra':
      'Always expand the node with the smallest current distance',
  'demo.description.dijkstra': 'Use a priority queue to repeatedly take the closest node and relax its neighbors, finding single-source shortest paths.',
  'demo.name.astar': 'A* Search',
  'demo.tagline.astar': 'f = g + h; Manhattan heuristic speeds up pathfinding',
  'demo.description.astar': 'Guide best-first search with f = g + h so the target is reached with fewer explored cells.',
  'demo.name.bfs': 'BFS',
  'demo.tagline.bfs':
      'Expand layer by layer with a queue for unweighted shortest paths',
  'demo.description.bfs': 'Explore the grid in layers using a queue; the first arrival at the target is the shortest path.',
  'demo.name.dfs': 'DFS',
  'demo.tagline.dfs':
      'Go deep with a stack, then backtrack to explore branches',
  'demo.description.dfs': 'Explore one direction as far as possible with a stack, backtracking when stuck.',
  'template.title.bubble-sort': 'Bubble Sort',
  'template.summary.bubble-sort': 'Compare and swap neighbors with an early-exit optimization; average O(n²), space O(1).',
  'template.title.quick-sort': 'Quick Sort',
  'template.summary.quick-sort':
      'Lomuto partition plus recursion; average O(n log n), in-place sorting.',
  'template.title.merge-sort': 'Merge Sort',
  'template.summary.merge-sort':
      'Divide then merge; stable O(n log n) with O(n) auxiliary space.',
  'template.title.binary-search': 'Binary Search',
  'template.summary.binary-search':
      'Halve the interval on a sorted array each step; O(log n) time.',
  'template.title.bfs-grid': 'BFS Grid Shortest Path',
  'template.summary.bfs-grid': 'Expand layer by layer with a queue; 1 = wall, 0 = open cell; returns the fewest steps from start to end.',
  'template.title.dijkstra': 'Dijkstra',
  'template.summary.dijkstra': 'A priority queue extracts the closest node and relaxes neighbors for non-negative single-source shortest paths.',
  'template.title.knapsack': '0/1 Knapsack',
  'template.summary.knapsack': 'Fill a 2D dp table where dp[i][w] is the best value using the first i items with capacity w.',
  'template.title.n-queens': 'N-Queens',
  'template.summary.n-queens': 'Place queens row by row with column and diagonal conflict checks; backtrack to count all solutions.',
  'template.title.hanoi': 'Tower of Hanoi',
  'template.summary.hanoi': 'Move n disks to the target peg using a spare peg in 2ⁿ - 1 steps; a classic recursion example.',
  'category.string': 'Strings',
  'category.geometry': 'Geometry',
  'category.theory': 'Algorithm Theory',
  'demo.name.dynamic-array': 'Dynamic Array',
  'demo.tagline.dynamic-array': 'Contiguous memory with automatic resizing',
  'demo.description.dynamic-array': 'Store elements in contiguous memory and watch indexed access, append, insert, delete and doubling when capacity runs out.',
  'demo.name.deque': 'Deque',
  'demo.tagline.deque': 'Push and pop at both ends',
  'demo.description.deque': 'A linear structure supporting insertion and deletion at both front and back, showing push_front, push_back, pop_front and pop_back.',
  'demo.name.doubly-linked-list': 'Doubly Linked List',
  'demo.tagline.doubly-linked-list':
      'Prev/next pointers and bidirectional traversal',
  'demo.description.doubly-linked-list': 'Each node stores both predecessor and successor pointers; watch pointer updates during head/tail insertion, deletion and search.',
  'demo.name.hash-table': 'Hash Table',
  'demo.tagline.hash-table': 'Hash function + separate chaining',
  'demo.description.hash-table': 'Map keys to buckets with h(k) = k mod m, resolve collisions with separate chaining, and show insert, search and delete.',
  'demo.name.union-find': 'Union-Find (DSU)',
  'demo.tagline.union-find': 'Path compression + union by size',
  'demo.description.union-find': 'Maintain disjoint sets while demonstrating path compression in find, union by size and the number of connected components.',
  'demo.name.fenwick-tree': 'Fenwick Tree',
  'demo.tagline.fenwick-tree': 'Point update + prefix sum in O(log n)',
  'demo.description.fenwick-tree': 'Jump between indices using lowbit to visualize O(log n) point additions and prefix-sum queries on a tree-shaped array.',
  'demo.name.segment-tree': 'Segment Tree',
  'demo.tagline.segment-tree': 'Range query + point update in O(log n)',
  'demo.description.segment-tree': 'Maintain range information in a complete binary tree and watch range sums split downward and updates merge upward.',
  'demo.name.avl-tree': 'AVL Tree',
  'demo.tagline.avl-tree': 'Self-balancing BST with four rotations',
  'demo.description.avl-tree': 'Keep the height difference of left and right subtrees within 1 using LL, LR, RL and RR rotations during insertion.',
  'demo.name.bitmask': 'Bitmask',
  'demo.tagline.bitmask': 'Bit operations, lowbit and popcount',
  'demo.description.bitmask': 'Represent sets or states with bits of an integer: setting, clearing, flipping, lowbit and counting set bits.',
  'demo.name.graph-structure': 'Graph Representation',
  'demo.tagline.graph-structure': 'Adjacency matrix / list / edge list',
  'demo.description.graph-structure': 'Compare three representations of the same undirected weighted graph: adjacency matrix, adjacency list and edge list.',
  'demo.name.graph-traversal': 'Graph Traversal',
  'demo.tagline.graph-traversal': 'BFS queue and DFS recursion stack',
  'demo.description.graph-traversal': 'Compare breadth-first and depth-first traversal on the same undirected graph, including visit order, queue and recursion stack.',
  'demo.name.cycle-finding': 'Cycle Finding',
  'demo.tagline.cycle-finding': 'Floyd tortoise and hare cycle detection',
  'demo.description.cycle-finding': 'Use fast and slow pointers to detect a cycle in a linked list or functional graph, then find the cycle entry and length.',
  'demo.name.mst': 'Minimum Spanning Tree',
  'demo.tagline.mst': 'Kruskal with DSU and Prim expansion',
  'demo.description.mst': 'Compare Kruskal (sort edges + DSU) and Prim (grow from a start vertex) for finding a minimum spanning tree of a weighted graph.',
  'demo.name.sssp': 'Single-Source Shortest Path',
  'demo.tagline.sssp': 'Dijkstra and Bellman-Ford',
  'demo.description.sssp': 'Compare greedy Dijkstra with Bellman-Ford edge relaxation, showing how dist and prev arrays update step by step.',
  'demo.name.max-flow': 'Maximum Flow',
  'demo.tagline.max-flow': 'Edmonds-Karp augmenting paths',
  'demo.description.max-flow': 'Repeatedly find augmenting paths with BFS on a capacity network and update residual capacities in Edmonds-Karp.',
  'demo.name.bipartite-matching': 'Bipartite Matching',
  'demo.tagline.bipartite-matching': 'Kuhn augmenting path algorithm',
  'demo.description.bipartite-matching': 'Try to match each left vertex using Kuhn DFS augmenting paths and watch the search and augmentation process.',
  'demo.name.mvc': 'Minimum Vertex Cover',
  'demo.tagline.mvc': 'Enumerate subsets to cover every edge',
  'demo.description.mvc': 'Enumerate vertex subsets until finding a minimum set covering every edge, and relate it to the Konig theorem for bipartite graphs.',
  'demo.name.steiner-tree': 'Steiner Tree',
  'demo.tagline.steiner-tree': 'Enumerate Steiner vertices + Kruskal',
  'demo.description.steiner-tree': 'Connect all terminals while allowing extra Steiner vertices; enumerate non-terminal subsets and compute an MST for each subset.',
  'demo.name.tsp': 'Travelling Salesman Problem',
  'demo.tagline.tsp': 'Bitmask DP (Held-Karp)',
  'demo.description.tsp': 'Use a bitmask DP to record visited cities and compute the shortest tour visiting every city exactly once with Held-Karp.',
  'demo.name.suffix-array': 'Suffix Array',
  'demo.tagline.suffix-array': 'Doubling method for sorting suffixes',
  'demo.description.suffix-array': 'Double the sorting key length each round, sorting by (rank[i], rank[i+k]) and compressing ranks to build the suffix array.',
  'demo.name.suffix-tree': 'Suffix Tree',
  'demo.tagline.suffix-tree': 'Insert every suffix character by character',
  'demo.description.suffix-tree': 'Build a naive suffix trie step by step to visualize a suffix tree, then explain compressed suffix trees and Ukkonen algorithm.',
  'demo.name.polygon': 'Computational Geometry',
  'demo.tagline.polygon': 'Shoelace area and ray casting point test',
  'demo.description.polygon': 'Compute polygon area edge by edge with the shoelace formula, and test whether a query point lies inside using horizontal ray casting.',
  'demo.name.convex-hull': 'Convex Hull',
  'demo.tagline.convex-hull': 'Andrew monotone chain with cross products',
  'demo.description.convex-hull': 'Sort points, maintain lower and upper hulls with a stack, decide turns with cross products and merge to obtain the convex hull.',
  'demo.name.reductions': 'NP-Completeness Reduction',
  'demo.tagline.reductions': 'Reduce 3-SAT to CLIQUE',
  'demo.description.reductions': 'Map each literal of a 3-SAT formula to a vertex and connect compatible literal pairs to decide satisfiability by finding a 3-clique.',
};

class _En extends AppStrings {
  const _En();

  @override
  String get appTitle => 'Algorithm Assistant';
  @override
  String get appSubtitle =>
      'Algorithm demos · Code templates · Learning helper';
  @override
  String get navDemos => 'Demos';
  @override
  String get navTemplates => 'Templates';
  @override
  String get navSettings => 'Settings';

  @override
  String get demosTitle => 'Algorithm Demos';
  @override
  String get demosOffline => 'Works fully offline';
  @override
  String get demosPinned => 'Pinned Demos';
  @override
  String get demosOthers => 'All Demos';
  @override
  String get demosAll => 'All';
  @override
  String get demosEmpty => 'No matching demos';
  @override
  String get demoPin => 'Pin';
  @override
  String get demoUnpin => 'Unpin';
  @override
  String demoPinLimit(int limit) =>
      'Pin limit reached ($limit max). Change it in Settings.';
  @override
  String demosCount(int count) => '$count demos';
  @override
  String pinnedCount(int count, int limit) => 'Pinned $count / $limit';

  @override
  String get templatesTitle => 'Code Templates';
  @override
  String get templatesSubtitle =>
      'Ready-to-use implementations of common algorithms';
  @override
  String get templatesSearchHint => 'Search algorithm name or keyword';
  @override
  String get templatesEmpty => 'No matching templates';
  @override
  String get templatesLanguage => 'Language';
  @override
  String get templatesCopy => 'Copy code';
  @override
  String get templatesCopied => 'Code copied to clipboard';
  @override
  String get templatesOpenDemo => 'Open demo';
  @override
  String get templatesShowCode => 'Show code';
  @override
  String get templatesHideCode => 'Hide code';
  @override
  String get templatesLines => 'lines';
  @override
  String templatesCount(int count) => '$count templates';

  @override
  String get settingsTitle => 'Settings';
  @override
  String get settingsSubtitle => 'Theme, language, demo preferences and about';
  @override
  String get settingsAppearance => 'Appearance';
  @override
  String get settingsThemeMode => 'Theme mode';
  @override
  String get settingsLanguage => 'Interface language';
  @override
  String get settingsLanguageHint =>
      'Switches the interface immediately and syncs the tray menu.';
  @override
  String get settingsAppearanceHint =>
      'Switch light / dark colors and interface language instantly across all pages.';
  @override
  String get settingsDemoPrefs => 'Demo preferences';
  @override
  String get settingsDemoSpeed => 'Default playback speed';
  @override
  String get settingsDemoSize => 'Default data size';
  @override
  String get settingsDemoPrefsHint =>
      'Used when opening sorting / search demos; adjustable inside each demo.';
  @override
  String get settingsPinned => 'Pinned demos';
  @override
  String get settingsPinnedLimit => 'Pin limit';
  @override
  String pinnedLimitOption(int limit) => '$limit';
  @override
  String get settingsPinnedHint =>
      'Use the pin icon on a demo card to keep favorite algorithms at the top of the list.';
  @override
  String get settingsTemplate => 'Default template language';
  @override
  String get settingsTemplateHint =>
      'Programming language selected when opening the Templates page.';
  @override
  String get settingsAbout => 'About';
  @override
  String get settingsReset => 'Reset to defaults';
  @override
  String get settingsResetConfirm =>
      'Reset all settings? Pins, theme, language and demo preferences will be restored.';
  @override
  String get settingsResetDone => 'Settings restored to defaults';
  @override
  String get cancel => 'Cancel';
  @override
  String get confirm => 'Confirm';
  @override
  String get aboutDescription =>
      'Algorithm Assistant is an offline learning tool: it animates classic algorithms step by step, '
      'highlights pseudocode and complexity, and provides multi-language reference templates.';
  @override
  String get aboutVersion => 'Version';
  @override
  String get aboutRepo => 'Repository';
  @override
  String get aboutRepoAction => 'Copy repository URL';
  @override
  String get aboutLinkCopied => 'Repository URL copied';
  @override
  String get settingsFootnote => 'All computations and demos run locally';

  @override
  String get play => 'Play';
  @override
  String get pause => 'Pause';
  @override
  String get step => 'Step';
  @override
  String get prevStep => 'Previous';
  @override
  String get nextStep => 'Next';
  @override
  String get reset => 'Reset';
  @override
  String get random => 'Random';
  @override
  String get clear => 'Clear';
  @override
  String get run => 'Run';
  @override
  String get speed => 'Speed';
  @override
  String get size => 'Size';
  @override
  String get customInput => 'Custom input (comma or space separated)';
  @override
  String get apply => 'Apply';
  @override
  String get pseudoCode => 'Pseudocode';
  @override
  String get complexity => 'Complexity';
  @override
  String get legend => 'Legend';
  @override
  String get progress => 'Progress';
  @override
  String get inputInvalid => 'Enter at least 2 valid numbers';
  @override
  String get noData => 'No data yet';
  @override
  String get cannotUndo => 'Already at the start';
  @override
  String get visualization => 'Visualization';
  @override
  String get controls => 'Controls';
  @override
  String get operations => 'Operations';
  @override
  String aboutTitle(String name) => 'About $name';

  @override
  String get themeSystem => 'Follow system';
  @override
  String get themeLight => 'Light';
  @override
  String get themeDark => 'Dark';
  @override
  String get trayShowWindow => 'Show main window';
  @override
  String get trayHideWindow => 'Hide main window';
  @override
  String get trayAppearance => 'Appearance';
  @override
  String get trayLanguage => 'Language';
  @override
  String get trayQuit => 'Quit';

  @override
  String content(String key, String fallback) => _enContent[key] ?? fallback;
}

const Map<String, String> _jaContent = <String, String>{
  'category.sort': 'ソート',
  'category.search': '探索',
  'category.structure': 'データ構造',
  'category.recursion': '再帰とバックトラック',
  'category.dp': '動的計画法',
  'category.graph': 'グラフと経路',
  'demo.name.bubble-sort': 'バブルソート',
  'demo.tagline.bubble-sort': '隣り合う要素を比較し、最大値を末尾へ浮かび上がらせる',
  'demo.description.bubble-sort': '配列を繰り返し走査し、隣り合う要素を比較して順序が逆なら交換します。',
  'demo.name.selection-sort': '選択ソート',
  'demo.tagline.selection-sort': '毎回最小値を選んで交換回数を抑える',
  'demo.description.selection-sort': '未整列区間から最小要素を選び、整列済み末尾へ追加します。',
  'demo.name.insertion-sort': '挿入ソート',
  'demo.tagline.insertion-sort': '整列済み領域へ挿入、ほぼ整列済みなら線形に近い',
  'demo.description.insertion-sort': '要素を順に取り出し、左側の整列済み区間の適切な位置へ挿入します。',
  'demo.name.merge-sort': 'マージソート',
  'demo.tagline.merge-sort': '分割してマージ、安定な O(n log n)',
  'demo.description.merge-sort': '配列を再帰的に半分に分け、整列した2つの部分列をマージします。',
  'demo.name.quick-sort': 'クイックソート',
  'demo.tagline.quick-sort': 'ピボットで分割、平均性能が高い',
  'demo.description.quick-sort': 'ピボットを基準に小さい側と大きい側へ分割し、左右を再帰的に整列します。',
  'demo.name.heap-sort': 'ヒープソート',
  'demo.tagline.heap-sort': '最大ヒープでインプレース整列、最悪も O(n log n)',
  'demo.description.heap-sort': '最大ヒープを構築し、根を末尾へ交換しながら再調整します。',
  'demo.name.binary-search': '二分探索',
  'demo.tagline.binary-search': '比較ごとに範囲を半分に、O(log n)',
  'demo.description.binary-search': '整列済み配列で中央値と目標を比較し、探索範囲を半分に絞ります。',
  'demo.name.linear-search': '線形探索',
  'demo.tagline.linear-search': '先頭から順に走査、整列不要',
  'demo.description.linear-search': '先頭要素から順に比較し、目標が見つかるか末尾まで調べます。',
  'demo.name.stack': 'スタック',
  'demo.tagline.stack': '後入れ先出し、プッシュ / ポップ / トップ参照',
  'demo.description.stack': 'スタックの先頭だけでプッシュとポップを行う構造を可視化します。',
  'demo.name.queue': 'キュー',
  'demo.tagline.queue': '先入れ先出し、エンキュー / デキュー / 先頭参照',
  'demo.description.queue': '末尾へ追加し先頭から取り出しながら、front と rear の動きを表示します。',
  'demo.name.linked-list': '連結リスト',
  'demo.tagline.linked-list': 'ノードとポインタ、挿入 / 探索 / 削除',
  'demo.description.linked-list': 'ポインタでつながる線形構造で、挿入・探索・削除時の参照変更を表示します。',
  'demo.name.bst': '二分探索木',
  'demo.tagline.bst': '左は小さく右は大きい、挿入 / 探索 / 削除',
  'demo.description.bst': '左部分木が小さく右部分木が大きい二分木で、挿入・探索・削除を動的に示します。',
  'demo.name.binary-heap': '二分ヒープ',
  'demo.tagline.binary-heap': '完全二分木、挿入時の上昇と最大値の取り出し',
  'demo.description.binary-heap': '配列に格納した完全二分木で、挿入時の上昇と根取り出し後の下降を表示します。',
  'demo.name.hanoi': 'ハノイの塔',
  'demo.tagline.hanoi': '円盤を再帰的に移動、2ⁿ - 1 ステップ',
  'demo.description.hanoi': '補助柱を使って全円盤を目標柱へ移動します。1回に1枚、大きい円盤を小さい上に置けません。',
  'demo.name.n-queens': 'N クイーン',
  'demo.tagline.n-queens': '行ごとに配置し、攻撃しない場所をバックトラック探索',
  'demo.description.n-queens': 'N×N 盤にクイーンを N 個配置し、行ごとの配置・衝突判定・バックトラックを表示します。',
  'demo.name.knapsack': '0/1 ナップサック',
  'demo.tagline.knapsack': 'DP 表を1マスずつ埋め、選択した品物を復元',
  'demo.description.knapsack': '各品物を最大1回選び容量内で価値を最大化します。DP 表の更新と復元を可視化します。',
  'demo.name.dijkstra': 'ダイクストラ',
  'demo.tagline.dijkstra': '現在距離が最小の頂点を毎回展開',
  'demo.description.dijkstra': '優先度付きキューで最小距離の頂点を取り出し、隣接頂点を緩和して単一始点最短路を求めます。',
  'demo.name.astar': 'A* 探索',
  'demo.tagline.astar': 'f = g + h、マンハッタン距離のヒューリスティック',
  'demo.description.astar': 'f = g + h で探索を誘導し、少ない探索数で目標へ到達します。',
  'demo.name.bfs': 'BFS',
  'demo.tagline.bfs': 'キューで層ごとに展開、重みなし最短経路',
  'demo.description.bfs': 'キューで層ごとに探索し、最初に目標へ到達した経路が最短です。',
  'demo.name.dfs': 'DFS',
  'demo.tagline.dfs': 'スタックで深く進み、行き止まりで戻る',
  'demo.description.dfs': 'スタックを使い一方向へ可能な限り進み、行き止まりでバックトラックします。',
  'template.title.bubble-sort': 'バブルソート',
  'template.summary.bubble-sort': '隣接要素を比較・交換し早期終了を最適化。平均 O(n²)、空間 O(1)。',
  'template.title.quick-sort': 'クイックソート',
  'template.summary.quick-sort': 'Lomuto 分割と再帰、平均 O(n log n) のインプレース整列。',
  'template.title.merge-sort': 'マージソート',
  'template.summary.merge-sort': '分割統治でマージ、安定な O(n log n)、補助空間 O(n)。',
  'template.title.binary-search': '二分探索',
  'template.summary.binary-search': '整列済み配列で区間を半分に絞る、O(log n)。',
  'template.title.bfs-grid': 'BFS グリッド最短経路',
  'template.summary.bfs-grid': 'キューで層ごとに展開。1 は壁、0 は通路で、開始から終了までの最小歩数を返します。',
  'template.title.dijkstra': 'ダイクストラ',
  'template.summary.dijkstra': '優先度付きキューで最小距離の頂点を取り出し、非負重みの単一始点最短路を求めます。',
  'template.title.knapsack': '0/1 ナップサック',
  'template.summary.knapsack': '2次元 dp を埋め、dp[i][w] は最初の i 個・容量 w での最大価値です。',
  'template.title.n-queens': 'N クイーン',
  'template.summary.n-queens': '行ごとに配置し列と対角線の衝突を判定、バックトラックで全解を数えます。',
  'template.title.hanoi': 'ハノイの塔',
  'template.summary.hanoi': 'n 個の円盤を補助柱経由で目標柱へ、2ⁿ - 1 ステップの再帰例。',
  'category.string': '文字列',
  'category.geometry': '計算幾何',
  'category.theory': 'アルゴリズム理論',
  'demo.name.dynamic-array': '動的配列',
  'demo.tagline.dynamic-array': '連続メモリと自動拡張',
  'demo.description.dynamic-array':
      '連続したメモリに要素を保存し、添字アクセス、末尾追加、挿入削除、容量不足時の倍増拡張を可視化します。',
  'demo.name.deque': '両端キュー',
  'demo.tagline.deque': '両端からの挿入と削除',
  'demo.description.deque': '先頭と末尾の両方で挿入・削除できる線形構造です。push_front / push_back / pop_front / pop_back を表示します。',
  'demo.name.doubly-linked-list': '双方向連結リスト',
  'demo.tagline.doubly-linked-list': '前後ポインタと双方向走査',
  'demo.description.doubly-linked-list':
      '各ノードが前後のポインタを持ち、先頭・末尾への挿入、削除、双方向探索でのポインタ更新を可視化します。',
  'demo.name.hash-table': 'ハッシュテーブル',
  'demo.tagline.hash-table': 'ハッシュ関数と連鎖法',
  'demo.description.hash-table':
      'h(k) = k mod m でキーをバケットに写像し、連鎖法で衝突を解決する挿入・探索・削除を可視化します。',
  'demo.name.union-find': 'Union-Find',
  'demo.tagline.union-find': '経路圧縮とサイズ併合',
  'demo.description.union-find':
      '素集合を管理し、find の経路圧縮、サイズによる union、連結成分数の変化を可視化します。',
  'demo.name.fenwick-tree': 'Fenwick Tree',
  'demo.tagline.fenwick-tree': '一点更新と prefix sum を O(log n)',
  'demo.description.fenwick-tree':
      'lowbit でインデックスを移動しながら、一点加算更新と接頭和クエリの O(log n) 処理を可視化します。',
  'demo.name.segment-tree': 'セグメント木',
  'demo.tagline.segment-tree': '区間クエリと一点更新を O(log n)',
  'demo.description.segment-tree': '完全二分木で区間情報を管理し、区間和クエリの分割と一点更新の再計算を可視化します。',
  'demo.name.avl-tree': 'AVL 木',
  'demo.tagline.avl-tree': '4 種類の回転で自己平衡化',
  'demo.description.avl-tree':
      'LL・LR・RL・RR の回転で左右の高さの差を 1 以内に保ち、挿入と再平衡化を可視化します。',
  'demo.name.bitmask': 'ビットマスク',
  'demo.tagline.bitmask': 'ビット演算・lowbit・popcount',
  'demo.description.bitmask':
      '整数のビットで集合や状態を表し、セット・クリア・反転・lowbit・1 の個数計測を可視化します。',
  'demo.name.graph-structure': 'グラフの格納構造',
  'demo.tagline.graph-structure': '隣接行列・隣接リスト・辺リスト',
  'demo.description.graph-structure':
      '同じ重み付き無向グラフを 3 種類の構造で表し、隣接行列・隣接リスト・辺リストの違いを比較します。',
  'demo.name.graph-traversal': 'グラフ探索',
  'demo.tagline.graph-traversal': 'BFS キューと DFS 再帰スタック',
  'demo.description.graph-traversal':
      '同じ無向グラフで幅優先探索と深さ優先探索を比較し、訪問順・キュー・再帰スタックの変化を表示します。',
  'demo.name.cycle-finding': 'サイクル検出',
  'demo.tagline.cycle-finding': 'Floyd の亀と兎アルゴリズム',
  'demo.description.cycle-finding':
      '速いポインタと遅いポインタで連結リストや関数グラフのサイクルを検出し、入口と長さを求めます。',
  'demo.name.mst': '最小全域木',
  'demo.tagline.mst': 'Kruskal と Prim',
  'demo.description.mst':
      '重み付き無向グラフで Kruskal（辺排序 + Union-Find）と Prim（開始点から拡張）の最小全域木構築を比較します。',
  'demo.name.sssp': '単一始点最短経路',
  'demo.tagline.sssp': 'Dijkstra と Bellman-Ford',
  'demo.description.sssp':
      'Dijkstra の貪欲選択と Bellman-Ford の全辺緩和を比較し、dist と prev 配列の更新を表示します。',
  'demo.name.max-flow': '最大流',
  'demo.tagline.max-flow': 'Edmonds-Karp 増加路',
  'demo.description.max-flow':
      '容量ネットワーク上で BFS により増加路を探し、残余容量を更新する Edmonds-Karp 法を可視化します。',
  'demo.name.bipartite-matching': '二部グラフマッチング',
  'demo.tagline.bipartite-matching': 'Kuhn 法による最大マッチング',
  'demo.description.bipartite-matching':
      '左右の頂点間で Kuhn の増加路 DFS を繰り返し、各左頂点の探索と増加の過程を可視化します。',
  'demo.name.mvc': '最小頂点被覆',
  'demo.tagline.mvc': '部分集合列挙で全辺を被覆',
  'demo.description.mvc':
      'すべての辺を被覆する最小の頂点集合を見つけるまで部分集合を列挙し、二部グラフの König 定理も説明します。',
  'demo.name.steiner-tree': 'Steiner 木',
  'demo.tagline.steiner-tree': 'Steiner 頂点列挙 + Kruskal',
  'demo.description.steiner-tree':
      '追加の Steiner 頂点を許容して全ターミナルを連結するため、非ターミナル部分集合を列挙し MST を求めます。',
  'demo.name.tsp': '巡回セールスマン問題',
  'demo.tagline.tsp': 'ビット DP（Held-Karp）',
  'demo.description.tsp':
      'ビットマスクで訪問済み都市集合を記録し、Held-Karp の状態圧縮 DP で最短の巡回経路を求めます。',
  'demo.name.suffix-array': '接尾辞配列',
  'demo.tagline.suffix-array': '倍増法で接尾辞をソート',
  'demo.description.suffix-array':
      '各ラウンドで鍵の長さを倍にし、(rank[i], rank[i+k]) でソートして順位を圧縮し接尾辞配列を構築します。',
  'demo.name.suffix-tree': '接尾辞木',
  'demo.tagline.suffix-tree': '全接尾辞を 1 文字ずつ挿入',
  'demo.description.suffix-tree':
      '素朴な接尾辞トライの逐次挿入で接尾辞木の構築を可視化し、圧縮接尾辞木と Ukkonen 法も説明します。',
  'demo.name.polygon': '計算幾何',
  'demo.tagline.polygon': '靴紐公式の面積とレイキャスト',
  'demo.description.polygon': '靴紐公式で多角形の面積を辺ごとに計算し、水平レイキャストで点が内部にあるか判定します。',
  'demo.name.convex-hull': '凸包',
  'demo.tagline.convex-hull': 'Andrew 単調鎖と外積',
  'demo.description.convex-hull': '点をソートし、スタックで下凸包と上凸包を維持し、外積で向きを判定して凸包を構築します。',
  'demo.name.reductions': 'NP 完全性の帰着',
  'demo.tagline.reductions': '3-SAT から CLIQUE への帰着',
  'demo.description.reductions':
      '3-SAT の各リテラルを頂点に写像し、両立するリテラル対を辺で結び、3-クリーク探索で充足可能性を判定します。',
};

class _Ja extends AppStrings {
  const _Ja();

  @override
  String get appTitle => 'アルゴリズム助手';
  @override
  String get appSubtitle => 'アルゴリズム演示 · コードテンプレート · 学習支援';
  @override
  String get navDemos => 'デモ';
  @override
  String get navTemplates => 'テンプレート';
  @override
  String get navSettings => '設定';

  @override
  String get demosTitle => 'アルゴリズムデモ';
  @override
  String get demosOffline => 'すべてオフライン動作';
  @override
  String get demosPinned => 'ピン留めデモ';
  @override
  String get demosOthers => 'すべてのデモ';
  @override
  String get demosAll => 'すべて';
  @override
  String get demosEmpty => '条件に合うデモがありません';
  @override
  String get demoPin => 'ピン留め';
  @override
  String get demoUnpin => 'ピン留めを解除';
  @override
  String demoPinLimit(int limit) => 'ピン留めは最大 $limit 件です。設定で上限を変更できます。';
  @override
  String demosCount(int count) => '$count 件のデモ';
  @override
  String pinnedCount(int count, int limit) => 'ピン留め $count / $limit';

  @override
  String get templatesTitle => 'コードテンプレート';
  @override
  String get templatesSubtitle => 'よく使うアルゴリズムの実装ですぐ使える';
  @override
  String get templatesSearchHint => 'アルゴリズム名やキーワードを検索';
  @override
  String get templatesEmpty => '一致するテンプレートがありません';
  @override
  String get templatesLanguage => '言語';
  @override
  String get templatesCopy => 'コードをコピー';
  @override
  String get templatesCopied => 'コードをクリップボードにコピーしました';
  @override
  String get templatesOpenDemo => 'デモを見る';
  @override
  String get templatesShowCode => 'コードを見る';
  @override
  String get templatesHideCode => 'コードをしまう';
  @override
  String get templatesLines => '行';
  @override
  String templatesCount(int count) => '$count 件のテンプレート';

  @override
  String get settingsTitle => '設定';
  @override
  String get settingsSubtitle => 'テーマ、言語、デモ設定と情報';
  @override
  String get settingsAppearance => '外観';
  @override
  String get settingsThemeMode => 'テーマモード';
  @override
  String get settingsLanguage => '表示言語';
  @override
  String get settingsLanguageHint => '選択するとすぐに表示言語を切り替え、トレイメニューにも反映します。';
  @override
  String get settingsAppearanceHint => 'ライト / ダーク配色と表示言語を全ページに即時反映します。';
  @override
  String get settingsDemoPrefs => 'デモ設定';
  @override
  String get settingsDemoSpeed => '既定の再生速度';
  @override
  String get settingsDemoSize => '既定のデータサイズ';
  @override
  String get settingsDemoPrefsHint => 'ソート / 探索デモを開くときに使用します。デモ内でも変更できます。';
  @override
  String get settingsPinned => 'ピン留めデモ';
  @override
  String get settingsPinnedLimit => 'ピン留め上限';
  @override
  String pinnedLimitOption(int limit) => '$limit 件';
  @override
  String get settingsPinnedHint => 'デモカードのピンアイコンでよく使うアルゴリズムを先頭に固定できます。';
  @override
  String get settingsTemplate => 'テンプレートの既定言語';
  @override
  String get settingsTemplateHint => 'テンプレートページを開いたときに選ばれるプログラミング言語。';
  @override
  String get settingsAbout => 'このアプリについて';
  @override
  String get settingsReset => '設定を初期化';
  @override
  String get settingsResetConfirm => '初期化しますか？ピン留め、テーマ、言語、デモ設定がリセットされます。';
  @override
  String get settingsResetDone => '設定を初期化しました';
  @override
  String get cancel => 'キャンセル';
  @override
  String get confirm => '確認';
  @override
  String get aboutDescription =>
      'アルゴリズム助手はオフラインのアルゴリズム学習ツールです。定番アルゴリズムの実行を段階的にアニメーションで示し、'
      '擬似コードと計算量をハイライトし、多言語の参考実装テンプレートを提供します。';
  @override
  String get aboutVersion => 'バージョン';
  @override
  String get aboutRepo => 'リポジトリ';
  @override
  String get aboutRepoAction => 'リポジトリ URL をコピー';
  @override
  String get aboutLinkCopied => 'リポジトリ URL をコピーしました';
  @override
  String get settingsFootnote => 'すべての計算とデモはローカルで実行されます';

  @override
  String get play => '再生';
  @override
  String get pause => '一時停止';
  @override
  String get step => 'ステップ';
  @override
  String get prevStep => '前へ';
  @override
  String get nextStep => '次へ';
  @override
  String get reset => 'リセット';
  @override
  String get random => 'ランダム';
  @override
  String get clear => 'クリア';
  @override
  String get run => '実行';
  @override
  String get speed => '速度';
  @override
  String get size => 'サイズ';
  @override
  String get customInput => 'カスタム入力（カンマまたは空白区切り）';
  @override
  String get apply => '適用';
  @override
  String get pseudoCode => '擬似コード';
  @override
  String get complexity => '計算量';
  @override
  String get legend => '凡例';
  @override
  String get progress => '進捗';
  @override
  String get inputInvalid => '有効な数値を2つ以上入力してください';
  @override
  String get noData => 'データがありません';
  @override
  String get cannotUndo => 'すでに先頭です';
  @override
  String get visualization => '可視化';
  @override
  String get controls => 'コントロール';
  @override
  String get operations => '操作';
  @override
  String aboutTitle(String name) => '$name について';

  @override
  String get themeSystem => 'システムに従う';
  @override
  String get themeLight => 'ライト';
  @override
  String get themeDark => 'ダーク';
  @override
  String get trayShowWindow => 'メインウィンドウを表示';
  @override
  String get trayHideWindow => 'メインウィンドウを隠す';
  @override
  String get trayAppearance => '外観';
  @override
  String get trayLanguage => '言語';
  @override
  String get trayQuit => '終了';

  @override
  String content(String key, String fallback) => _jaContent[key] ?? fallback;
}

const Map<String, String> _esContent = <String, String>{
  'category.sort': 'Ordenación',
  'category.search': 'Búsqueda',
  'category.structure': 'Estructuras de datos',
  'category.recursion': 'Recursión y retroceso',
  'category.dp': 'Programación dinámica',
  'category.graph': 'Grafos y rutas',
  'demo.name.bubble-sort': 'Ordenamiento burbuja',
  'demo.tagline.bubble-sort':
      'Compara vecinos; el máximo burbujea al final en cada ronda',
  'demo.description.bubble-sort': 'Recorre el arreglo comparando elementos adyacentes e intercambiándolos si están fuera de orden.',
  'demo.name.selection-sort': 'Ordenamiento por selección',
  'demo.tagline.selection-sort':
      'Elige el mínimo en cada ronda; menos intercambios',
  'demo.description.selection-sort': 'En cada ronda selecciona el menor del tramo sin ordenar y lo añade al final ordenado.',
  'demo.name.insertion-sort': 'Ordenamiento por inserción',
  'demo.tagline.insertion-sort':
      'Inserta en el prefijo ordenado; casi lineal si ya está ordenado',
  'demo.description.insertion-sort': 'Toma elementos uno a uno y los inserta en la parte izquierda ordenada, desplazando los mayores.',
  'demo.name.merge-sort': 'Ordenamiento por mezcla',
  'demo.tagline.merge-sort': 'Divide, ordena y mezcla; estable O(n log n)',
  'demo.description.merge-sort': 'Divide el arreglo en mitades de forma recursiva, ordena cada mitad y las mezcla.',
  'demo.name.quick-sort': 'Ordenamiento rápido',
  'demo.tagline.quick-sort':
      'Particiona alrededor de un pivote; gran rendimiento medio',
  'demo.description.quick-sort': 'Elige un pivote, separa menores y mayores y ordena recursivamente ambos lados.',
  'demo.name.heap-sort': 'Ordenamiento por montículo',
  'demo.tagline.heap-sort': 'Montículo máximo in situ; peor caso O(n log n)',
  'demo.description.heap-sort': 'Construye un montículo máximo, intercambia la raíz al final y reajusta hacia abajo.',
  'demo.name.binary-search': 'Búsqueda binaria',
  'demo.tagline.binary-search':
      'Reduce el rango a la mitad en cada comparación, O(log n)',
  'demo.description.binary-search': 'En un arreglo ordenado compara el centro con el objetivo y descarta la mitad del rango.',
  'demo.name.linear-search': 'Búsqueda lineal',
  'demo.tagline.linear-search': 'Recorre uno a uno; no requiere orden',
  'demo.description.linear-search': 'Compara desde el primer elemento hasta encontrar el objetivo o recorrer todo el arreglo.',
  'demo.name.stack': 'Pila',
  'demo.tagline.stack': 'LIFO: apilar, desapilar y ver la cima',
  'demo.description.stack': 'Solo se apila y desapila en la cima; observa la secuencia completa de operaciones.',
  'demo.name.queue': 'Cola',
  'demo.tagline.queue': 'FIFO: encolar, desencolar y ver el frente',
  'demo.description.queue': 'Encola al final y desencola al frente mientras se mueven los punteros front y rear.',
  'demo.name.linked-list': 'Lista enlazada',
  'demo.tagline.linked-list': 'Nodos y punteros: insertar, buscar y eliminar',
  'demo.description.linked-list': 'Estructura lineal enlazada por punteros; muestra los cambios al insertar, buscar y eliminar.',
  'demo.name.bst': 'Árbol de búsqueda binaria',
  'demo.tagline.bst':
      'Izquierda menor, derecha mayor: insertar, buscar y eliminar',
  'demo.description.bst': 'Árbol binario con claves menores a la izquierda y mayores a la derecha; inserta, busca y elimina nodos.',
  'demo.name.binary-heap': 'Montículo binario',
  'demo.tagline.binary-heap':
      'Árbol binario completo: subir al insertar y extraer el máximo',
  'demo.description.binary-heap': 'Árbol completo en arreglo que muestra la subida al insertar y la bajada tras extraer la raíz.',
  'demo.name.hanoi': 'Torres de Hanói',
  'demo.tagline.hanoi': 'Movimientos recursivos en 2ⁿ - 1 pasos',
  'demo.description.hanoi': 'Mueve todos los discos a otra torre usando una auxiliar, uno a uno y sin poner uno mayor sobre uno menor.',
  'demo.name.n-queens': 'N reinas',
  'demo.tagline.n-queens':
      'Búsqueda con retroceso colocando reinas fila a fila',
  'demo.description.n-queens': 'Coloca N reinas en un tablero N×N sin que se ataquen; muestra intentos, conflictos y retroceso.',
  'demo.name.knapsack': 'Mochila 0/1',
  'demo.tagline.knapsack':
      'Llena la tabla DP celda a celda y reconstruye los objetos elegidos',
  'demo.description.knapsack': 'Elige cada objeto como máximo una vez para maximizar el valor; visualiza la tabla DP y la reconstrucción.',
  'demo.name.dijkstra': 'Dijkstra',
  'demo.tagline.dijkstra': 'Expande siempre el nodo con menor distancia actual',
  'demo.description.dijkstra': 'Con una cola de prioridad extrae el nodo más cercano y relaja a sus vecinos para hallar rutas mínimas.',
  'demo.name.astar': 'Búsqueda A*',
  'demo.tagline.astar':
      'f = g + h; la heurística Manhattan acelera la búsqueda',
  'demo.description.astar': 'Guía la búsqueda con f = g + h para llegar al objetivo explorando menos celdas.',
  'demo.name.bfs': 'BFS',
  'demo.tagline.bfs':
      'Expande por capas con una cola para rutas mínimas sin pesos',
  'demo.description.bfs': 'Explora la cuadrícula por capas usando una cola; la primera llegada al objetivo es la ruta más corta.',
  'demo.name.dfs': 'DFS',
  'demo.tagline.dfs': 'Avanza en profundidad con una pila y retrocede en ramas',
  'demo.description.dfs': 'Avanza todo lo posible en una dirección con una pila y retrocede al quedar atascado.',
  'template.title.bubble-sort': 'Ordenamiento burbuja',
  'template.summary.bubble-sort': 'Compara e intercambia vecinos con salida anticipada; media O(n²), espacio O(1).',
  'template.title.quick-sort': 'Ordenamiento rápido',
  'template.summary.quick-sort':
      'Partición Lomuto y recursión; media O(n log n), in situ.',
  'template.title.merge-sort': 'Ordenamiento por mezcla',
  'template.summary.merge-sort':
      'Divide y mezcla; estable O(n log n) con espacio auxiliar O(n).',
  'template.title.binary-search': 'Búsqueda binaria',
  'template.summary.binary-search':
      'Reduce el intervalo a la mitad en un arreglo ordenado; O(log n).',
  'template.title.bfs-grid': 'Ruta mínima BFS en cuadrícula',
  'template.summary.bfs-grid': 'Expande por capas con cola; 1 = muro, 0 = libre; devuelve los pasos mínimos de inicio a meta.',
  'template.title.dijkstra': 'Dijkstra',
  'template.summary.dijkstra': 'Una cola de prioridad extrae el nodo más cercano y relaja vecinos para rutas mínimas con pesos no negativos.',
  'template.title.knapsack': 'Mochila 0/1',
  'template.summary.knapsack': 'Llena una tabla dp 2D donde dp[i][w] es el mejor valor con los primeros i objetos y capacidad w.',
  'template.title.n-queens': 'N reinas',
  'template.summary.n-queens': 'Coloca reinas fila a fila con control de columnas y diagonales; retrocede para contar soluciones.',
  'template.title.hanoi': 'Torres de Hanói',
  'template.summary.hanoi': 'Mueve n discos a la torre destino con una auxiliar en 2ⁿ - 1 pasos; ejemplo clásico de recursión.',
  'category.string': 'Cadenas',
  'category.geometry': 'Geometría',
  'category.theory': 'Teoría de algoritmos',
  'demo.name.dynamic-array': 'Arreglo dinámico',
  'demo.tagline.dynamic-array': 'Memoria contigua con redimensionado',
  'demo.description.dynamic-array': 'Guarda elementos en memoria contigua y observa acceso por índice, append, inserción, eliminación y duplicación al llenarse.',
  'demo.name.deque': 'Deque',
  'demo.tagline.deque': 'Inserción y eliminación en ambos extremos',
  'demo.description.deque': 'Estructura lineal que permite insertar y eliminar al frente y al final; muestra push_front, push_back, pop_front y pop_back.',
  'demo.name.doubly-linked-list': 'Lista doblemente enlazada',
  'demo.tagline.doubly-linked-list':
      'Punteros prev/next y recorrido bidireccional',
  'demo.description.doubly-linked-list': 'Cada nodo guarda punteros al anterior y siguiente; observa los cambios al insertar, eliminar y buscar en ambos sentidos.',
  'demo.name.hash-table': 'Tabla hash',
  'demo.tagline.hash-table': 'Función hash + encadenamiento',
  'demo.description.hash-table': 'Asigna claves a cubetas con h(k) = k mod m, resuelve colisiones por encadenamiento y muestra inserción, búsqueda y borrado.',
  'demo.name.union-find': 'Union-Find (DSU)',
  'demo.tagline.union-find': 'Compresión de caminos + unión por tamaño',
  'demo.description.union-find': 'Mantiene conjuntos disjuntos y muestra la compresión de caminos en find, la unión por tamaño y los componentes conexos.',
  'demo.name.fenwick-tree': 'Árbol de Fenwick',
  'demo.tagline.fenwick-tree': 'Actualización puntual y prefijo en O(log n)',
  'demo.description.fenwick-tree': 'Salta entre índices usando lowbit para visualizar actualizaciones puntuales y consultas de suma prefija en O(log n).',
  'demo.name.segment-tree': 'Árbol de segmentos',
  'demo.tagline.segment-tree': 'Consulta de rango y actualización en O(log n)',
  'demo.description.segment-tree': 'Mantiene información de rangos en un árbol binario completo y muestra la división de consultas y la fusión al actualizar.',
  'demo.name.avl-tree': 'Árbol AVL',
  'demo.tagline.avl-tree': 'BST autoequilibrado con cuatro rotaciones',
  'demo.description.avl-tree': 'Mantiene la diferencia de alturas dentro de 1 usando rotaciones LL, LR, RL y RR durante la inserción.',
  'demo.name.bitmask': 'Máscara de bits',
  'demo.tagline.bitmask': 'Operaciones bit a bit, lowbit y popcount',
  'demo.description.bitmask': 'Representa conjuntos o estados con bits de un entero: activar, limpiar, invertir, lowbit y contar unos.',
  'demo.name.graph-structure': 'Representación de grafos',
  'demo.tagline.graph-structure':
      'Matriz / lista de adyacencia / lista de aristas',
  'demo.description.graph-structure': 'Compara tres formas de guardar el mismo grafo no dirigido ponderado: matriz, lista de adyacencia y lista de aristas.',
  'demo.name.graph-traversal': 'Recorrido de grafos',
  'demo.tagline.graph-traversal': 'Cola BFS y pila de recursión DFS',
  'demo.description.graph-traversal': 'Compara BFS y DFS sobre el mismo grafo no dirigido, mostrando orden de visita, cola y pila de recursión.',
  'demo.name.cycle-finding': 'Detección de ciclos',
  'demo.tagline.cycle-finding': 'Tortuga y liebre de Floyd',
  'demo.description.cycle-finding': 'Usa punteros rápidos y lentos para detectar ciclos en listas o grafos funcionales, y halla la entrada y longitud del ciclo.',
  'demo.name.mst': 'Árbol de expansión mínima',
  'demo.tagline.mst': 'Kruskal con DSU y Prim',
  'demo.description.mst': 'Compara Kruskal (ordenar aristas + DSU) y Prim (expandir desde un inicio) para hallar el árbol de expansión mínima.',
  'demo.name.sssp': 'Camino más corto desde una fuente',
  'demo.tagline.sssp': 'Dijkstra y Bellman-Ford',
  'demo.description.sssp': 'Compara la elección voraz de Dijkstra con la relajación de aristas de Bellman-Ford, mostrando dist y prev.',
  'demo.name.max-flow': 'Flujo máximo',
  'demo.tagline.max-flow': 'Caminos de aumento de Edmonds-Karp',
  'demo.description.max-flow': 'Busca caminos de aumento con BFS en una red de capacidades y actualiza las capacidades residuales con Edmonds-Karp.',
  'demo.name.bipartite-matching': 'Emparejamiento bipartito',
  'demo.tagline.bipartite-matching': 'Algoritmo de Kuhn',
  'demo.description.bipartite-matching': 'Intenta emparejar cada vértice izquierdo con DFS de caminos de aumento de Kuhn y muestra la búsqueda y el aumento.',
  'demo.name.mvc': 'Cobertura mínima de vértices',
  'demo.tagline.mvc': 'Enumerar subconjuntos para cubrir aristas',
  'demo.description.mvc': 'Enumera subconjuntos de vértices hasta hallar la cobertura mínima de todas las aristas y relaciona el teorema de König.',
  'demo.name.steiner-tree': 'Árbol de Steiner',
  'demo.tagline.steiner-tree': 'Enumerar vértices Steiner + Kruskal',
  'demo.description.steiner-tree': 'Conecta todos los terminales permitiendo vértices Steiner extra; enumera subconjuntos no terminales y calcula un MST.',
  'demo.name.tsp': 'Problema del viajante',
  'demo.tagline.tsp': 'DP con máscara de bits (Held-Karp)',
  'demo.description.tsp': 'Usa una máscara de bits para registrar ciudades visitadas y calcula el recorrido más corto con Held-Karp.',
  'demo.name.suffix-array': 'Arreglo de sufijos',
  'demo.tagline.suffix-array': 'Método de duplicación para ordenar sufijos',
  'demo.description.suffix-array': 'Duplica la longitud de la clave cada ronda, ordena por (rank[i], rank[i+k]) y comprime rangos para construir el arreglo.',
  'demo.name.suffix-tree': 'Árbol de sufijos',
  'demo.tagline.suffix-tree': 'Insertar cada sufijo carácter a carácter',
  'demo.description.suffix-tree': 'Construye un trie de sufijos ingenuo paso a paso para visualizar el árbol y explica árboles comprimidos y Ukkonen.',
  'demo.name.polygon': 'Geometría computacional',
  'demo.tagline.polygon': 'Fórmula del cordón y ray casting',
  'demo.description.polygon': 'Calcula el área de un polígono arista por arista con la fórmula del cordón y prueba si un punto está dentro con ray casting.',
  'demo.name.convex-hull': 'Envolvente convexa',
  'demo.tagline.convex-hull': 'Cadena monótona de Andrew y producto cruzado',
  'demo.description.convex-hull': 'Ordena los puntos, mantiene las cadenas inferior y superior con una pila y usa productos cruzados para obtener la envolvente.',
  'demo.name.reductions': 'Reducción NP-completa',
  'demo.tagline.reductions': 'Reducir 3-SAT a CLIQUE',
  'demo.description.reductions': 'Mapea cada literal de una fórmula 3-SAT a un vértice y conecta literales compatibles para decidir la satisfacibilidad con un 3-clique.',
};

class _Es extends AppStrings {
  const _Es();

  @override
  String get appTitle => 'Asistente de algoritmos';
  @override
  String get appSubtitle =>
      'Demos de algoritmos · Plantillas de código · Ayuda de estudio';
  @override
  String get navDemos => 'Demos';
  @override
  String get navTemplates => 'Plantillas';
  @override
  String get navSettings => 'Ajustes';

  @override
  String get demosTitle => 'Demos de algoritmos';
  @override
  String get demosOffline => 'Todo funciona sin conexión';
  @override
  String get demosPinned => 'Demos fijadas';
  @override
  String get demosOthers => 'Todas las demos';
  @override
  String get demosAll => 'Todas';
  @override
  String get demosEmpty => 'No hay demos que coincidan';
  @override
  String get demoPin => 'Fijar';
  @override
  String get demoUnpin => 'Desfijar';
  @override
  String demoPinLimit(int limit) =>
      'Límite alcanzado ($limit máx.). Cámbialo en Ajustes.';
  @override
  String demosCount(int count) => '$count demos';
  @override
  String pinnedCount(int count, int limit) => 'Fijadas $count / $limit';

  @override
  String get templatesTitle => 'Plantillas de código';
  @override
  String get templatesSubtitle =>
      'Implementaciones listas de algoritmos comunes';
  @override
  String get templatesSearchHint =>
      'Buscar nombre de algoritmo o palabra clave';
  @override
  String get templatesEmpty => 'No hay plantillas que coincidan';
  @override
  String get templatesLanguage => 'Lenguaje';
  @override
  String get templatesCopy => 'Copiar código';
  @override
  String get templatesCopied => 'Código copiado al portapapeles';
  @override
  String get templatesOpenDemo => 'Ver demo';
  @override
  String get templatesShowCode => 'Ver código';
  @override
  String get templatesHideCode => 'Ocultar código';
  @override
  String get templatesLines => 'líneas';
  @override
  String templatesCount(int count) => '$count plantillas';

  @override
  String get settingsTitle => 'Ajustes';
  @override
  String get settingsSubtitle =>
      'Tema, idioma, preferencias de demos y acerca de';
  @override
  String get settingsAppearance => 'Apariencia';
  @override
  String get settingsThemeMode => 'Modo de tema';
  @override
  String get settingsLanguage => 'Idioma de la interfaz';
  @override
  String get settingsLanguageHint =>
      'Cambia la interfaz de inmediato y sincroniza el menú de la bandeja.';
  @override
  String get settingsAppearanceHint =>
      'Cambia colores claro / oscuro e idioma al instante en todas las páginas.';
  @override
  String get settingsDemoPrefs => 'Preferencias de demos';
  @override
  String get settingsDemoSpeed => 'Velocidad de reproducción';
  @override
  String get settingsDemoSize => 'Tamaño de datos';
  @override
  String get settingsDemoPrefsHint =>
      'Se usa al abrir demos de ordenación / búsqueda; se puede ajustar dentro.';
  @override
  String get settingsPinned => 'Demos fijadas';
  @override
  String get settingsPinnedLimit => 'Límite de fijadas';
  @override
  String pinnedLimitOption(int limit) => '$limit';
  @override
  String get settingsPinnedHint =>
      'Usa el icono de chincheta en una tarjeta para mantener tus algoritmos favoritos arriba.';
  @override
  String get settingsTemplate => 'Lenguaje de plantilla predeterminado';
  @override
  String get settingsTemplateHint =>
      'Lenguaje seleccionado al abrir la página de plantillas.';
  @override
  String get settingsAbout => 'Acerca de';
  @override
  String get settingsReset => 'Restablecer ajustes';
  @override
  String get settingsResetConfirm =>
      '¿Restablecer todo? Se restaurarán fijadas, tema, idioma y preferencias.';
  @override
  String get settingsResetDone => 'Ajustes restablecidos';
  @override
  String get cancel => 'Cancelar';
  @override
  String get confirm => 'Confirmar';
  @override
  String get aboutDescription =>
      'Asistente de algoritmos es una herramienta de estudio sin conexión: anima algoritmos clásicos paso a paso, '
      'resalta pseudocódigo y complejidad y ofrece plantillas de referencia en varios lenguajes.';
  @override
  String get aboutVersion => 'Versión';
  @override
  String get aboutRepo => 'Repositorio';
  @override
  String get aboutRepoAction => 'Copiar URL del repositorio';
  @override
  String get aboutLinkCopied => 'URL del repositorio copiada';
  @override
  String get settingsFootnote =>
      'Todos los cálculos y demos se ejecutan localmente';

  @override
  String get play => 'Reproducir';
  @override
  String get pause => 'Pausar';
  @override
  String get step => 'Paso';
  @override
  String get prevStep => 'Anterior';
  @override
  String get nextStep => 'Siguiente';
  @override
  String get reset => 'Reiniciar';
  @override
  String get random => 'Aleatorio';
  @override
  String get clear => 'Limpiar';
  @override
  String get run => 'Ejecutar';
  @override
  String get speed => 'Velocidad';
  @override
  String get size => 'Tamaño';
  @override
  String get customInput =>
      'Entrada personalizada (separada por comas o espacios)';
  @override
  String get apply => 'Aplicar';
  @override
  String get pseudoCode => 'Pseudocódigo';
  @override
  String get complexity => 'Complejidad';
  @override
  String get legend => 'Leyenda';
  @override
  String get progress => 'Progreso';
  @override
  String get inputInvalid => 'Introduce al menos 2 números válidos';
  @override
  String get noData => 'Aún no hay datos';
  @override
  String get cannotUndo => 'Ya estás al inicio';
  @override
  String get visualization => 'Visualización';
  @override
  String get controls => 'Controles';
  @override
  String get operations => 'Operaciones';
  @override
  String aboutTitle(String name) => 'Acerca de $name';

  @override
  String get themeSystem => 'Seguir sistema';
  @override
  String get themeLight => 'Claro';
  @override
  String get themeDark => 'Oscuro';
  @override
  String get trayShowWindow => 'Mostrar ventana principal';
  @override
  String get trayHideWindow => 'Ocultar ventana principal';
  @override
  String get trayAppearance => 'Apariencia';
  @override
  String get trayLanguage => 'Idioma';
  @override
  String get trayQuit => 'Salir';

  @override
  String content(String key, String fallback) => _esContent[key] ?? fallback;
}

/// 全应用共用的固定文案入口。
///
/// 内部委托给当前语言的 [AppStrings] 实现；切换语言后读取即返回新语言。
abstract final class S {
  static AppStrings get _t => appTexts;

  static String get appTitle => _t.appTitle;
  static String get appSubtitle => _t.appSubtitle;

  static String get navDemos => _t.navDemos;
  static String get navTemplates => _t.navTemplates;
  static String get navSettings => _t.navSettings;

  static String get demosTitle => _t.demosTitle;
  static String get demosOffline => _t.demosOffline;
  static String get demosPinned => _t.demosPinned;
  static String get demosOthers => _t.demosOthers;
  static String get demosAll => _t.demosAll;
  static String get demosEmpty => _t.demosEmpty;
  static String get demoPin => _t.demoPin;
  static String get demoUnpin => _t.demoUnpin;
  static String demoPinLimit(int limit) => _t.demoPinLimit(limit);
  static String demosCount(int count) => _t.demosCount(count);
  static String pinnedCount(int count, int limit) =>
      _t.pinnedCount(count, limit);

  static String get templatesTitle => _t.templatesTitle;
  static String get templatesSubtitle => _t.templatesSubtitle;
  static String get templatesSearchHint => _t.templatesSearchHint;
  static String get templatesEmpty => _t.templatesEmpty;
  static String get templatesLanguage => _t.templatesLanguage;
  static String get templatesCopy => _t.templatesCopy;
  static String get templatesCopied => _t.templatesCopied;
  static String get templatesOpenDemo => _t.templatesOpenDemo;
  static String get templatesShowCode => _t.templatesShowCode;
  static String get templatesHideCode => _t.templatesHideCode;
  static String get templatesLines => _t.templatesLines;
  static String templatesCount(int count) => _t.templatesCount(count);

  static String get settingsTitle => _t.settingsTitle;
  static String get settingsSubtitle => _t.settingsSubtitle;
  static String get settingsAppearance => _t.settingsAppearance;
  static String get settingsThemeMode => _t.settingsThemeMode;
  static String get settingsLanguage => _t.settingsLanguage;
  static String get settingsLanguageHint => _t.settingsLanguageHint;
  static String get settingsAppearanceHint => _t.settingsAppearanceHint;
  static String get settingsDemoPrefs => _t.settingsDemoPrefs;
  static String get settingsDemoSpeed => _t.settingsDemoSpeed;
  static String get settingsDemoSize => _t.settingsDemoSize;
  static String get settingsDemoPrefsHint => _t.settingsDemoPrefsHint;
  static String get settingsPinned => _t.settingsPinned;
  static String get settingsPinnedLimit => _t.settingsPinnedLimit;
  static String pinnedLimitOption(int limit) => _t.pinnedLimitOption(limit);
  static String get settingsPinnedHint => _t.settingsPinnedHint;
  static String get settingsTemplate => _t.settingsTemplate;
  static String get settingsTemplateHint => _t.settingsTemplateHint;
  static String get settingsAbout => _t.settingsAbout;
  static String get settingsReset => _t.settingsReset;
  static String get settingsResetConfirm => _t.settingsResetConfirm;
  static String get settingsResetDone => _t.settingsResetDone;
  static String get cancel => _t.cancel;
  static String get confirm => _t.confirm;
  static String get aboutDescription => _t.aboutDescription;
  static String get aboutVersion => _t.aboutVersion;
  static String get aboutRepo => _t.aboutRepo;
  static String get aboutRepoAction => _t.aboutRepoAction;
  static String get aboutLinkCopied => _t.aboutLinkCopied;
  static String get settingsFootnote => _t.settingsFootnote;

  static String get play => _t.play;
  static String get pause => _t.pause;
  static String get step => _t.step;
  static String get prevStep => _t.prevStep;
  static String get nextStep => _t.nextStep;
  static String get reset => _t.reset;
  static String get random => _t.random;
  static String get clear => _t.clear;
  static String get run => _t.run;
  static String get speed => _t.speed;
  static String get size => _t.size;
  static String get customInput => _t.customInput;
  static String get apply => _t.apply;
  static String get pseudoCode => _t.pseudoCode;
  static String get complexity => _t.complexity;
  static String get legend => _t.legend;
  static String get progress => _t.progress;
  static String get inputInvalid => _t.inputInvalid;
  static String get noData => _t.noData;
  static String get cannotUndo => _t.cannotUndo;
  static String get visualization => _t.visualization;
  static String get controls => _t.controls;
  static String get operations => _t.operations;
  static String aboutTitle(String name) => _t.aboutTitle(name);

  static String get themeSystem => _t.themeSystem;
  static String get themeLight => _t.themeLight;
  static String get themeDark => _t.themeDark;
  static String get trayShowWindow => _t.trayShowWindow;
  static String get trayHideWindow => _t.trayHideWindow;
  static String get trayAppearance => _t.trayAppearance;
  static String get trayLanguage => _t.trayLanguage;
  static String get trayQuit => _t.trayQuit;

  static String content(String key, String fallback) =>
      _t.content(key, fallback);
}
