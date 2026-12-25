import 'app_language.dart';
import 'demo_translator.dart';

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
  String get navLeetCode;
  String get navSettings;

  String get demosTitle;
  String get demosOffline;
  String get demosPinned;
  String get templatesPinned;
  String get leetcodePinned;
  String get demosAll;
  String get demosEmpty;
  String get demosSearchHint;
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

  String get leetcodeTitle;
  String get leetcodeSubtitle;
  String get leetcodeSearchHint;
  String get leetcodeEmpty;
  String get leetcodeAllTypes;
  String leetcodeCount(int count);
  String get leetcodeAnnotation;
  String get leetcodeCode;
  String get leetcodeProblemLink;
  String get leetcodeLinkCopied;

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
  String get settingsTemplateLineNumbers;
  String get settingsTemplateLineNumbersHint;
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
  String get templatesPinned => '置顶模板';
  @override
  String get leetcodePinned => '置顶力扣';
  @override
  String get demosAll => '全部';
  @override
  String get demosEmpty => '没有符合条件的演示';
  @override
  String get demosSearchHint => '搜索演示名称或介绍';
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
  String get navLeetCode => '力扣';
  @override
  String get leetcodeTitle => '力扣 Top 100';
  @override
  String get leetcodeSubtitle => 'LeetCode Top 100';
  @override
  String get leetcodeSearchHint => '搜索题号、标题或关键字';
  @override
  String get leetcodeEmpty => '没有匹配的题目';
  @override
  String get leetcodeAllTypes => '全部类型';
  @override
  String get leetcodeProblemLink => '原题地址';
  @override
  String get leetcodeLinkCopied => '原题链接已复制';
  @override
  String leetcodeCount(int count) => '$count 道题';
  @override
  String get leetcodeAnnotation => '解题注解';
  @override
  String get leetcodeCode => '代码实现';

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
  String get settingsPinned => '置顶内容';
  @override
  String get settingsPinnedLimit => '置顶数量上限';
  @override
  String pinnedLimitOption(int limit) => '$limit 个';
  @override
  String get settingsPinnedHint => '演示、模板与力扣卡片右上角的图钉可以置顶常用内容，各类置顶项分别排在对应页面最前面。';
  @override
  String get settingsTemplate => '模板默认语言';
  @override
  String get settingsTemplateHint => '打开模板页时默认选中的编程语言。';
  @override
  String get settingsTemplateLineNumbers => '显示代码行号';
  @override
  String get settingsTemplateLineNumbersHint => '在模板详情页的代码块左侧显示行号，默认开启。';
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
  String get templatesPinned => '置頂範本';
  @override
  String get leetcodePinned => '置頂力扣';
  @override
  String get demosAll => '全部';
  @override
  String get demosEmpty => '沒有符合條件的演示';
  @override
  String get demosSearchHint => '搜尋演示名稱或介紹';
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
  String get navLeetCode => '力扣';
  @override
  String get leetcodeTitle => '力扣 Top 100';
  @override
  String get leetcodeSubtitle => 'LeetCode Top 100';
  @override
  String get leetcodeSearchHint => '搜尋題號、標題或關鍵字';
  @override
  String get leetcodeEmpty => '沒有符合的題目';
  @override
  String get leetcodeAllTypes => '全部類型';
  @override
  String get leetcodeProblemLink => '原題位址';
  @override
  String get leetcodeLinkCopied => '原題連結已複製';
  @override
  String leetcodeCount(int count) => '$count 道題';
  @override
  String get leetcodeAnnotation => '解題註解';
  @override
  String get leetcodeCode => '程式碼實作';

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
  String get settingsPinned => '置頂內容';
  @override
  String get settingsPinnedLimit => '置頂數量上限';
  @override
  String pinnedLimitOption(int limit) => '$limit 個';
  @override
  String get settingsPinnedHint => '演示、範本與力扣卡片右上角的圖釘可以置頂常用內容，各類置頂項分別排在對應頁面最前面。';
  @override
  String get settingsTemplate => '範本預設語言';
  @override
  String get settingsTemplateHint => '開啟範本頁時預設選中的程式語言。';
  @override
  String get settingsTemplateLineNumbers => '顯示程式碼行號';
  @override
  String get settingsTemplateLineNumbersHint => '在範本詳情頁的程式碼區塊左側顯示行號，預設開啟。';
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

  @override
  String content(String key, String fallback) =>
      _zhHantContent[key] ?? fallback;
}

const Map<String, String> _zhHantContent = <String, String>{
  'leetcodeType.array': '陣列',
  'leetcodeType.hashTable': '雜湊表',
  'leetcodeType.twoPointers': '雙指標',
  'leetcodeType.slidingWindow': '滑動視窗',
  'leetcodeType.string': '字串',
  'leetcodeType.linkedList': '連結串列',
  'leetcodeType.stack': '堆疊',
  'leetcodeType.queue': '佇列',
  'leetcodeType.tree': '樹',
  'leetcodeType.graph': '圖',
  'leetcodeType.heap': '堆積',
  'leetcodeType.trie': '前綴樹',
  'leetcodeType.binarySearch': '二分搜尋',
  'leetcodeType.backtracking': '回溯',
  'leetcodeType.dynamicProgramming': '動態規劃',
  'leetcodeType.greedy': '貪心',
  'leetcodeType.sorting': '排序',
  'leetcodeType.bitManipulation': '位元運算',
  'leetcodeType.matrix': '矩陣',
  'leetcodeType.design': '設計',
};

const Map<String, String> _enContent = <String, String>{
  'leetcodeType.array': 'Array',
  'leetcodeType.hashTable': 'Hash Table',
  'leetcodeType.twoPointers': 'Two Pointers',
  'leetcodeType.slidingWindow': 'Sliding Window',
  'leetcodeType.string': 'String',
  'leetcodeType.linkedList': 'Linked List',
  'leetcodeType.stack': 'Stack',
  'leetcodeType.queue': 'Queue',
  'leetcodeType.tree': 'Tree',
  'leetcodeType.graph': 'Graph',
  'leetcodeType.heap': 'Heap',
  'leetcodeType.trie': 'Trie',
  'leetcodeType.binarySearch': 'Binary Search',
  'leetcodeType.backtracking': 'Backtracking',
  'leetcodeType.dynamicProgramming': 'Dynamic Programming',
  'leetcodeType.greedy': 'Greedy',
  'leetcodeType.sorting': 'Sorting',
  'leetcodeType.bitManipulation': 'Bit Manipulation',
  'leetcodeType.matrix': 'Matrix',
  'leetcodeType.design': 'Design',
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
  'demo.name.skip-list': 'Skip List',
  'demo.tagline.skip-list':
      'Multi-level index list with average O(log n) search and insert',
  'demo.description.skip-list': 'Build multiple random index levels over a sorted linked list; watch searches, insertions and deletions jump down level by level.',
  'demo.name.trie': 'Trie (Prefix Tree)',
  'demo.tagline.trie': 'Prefix tree with O(L) insert and search',
  'demo.description.trie': 'Build a character-by-character prefix tree that shares common prefixes, supporting insertion, search, prefix queries and word deletion.',
  'demo.name.b-tree': 'B-Tree',
  'demo.tagline.b-tree':
      'Multiway balanced search tree with split-and-promote insertion',
  'demo.description.b-tree': 'Visualize insertion and search in an order-4 B-tree (2-3-4 tree): each node holds up to 3 keys, full children split to promote the median, and all leaves stay on the same level.',
  'demo.name.b-plus-tree': 'B+ Tree',
  'demo.tagline.b-plus-tree':
      'Internal separator keys with linked leaf range queries',
  'demo.description.b-plus-tree': 'Visualize insertion, search and range queries in an order-4 B+ tree: all keys live in leaves on one level, internal nodes hold separator keys, and leaves are linked in order.',
  'demo.name.red-black-tree': 'Red-Black Tree',
  'demo.tagline.red-black-tree':
      'Self-balancing BST kept balanced by recoloring and rotations',
  'demo.description.red-black-tree': 'Visualize insertion and search in a red-black tree: each new node starts red, then recoloring and left/right rotations restore a black root, no red-red parent-child pair, and equal black height on every path.',
  'demo.name.bloom-filter': 'Bloom Filter',
  'demo.tagline.bloom-filter':
      'Bit array + multiple hashes; space-efficient probabilistic set',
  'demo.description.bloom-filter': 'Use an m-bit array and k hash functions to test membership: a negative is always certain, while a positive may be a false positive; visualize insertion, queries and a false positive.',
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
  'demo.name.shell-sort': 'Shell Sort',
  'demo.tagline.shell-sort': 'Insertion sort over shrinking gaps',
  'demo.description.shell-sort': 'Sort subsequences with a shrinking gap, then finish with insertion sort when the gap becomes 1.',
  'demo.name.comb-sort': 'Comb Sort',
  'demo.tagline.comb-sort': 'Shrink the gap to remove small tails',
  'demo.description.comb-sort': 'Compare and swap elements with a large shrinking gap, then finish like bubble sort when the gap is 1.',
  'demo.name.cycle-sort': 'Cycle Sort',
  'demo.tagline.cycle-sort': 'In-place sort with minimal writes',
  'demo.description.cycle-sort': 'Move each element directly to its final position along cycles, minimizing the number of writes.',
  'demo.name.pancake-sort': 'Pancake Sort',
  'demo.tagline.pancake-sort': 'Sort using only prefix reversals',
  'demo.description.pancake-sort': 'Find the largest unsorted element, flip it to the front with a prefix reversal, then flip it to its final place.',
  'demo.name.counting-sort': 'Counting Sort',
  'demo.tagline.counting-sort': 'Count occurrences of each value',
  'demo.description.counting-sort': 'Count how many times each integer appears, then write values back in ascending order, ideal for small ranges.',
  'demo.name.bucket-sort': 'Bucket Sort',
  'demo.tagline.bucket-sort': 'Distribute into buckets then sort each',
  'demo.description.bucket-sort': 'Distribute values into buckets by range, sort each bucket separately, then concatenate them back.',
  'demo.name.radix-sort': 'Radix Sort',
  'demo.tagline.radix-sort': 'Stable sort digit by digit (LSD)',
  'demo.description.radix-sort': 'Starting from the least significant digit, stably counting-sort by each digit until all numbers are ordered.',
  'demo.name.pigeonhole-sort': 'Pigeonhole Sort',
  'demo.tagline.pigeonhole-sort': 'One hole per value in the range',
  'demo.description.pigeonhole-sort': 'When integers fall in a small contiguous range, place each value in its own hole and read them in order.',
  'demo.name.fibonacci': 'Fibonacci Number',
  'demo.tagline.fibonacci': 'Rolling recurrence f(n) = f(n-1) + f(n-2)',
  'demo.description.fibonacci': 'Compute Fibonacci numbers with a one-dimensional DP and keep only the last two values.',
  'demo.name.factorial': 'Factorial',
  'demo.tagline.factorial':
      'Multiply one factor at a time: dp[i] = dp[i-1] × i',
  'demo.description.factorial': 'Build factorials from 1 upward, multiplying the previous result by the next integer each step.',
  'demo.name.catalan-number': 'Catalan Number',
  'demo.tagline.catalan-number':
      'Convolution recurrence C(n) = Σ C(j)·C(n-1-j)',
  'demo.description.catalan-number': 'Compute Catalan numbers by splitting a structure at its root and summing products of subproblem counts.',
  'demo.name.integer-partition': 'Integer Partition',
  'demo.tagline.integer-partition': 'Complete-knapsack style counting',
  'demo.description.integer-partition': 'Count the number of ways to write n as a sum of positive integers with a complete-knapsack style DP.',
  'demo.name.ugly-numbers': 'Ugly Numbers',
  'demo.tagline.ugly-numbers':
      'Merge multiples of 2, 3 and 5 with three pointers',
  'demo.description.ugly-numbers': 'Generate ugly numbers in order by merging the three sorted sequences 2x, 3x and 5x with three pointers.',
  'demo.name.lcs': 'Longest Common Subsequence',
  'demo.tagline.lcs': '2D DP comparing prefixes',
  'demo.description.lcs': 'Fill a table where dp[i][j] is the LCS length of the first i and j characters, then backtrack the answer.',
  'demo.name.longest-palindromic-subsequence':
      'Longest Palindromic Subsequence',
  'demo.tagline.longest-palindromic-subsequence':
      'Interval DP by increasing length',
  'demo.description.longest-palindromic-subsequence': 'Process substrings by increasing length and expand the palindrome when the two ends match.',
  'demo.name.edit-distance': 'Levenshtein Edit Distance',
  'demo.tagline.edit-distance': 'Minimum insert, delete and replace operations',
  'demo.description.edit-distance': 'Compute the minimum number of insert, delete or replace operations needed to transform one string into another.',
  'demo.name.shortest-common-supersequence': 'Shortest Common Supersequence',
  'demo.tagline.shortest-common-supersequence':
      'Use LCS length to build the supersequence',
  'demo.description.shortest-common-supersequence': 'Combine two strings into the shortest supersequence containing both as subsequences using LCS lengths.',
  'demo.name.lis': 'Longest Increasing Subsequence',
  'demo.tagline.lis': 'dp[i] = LIS ending at a[i]',
  'demo.description.lis': 'For each index i compute the LIS length ending at a[i] by checking all smaller previous values.',
  'demo.name.maximum-subarray': 'Maximum Subarray',
  'demo.tagline.maximum-subarray': 'Kadane linear scan',
  'demo.description.maximum-subarray': 'Scan the array once, keeping the best sum ending at the current position and the global maximum.',
  'demo.name.sliding-window': 'Sliding Window',
  'demo.tagline.sliding-window': 'Maintain the sum of a fixed-size window',
  'demo.description.sliding-window': 'Slide a fixed-size window over the array, adding the new element and removing the outgoing one in O(1).',
  'demo.name.boyer-moore': 'Boyer-Moore Majority Vote',
  'demo.tagline.boyer-moore': 'Cancel out different elements',
  'demo.description.boyer-moore': 'Cancel pairs of different elements so that the element occurring more than half remains as the candidate.',
  'demo.name.shortest-unsorted-subarray': 'Shortest Unsorted Subarray',
  'demo.tagline.shortest-unsorted-subarray':
      'Find the shortest range to sort the whole array',
  'demo.description.shortest-unsorted-subarray': 'Locate the first and last positions that violate the sorted order, then expand to include all out-of-place values.',
  'demo.name.knight-tour': 'Knight\'s Tour',
  'demo.tagline.knight-tour': 'Visit every cell once with knight moves',
  'demo.description.knight-tour': 'Use backtracking to find a sequence of knight moves that visits every cell of the board exactly once.',
  'demo.name.sudoku-solver': 'Sudoku Solver',
  'demo.tagline.sudoku-solver':
      'Backtracking with row, column and box constraints',
  'demo.description.sudoku-solver': 'Fill empty cells one by one while checking row, column and 3×3 box constraints and backtracking on conflict.',
  'demo.name.maximum-independent-set': 'Maximum Independent Set',
  'demo.tagline.maximum-independent-set':
      'Choose a largest set with no adjacent vertices',
  'demo.description.maximum-independent-set': 'Use backtracking to select a largest set of vertices such that no two selected vertices are connected by an edge.',
  'demo.name.subset-sum': 'Subset Sum',
  'demo.tagline.subset-sum': 'Backtrack to reach the target sum',
  'demo.description.subset-sum': 'Decide for each element whether to include it, pruning when the running sum exceeds the target.',
  'demo.name.sum-of-subsets': 'Sum of Subsets',
  'demo.tagline.sum-of-subsets': 'Find all subsets with the target sum',
  'demo.description.sum-of-subsets': 'Enumerate all subsets whose sum equals the target, showing each include/exclude branch and backtracking.',
  'demo.name.activity-selection': 'Activity Selection',
  'demo.tagline.activity-selection': 'Pick activities by earliest finish time',
  'demo.description.activity-selection': 'Sort by finish time and greedily pick every activity that starts after the last selected one ends.',
  'demo.name.fractional-knapsack': 'Fractional Knapsack',
  'demo.tagline.fractional-knapsack': 'Take items by value-to-weight ratio',
  'demo.description.fractional-knapsack': 'Sort items by unit value and greedily take whole items or a fraction until the capacity is full.',
  'demo.name.job-sequencing': 'Job Sequencing with Deadline',
  'demo.tagline.job-sequencing': 'Schedule profitable jobs before deadlines',
  'demo.description.job-sequencing': 'Sort jobs by profit and greedily place each job in the latest free slot before its deadline.',
  'demo.name.optimal-merge-pattern': 'Optimal Merge Pattern',
  'demo.tagline.optimal-merge-pattern':
      'Merge the two smallest files each time',
  'demo.description.optimal-merge-pattern': 'Repeatedly merge the two smallest files with a min-heap so the total merge cost is minimized.',
  'demo.name.closest-pair': 'Closest Pair of Points',
  'demo.tagline.closest-pair': 'Divide by x and check the strip',
  'demo.description.closest-pair': 'Split points by x, solve both halves recursively and only check points inside the middle strip.',
  'demo.name.strassen-multiplication': 'Strassen Matrix Multiplication',
  'demo.tagline.strassen-multiplication': '7 submatrix products instead of 8',
  'demo.description.strassen-multiplication': 'Use seven recursive submatrix multiplications instead of eight to reduce the exponent from 3 toward 2.807.',
  'demo.name.karatsuba-multiplication': 'Karatsuba Multiplication',
  'demo.tagline.karatsuba-multiplication':
      'Split numbers and use 3 recursive products',
  'demo.description.karatsuba-multiplication': 'Split each number into high and low parts and combine three recursive products with additions and subtractions.',
  'demo.name.topological-sort': 'Topological Sort',
  'demo.tagline.topological-sort': 'Kahn algorithm with indegree queue',
  'demo.description.topological-sort': 'Repeatedly take indegree-zero vertices from a queue and remove their outgoing edges; detect cycles if the order is shorter than V.',
  'demo.name.bipartiteness-test': 'Bipartiteness Test',
  'demo.tagline.bipartiteness-test': 'BFS two-coloring to detect odd cycles',
  'demo.description.bipartiteness-test': 'Color vertices alternately during BFS; if an edge connects two vertices of the same color, the graph contains an odd cycle.',
  'demo.name.floyd-warshall': 'Floyd-Warshall Algorithm',
  'demo.tagline.floyd-warshall':
      'All-pairs shortest paths by intermediate vertices',
  'demo.description.floyd-warshall': 'Use dynamic programming over intermediate vertices to compute the shortest distance between every pair of vertices.',
  'demo.name.tarjan-scc': 'Tarjan Strongly Connected Components',
  'demo.tagline.tarjan-scc': 'DFS stack and low values find SCCs',
  'demo.description.tarjan-scc': 'A single DFS with dfn and low values and a stack finds every strongly connected component of a directed graph.',
  'demo.name.bridges-articulation-points': 'Bridges and Articulation Points',
  'demo.tagline.bridges-articulation-points':
      'Use low values to find cut edges and vertices',
  'demo.description.bridges-articulation-points': 'Run DFS and use tin and low values to detect edges whose removal disconnects the graph and vertices that do the same.',
  'demo.name.lowest-common-ancestor': 'Lowest Common Ancestor',
  'demo.tagline.lowest-common-ancestor':
      'Climb parents until the two nodes meet',
  'demo.description.lowest-common-ancestor': 'Align depths by climbing the deeper node, then move both nodes upward together until they meet at the LCA.',
  'demo.name.page-rank': 'PageRank',
  'demo.tagline.page-rank': 'Iterative ranking from incoming links',
  'demo.description.page-rank': 'Iteratively update each node rank from the ranks and outdegrees of incoming neighbors with a damping factor.',
  'demo.name.longest-common-substring': 'Longest Common Substring',
  'demo.tagline.longest-common-substring':
      '2D DP for a common contiguous substring',
  'demo.description.longest-common-substring': 'Use a two-dimensional DP where dp[i][j] is the length of the longest common substring ending at both positions.',
  'demo.name.rabin-karp': 'Rabin-Karp String Matching',
  'demo.tagline.rabin-karp': 'Rolling hash filters windows then verifies',
  'demo.description.rabin-karp': 'Use a polynomial rolling hash to filter candidate windows in O(1) and verify characters only when hashes match.',
  'demo.name.kmp': 'Knuth-Morris-Pratt String Matching',
  'demo.tagline.kmp': 'Prefix function skips matched prefixes on mismatch',
  'demo.description.kmp': 'Precompute the lps prefix function, then scan the text without moving the index backward on mismatches.',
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
  String get templatesPinned => 'Pinned Templates';
  @override
  String get leetcodePinned => 'Pinned LeetCode';
  @override
  String get demosAll => 'All';
  @override
  String get demosEmpty => 'No matching demos';
  @override
  String get demosSearchHint => 'Search demo name or description';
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
  String get navLeetCode => 'LeetCode';
  @override
  String get leetcodeTitle => 'LeetCode Top 100';
  @override
  String get leetcodeSubtitle => 'LeetCode Top 100';
  @override
  String get leetcodeSearchHint => 'Search problem number or title';
  @override
  String get leetcodeEmpty => 'No matching problems';
  @override
  String get leetcodeAllTypes => 'All types';
  @override
  String get leetcodeProblemLink => 'Problem link';
  @override
  String get leetcodeLinkCopied => 'Problem link copied';
  @override
  String leetcodeCount(int count) => '$count problems';
  @override
  String get leetcodeAnnotation => 'Solution Notes';
  @override
  String get leetcodeCode => 'Code';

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
  String get settingsPinned => 'Pinned items';
  @override
  String get settingsPinnedLimit => 'Pin limit';
  @override
  String pinnedLimitOption(int limit) => '$limit';
  @override
  String get settingsPinnedHint =>
      'Use the pin icon on demo, template and LeetCode cards to keep favorites at the top of each list.';
  @override
  String get settingsTemplate => 'Default template language';
  @override
  String get settingsTemplateHint =>
      'Programming language selected when opening the Templates page.';
  @override
  String get settingsTemplateLineNumbers => 'Show code line numbers';
  @override
  String get settingsTemplateLineNumbersHint =>
      'Display line numbers beside code blocks on template detail pages. On by default.';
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
  'leetcodeType.array': '配列',
  'leetcodeType.hashTable': 'ハッシュテーブル',
  'leetcodeType.twoPointers': '2ポインタ',
  'leetcodeType.slidingWindow': 'スライディングウィンドウ',
  'leetcodeType.string': '文字列',
  'leetcodeType.linkedList': '連結リスト',
  'leetcodeType.stack': 'スタック',
  'leetcodeType.queue': 'キュー',
  'leetcodeType.tree': '木',
  'leetcodeType.graph': 'グラフ',
  'leetcodeType.heap': 'ヒープ',
  'leetcodeType.trie': 'トライ木',
  'leetcodeType.binarySearch': '二分探索',
  'leetcodeType.backtracking': 'バックトラック',
  'leetcodeType.dynamicProgramming': '動的計画法',
  'leetcodeType.greedy': '貪欲法',
  'leetcodeType.sorting': 'ソート',
  'leetcodeType.bitManipulation': 'ビット操作',
  'leetcodeType.matrix': '行列',
  'leetcodeType.design': '設計',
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
  'demo.name.skip-list': 'スキップリスト',
  'demo.tagline.skip-list': '多層インデックス付き連結リスト、探索と挿入は平均 O(log n)',
  'demo.description.skip-list':
      '整列済み連結リストに複数のランダムなインデックス層を設け、最上位から層を下げながら探索・挿入・削除する様子を可視化します。',
  'demo.name.trie': 'トライ木（Trie）',
  'demo.tagline.trie': '共通接頭辞の木、挿入と検索はともに O(L)',
  'demo.description.trie':
      '文字ごとに接頭辞の木を構築し、共通の接頭辞を共有します。挿入・検索・接頭辞検索・単語の削除に対応します。',
  'demo.name.b-tree': 'B 木',
  'demo.tagline.b-tree': '満杯のノードを分割して中央値を昇格する多分木',
  'demo.description.b-tree': '次数 4 の B 木（2-3-4 木）の挿入と検索を可視化します。各ノードは最大 3 個のキーを持ち、満杯の子ノードは分割して中央値を親へ昇格し、葉はすべて同じ階層に保たれます。',
  'demo.name.b-plus-tree': 'B+ 木',
  'demo.tagline.b-plus-tree': '内部ノードは区切りキーのみ、葉リンクで範囲検索',
  'demo.description.b-plus-tree': '次数 4 の B+ 木の挿入・検索・範囲検索を可視化します。すべてのキーは同じ階層の葉にあり、内部ノードは案内用の区切りキーのみを保持し、葉は next ポインタで順につながれます。',
  'demo.name.red-black-tree': '赤黒木',
  'demo.tagline.red-black-tree': '再着色と回転で黒高を保つ自己平衡二分探索木',
  'demo.description.red-black-tree': '赤黒木の挿入と検索を可視化します。新しいノードは赤で挿入され、親をたどって再着色し、必要に応じて左回転・右回転を行うことで、根が黒・赤ノードの子は黒・すべての経路の黒高が同じという性質を保ちます。',
  'demo.name.bloom-filter': 'ブルームフィルタ',
  'demo.tagline.bloom-filter': 'ビット配列 + 複数ハッシュ、省メモリな確率的集合',
  'demo.description.bloom-filter': 'm ビットの配列と k 個のハッシュ関数で要素の存在を判定します。存在しないことは確実ですが、存在する場合は偽陽性の可能性があります。挿入・検索・偽陽性の過程を可視化します。',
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
  'demo.name.shell-sort': 'シェルソート',
  'demo.tagline.shell-sort': '縮小する間隔で挿入ソート',
  'demo.description.shell-sort':
      '徐々に縮小する間隔で部分列を挿入ソートし、間隔が 1 になったら通常の挿入ソートで仕上げる。',
  'demo.name.comb-sort': 'コームソート',
  'demo.tagline.comb-sort': '間隔を縮めて小さな要素を移動',
  'demo.description.comb-sort': '大きな間隔で比較・交換し、間隔を 1 にしながらバブルソートのように仕上げる。',
  'demo.name.cycle-sort': 'サイクルソート',
  'demo.tagline.cycle-sort': '書き込み回数最小のインプレースソート',
  'demo.description.cycle-sort': '各要素を最終位置へサイクルに沿って配置し、書き込み回数を最小化する。',
  'demo.name.pancake-sort': 'パンケーキソート',
  'demo.tagline.pancake-sort': '接頭辞反転だけでソート',
  'demo.description.pancake-sort': '未整列部分の最大値を接頭辞反転で先頭に移動し、もう一度反転して末尾に配置する。',
  'demo.name.counting-sort': '数え上げソート',
  'demo.tagline.counting-sort': '各値の出現回数を数える',
  'demo.description.counting-sort': '各整数の出現回数を数え、昇順に書き戻す。値域が小さい整数データに適している。',
  'demo.name.bucket-sort': 'バケットソート',
  'demo.tagline.bucket-sort': 'バケットに分けてから各バケットをソート',
  'demo.description.bucket-sort': '値の範囲でバケットに振り分け、各バケットを個別にソートしてから順番に書き戻す。',
  'demo.name.radix-sort': '基数ソート',
  'demo.tagline.radix-sort': '下位桁から安定に桁ごとにソート',
  'demo.description.radix-sort': '最下位の桁から開始し、各桁ごとに安定な数え上げソートを適用して全体を整列する。',
  'demo.name.pigeonhole-sort': '鳩の巣ソート',
  'demo.tagline.pigeonhole-sort': '値域の各値に一つの巣を用意',
  'demo.description.pigeonhole-sort': '整数が小さな連続値域に収まる場合、各値専用の場所に置いてから順番に読み出す。',
  'demo.name.fibonacci': 'フィボナッチ数',
  'demo.tagline.fibonacci': '漸化式 f(n) = f(n-1) + f(n-2)',
  'demo.description.fibonacci': '一次元 DP でフィボナッチ数を計算し、直近 2 つの値だけを保持する。',
  'demo.name.factorial': '階乗',
  'demo.tagline.factorial': 'dp[i] = dp[i-1] × i を順に計算',
  'demo.description.factorial': '1 から順に、前の結果に次の整数を掛けて階乗を求める。',
  'demo.name.catalan-number': 'カタラン数',
  'demo.tagline.catalan-number': '畳み込み漸化式 C(n) = Σ C(j)·C(n-1-j)',
  'demo.description.catalan-number': '構造を根で分割し、部分問題の数の積を合計してカタラン数を計算する。',
  'demo.name.integer-partition': '整数分割',
  'demo.tagline.integer-partition': '完全ナップサック型の数え上げ',
  'demo.description.integer-partition': '完全ナップサック型の DP で、n を正の整数の和で表す方法の数を数える。',
  'demo.name.ugly-numbers': '醜い数',
  'demo.tagline.ugly-numbers': '3 つのポインタで 2・3・5 の倍数を統合',
  'demo.description.ugly-numbers': '3 つのポインタで 2 倍・3 倍・5 倍の列を統合し、醜い数を順番に生成する。',
  'demo.name.lcs': '最長共通部分列',
  'demo.tagline.lcs': '2 次元 DP で接頭辞を比較',
  'demo.description.lcs': 'dp[i][j] を最初の i 文字と j 文字の LCS 長として表を埋め、そこから解を復元する。',
  'demo.name.longest-palindromic-subsequence': '最長回文部分列',
  'demo.tagline.longest-palindromic-subsequence': '長さ順の区間 DP',
  'demo.description.longest-palindromic-subsequence':
      '部分文字列を長さの小さい順に処理し、両端が一致するときに回文を拡張する。',
  'demo.name.edit-distance': '編集距離',
  'demo.tagline.edit-distance': '挿入・削除・置換の最小回数',
  'demo.description.edit-distance': 'ある文字列を別の文字列に変換するために必要な挿入・削除・置換の最小回数を求める。',
  'demo.name.shortest-common-supersequence': '最短共通超配列',
  'demo.tagline.shortest-common-supersequence': 'LCS 長を使って超配列を構築',
  'demo.description.shortest-common-supersequence':
      'LCS 長を利用して、2 つの文字列を部分列として含む最短の超配列を構築する。',
  'demo.name.lis': '最長増加部分列',
  'demo.tagline.lis': 'dp[i] = a[i] で終わる LIS 長',
  'demo.description.lis': '各位置 i について、それ以前のより小さな値を見て a[i] で終わる LIS 長を求める。',
  'demo.name.maximum-subarray': '最大部分配列',
  'demo.tagline.maximum-subarray': 'Kadane の線形走査',
  'demo.description.maximum-subarray': '配列を一度走査し、現在位置で終わる最良の和と全体の最大値を更新する。',
  'demo.name.sliding-window': 'スライディングウィンドウ',
  'demo.tagline.sliding-window': '固定幅ウィンドウの和を維持',
  'demo.description.sliding-window':
      '固定幅のウィンドウを配列上で滑らせ、新しい要素を足し古い要素を O(1) で除く。',
  'demo.name.boyer-moore': 'Boyer-Moore 多数決',
  'demo.tagline.boyer-moore': '異なる要素を打ち消す',
  'demo.description.boyer-moore': '異なる要素のペアを打ち消し、過半数を占める要素を候補として残す。',
  'demo.name.shortest-unsorted-subarray': '最短未整列部分配列',
  'demo.tagline.shortest-unsorted-subarray': '全体を整列させる最短区間',
  'demo.description.shortest-unsorted-subarray':
      '整列順序を破る最初と最後の位置を見つけ、配置が誤っている値を含むように区間を広げる。',
  'demo.name.knight-tour': 'ナイトツアー',
  'demo.tagline.knight-tour': 'ナイトの移動で全マスを一度ずつ訪れる',
  'demo.description.knight-tour': 'バックトラックで、チェス盤の全マスをちょうど一度ずつ訪れるナイトの経路を探す。',
  'demo.name.sudoku-solver': '数独ソルバー',
  'demo.tagline.sudoku-solver': '行・列・ブロック制約付きバックトラック',
  'demo.description.sudoku-solver':
      '空きマスを順に埋め、行・列・3×3 ブロックの制約を確認しながら衝突時にバックトラックする。',
  'demo.name.maximum-independent-set': '最大独立集合',
  'demo.tagline.maximum-independent-set': '隣接しない頂点の最大集合',
  'demo.description.maximum-independent-set':
      'バックトラックで、選んだ任意の 2 頂点が辺で結ばれないような最大の頂点集合を選ぶ。',
  'demo.name.subset-sum': '部分和問題',
  'demo.tagline.subset-sum': '目標和に届くようバックトラック',
  'demo.description.subset-sum': '各要素を含めるかどうかを選び、現在の和が目標を超えたら枝刈りする。',
  'demo.name.sum-of-subsets': '部分和のすべての解',
  'demo.tagline.sum-of-subsets': '目標和になるすべての部分集合を列挙',
  'demo.description.sum-of-subsets':
      '和が目標値になるすべての部分集合を、選択・非選択の分岐とバックトラックで列挙する。',
  'demo.name.activity-selection': '活動選択',
  'demo.tagline.activity-selection': '終了時刻が最も早い活動を選ぶ',
  'demo.description.activity-selection': '終了時刻順に並べ、最後に選んだ活動が終わった後に始まる活動を貪欲に選ぶ。',
  'demo.name.fractional-knapsack': '分数ナップサック',
  'demo.tagline.fractional-knapsack': '価値/重量比の高い順に詰める',
  'demo.description.fractional-knapsack':
      '単位重量あたりの価値でソートし、容量が満杯になるまで丸ごとまたは一部を貪欲に詰める。',
  'demo.name.job-sequencing': '期限付きジョブスケジューリング',
  'demo.tagline.job-sequencing': '期限前に利益の高いジョブを配置',
  'demo.description.job-sequencing': '利益の高い順に並べ、期限前の最も遅い空き時間枠に各ジョブを貪欲に配置する。',
  'demo.name.optimal-merge-pattern': '最適マージパターン',
  'demo.tagline.optimal-merge-pattern': '毎回最小の 2 ファイルをマージ',
  'demo.description.optimal-merge-pattern':
      '最小ヒープで最小の 2 ファイルを繰り返しマージし、総マージコストを最小化する。',
  'demo.name.closest-pair': '最近点対',
  'demo.tagline.closest-pair': 'x で分割しストリップを確認',
  'demo.description.closest-pair': '点を x 座標で分割し両側を再帰的に解き、中央のストリップ内の点だけを確認する。',
  'demo.name.strassen-multiplication': 'Strassen 行列乗算',
  'demo.tagline.strassen-multiplication': '8 回の代わりに 7 回の部分行列積',
  'demo.description.strassen-multiplication':
      '8 回ではなく 7 回の部分行列積を使って、指数を 3 から約 2.807 に減らす。',
  'demo.name.karatsuba-multiplication': 'Karatsuba 乗算',
  'demo.tagline.karatsuba-multiplication': '数を分割し 3 回の再帰積を使う',
  'demo.description.karatsuba-multiplication':
      '数を上位と下位に分割し、3 回の再帰的な積を加減算で組み合わせる。',
  'demo.name.topological-sort': 'トポロジカルソート',
  'demo.tagline.topological-sort': '入度キューを使う Kahn 法',
  'demo.description.topological-sort':
      '入度が 0 の頂点をキューから取り出し、その出辺を削除する。順序が V 個に満たなければ閉路がある。',
  'demo.name.bipartiteness-test': '二部グラフ判定',
  'demo.tagline.bipartiteness-test': 'BFS の 2 色塗りで奇閉路を検出',
  'demo.description.bipartiteness-test':
      'BFS で頂点を交互に 2 色に塗り、同じ色どうしを結ぶ辺があれば奇閉路が存在する。',
  'demo.name.floyd-warshall': 'Floyd-Warshall アルゴリズム',
  'demo.tagline.floyd-warshall': '中間頂点による全点間最短路',
  'demo.description.floyd-warshall': '中間頂点を順に増やしながら動的計画法で任意の 2 頂点間の最短距離を求める。',
  'demo.name.tarjan-scc': 'Tarjan 強連結成分',
  'demo.tagline.tarjan-scc': 'DFS スタックと low 値で SCC を求める',
  'demo.description.tarjan-scc':
      'dfn と low 値、スタックを使った 1 回の DFS で有向グラフのすべての強連結成分を求める。',
  'demo.name.bridges-articulation-points': '橋と関節点',
  'demo.tagline.bridges-articulation-points': 'low 値で切断辺と切断点を見つける',
  'demo.description.bridges-articulation-points':
      'DFS の tin と low 値を使い、削除するとグラフが非連結になる辺と頂点を検出する。',
  'demo.name.lowest-common-ancestor': '最小共通祖先',
  'demo.tagline.lowest-common-ancestor': '2 つのノードが出会うまで親を辿る',
  'demo.description.lowest-common-ancestor':
      '深い方を親へ上げて深さを揃え、その後 2 つのノードを同時に上げて出会う点を LCA とする。',
  'demo.name.page-rank': 'PageRank',
  'demo.tagline.page-rank': '入リンクから反復的にランキングを計算',
  'demo.description.page-rank': '入ってくる隣接ノードのランクと出次数から、減衰係数を用いて各ノードのランクを反復更新する。',
  'demo.name.longest-common-substring': '最長共通部分文字列',
  'demo.tagline.longest-common-substring': '2 次元 DP で連続する共通部分文字列を求める',
  'demo.description.longest-common-substring':
      'dp[i][j] を両位置で終わる最長共通部分文字列の長さとする 2 次元 DP を使う。',
  'demo.name.rabin-karp': 'Rabin-Karp 文字列探索',
  'demo.tagline.rabin-karp': 'ローリングハッシュで絞り込み文字比較',
  'demo.description.rabin-karp':
      '多項式ローリングハッシュで候補ウィンドウを O(1) で絞り込み、ハッシュが一致したときだけ文字を検証する。',
  'demo.name.kmp': 'KMP 文字列探索',
  'demo.tagline.kmp': '不一致時に舐め合わせた接頭辞をスキップ',
  'demo.description.kmp': 'lps 接頭辞関数を前計算し、不一致時にテキストの位置を戻さず線形に走査する。',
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
  String get templatesPinned => 'ピン留めテンプレート';
  @override
  String get leetcodePinned => 'ピン留め LeetCode';
  @override
  String get demosAll => 'すべて';
  @override
  String get demosEmpty => '条件に合うデモがありません';
  @override
  String get demosSearchHint => 'デモ名または説明を検索';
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
  String get navLeetCode => 'LeetCode';
  @override
  String get leetcodeTitle => 'LeetCode Top 100';
  @override
  String get leetcodeSubtitle => 'LeetCode Top 100';
  @override
  String get leetcodeSearchHint => '問題番号・タイトルを検索';
  @override
  String get leetcodeEmpty => '一致する問題がありません';
  @override
  String get leetcodeAllTypes => 'すべてのタイプ';
  @override
  String get leetcodeProblemLink => '問題リンク';
  @override
  String get leetcodeLinkCopied => '問題リンクをコピーしました';
  @override
  String leetcodeCount(int count) => '$count 問';
  @override
  String get leetcodeAnnotation => '解説';
  @override
  String get leetcodeCode => 'コード';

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
  String get settingsPinned => 'ピン留め項目';
  @override
  String get settingsPinnedLimit => 'ピン留め上限';
  @override
  String pinnedLimitOption(int limit) => '$limit 件';
  @override
  String get settingsPinnedHint =>
      'デモ・テンプレート・LeetCode カードのピンアイコンでよく使う項目をそれぞれの一覧の先頭に固定できます。';
  @override
  String get settingsTemplate => 'テンプレートの既定言語';
  @override
  String get settingsTemplateHint => 'テンプレートページを開いたときに選ばれるプログラミング言語。';
  @override
  String get settingsTemplateLineNumbers => 'コードの行番号を表示';
  @override
  String get settingsTemplateLineNumbersHint =>
      'テンプレート詳細ページのコードブロック左側に行番号を表示します。既定ではオンです。';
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
  'leetcodeType.array': 'Arreglo',
  'leetcodeType.hashTable': 'Tabla hash',
  'leetcodeType.twoPointers': 'Dos punteros',
  'leetcodeType.slidingWindow': 'Ventana deslizante',
  'leetcodeType.string': 'Cadena',
  'leetcodeType.linkedList': 'Lista enlazada',
  'leetcodeType.stack': 'Pila',
  'leetcodeType.queue': 'Cola',
  'leetcodeType.tree': 'Árbol',
  'leetcodeType.graph': 'Grafo',
  'leetcodeType.heap': 'Montículo',
  'leetcodeType.trie': 'Trie',
  'leetcodeType.binarySearch': 'Búsqueda binaria',
  'leetcodeType.backtracking': 'Backtracking',
  'leetcodeType.dynamicProgramming': 'Programación dinámica',
  'leetcodeType.greedy': 'Voraz',
  'leetcodeType.sorting': 'Ordenación',
  'leetcodeType.bitManipulation': 'Manipulación de bits',
  'leetcodeType.matrix': 'Matriz',
  'leetcodeType.design': 'Diseño',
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
  'demo.name.skip-list': 'Lista saltada (Skip List)',
  'demo.tagline.skip-list':
      'Lista con índices multinivel; búsqueda e inserción O(log n) de media',
  'demo.description.skip-list': 'Construye varios niveles aleatorios de índices sobre una lista enlazada ordenada y muestra cómo búsqueda, inserción y borrado bajan de nivel.',
  'demo.name.trie': 'Árbol de prefijos (Trie)',
  'demo.tagline.trie': 'Árbol de prefijos con inserción y búsqueda O(L)',
  'demo.description.trie': 'Construye un árbol de prefijos carácter por carácter que comparte prefijos comunes y admite inserción, búsqueda, consultas por prefijo y eliminación de palabras.',
  'demo.name.b-tree': 'Árbol B',
  'demo.tagline.b-tree':
      'Árbol de búsqueda multicamino que divide y promueve la mediana',
  'demo.description.b-tree': 'Visualiza la inserción y búsqueda en un árbol B de orden 4 (árbol 2-3-4): cada nodo guarda hasta 3 claves, los hijos llenos se dividen para promover la mediana y todas las hojas quedan en el mismo nivel.',
  'demo.name.b-plus-tree': 'Árbol B+',
  'demo.tagline.b-plus-tree':
      'Claves separadoras internas y hojas enlazadas para rangos',
  'demo.description.b-plus-tree': 'Visualiza inserción, búsqueda y consultas por rango en un árbol B+ de orden 4: todas las claves están en las hojas de un mismo nivel, los nodos internos solo guardan separadores y las hojas se enlazan en orden con punteros next.',
  'demo.name.red-black-tree': 'Árbol rojo-negro',
  'demo.tagline.red-black-tree':
      'Árbol binario autoequilibrado con recoloreo y rotaciones',
  'demo.description.red-black-tree': 'Visualiza la inserción y búsqueda en un árbol rojo-negro: cada nodo nuevo nace rojo y luego el recoloreo y las rotaciones izquierda/derecha restauran la raíz negra, la ausencia de padre-hijo rojos y la misma altura negra en todos los caminos.',
  'demo.name.bloom-filter': 'Filtro de Bloom',
  'demo.tagline.bloom-filter':
      'Arreglo de bits + varios hashes; conjunto probabilístico eficiente',
  'demo.description.bloom-filter': 'Usa un arreglo de m bits y k funciones hash para comprobar pertenencia: una respuesta negativa es siempre segura y una positiva puede ser un falso positivo; visualiza inserción, consultas y un falso positivo.',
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
  'demo.name.shell-sort': 'Ordenación Shell',
  'demo.tagline.shell-sort':
      'Insertar por subsecuencias con brechas decrecientes',
  'demo.description.shell-sort': 'Ordena subsecuencias con una brecha que se reduce y termina con inserción cuando la brecha es 1.',
  'demo.name.comb-sort': 'Ordenación Comb',
  'demo.tagline.comb-sort': 'Reduce la brecha para eliminar elementos pequeños',
  'demo.description.comb-sort': 'Compara e intercambia con una brecha grande que decrece y termina como burbuja cuando la brecha es 1.',
  'demo.name.cycle-sort': 'Ordenación por ciclos',
  'demo.tagline.cycle-sort': 'Ordenación in situ con mínimas escrituras',
  'demo.description.cycle-sort': 'Coloca cada elemento en su posición final siguiendo ciclos para minimizar escrituras.',
  'demo.name.pancake-sort': 'Ordenación Panqueque',
  'demo.tagline.pancake-sort': 'Ordena solo con inversiones de prefijo',
  'demo.description.pancake-sort': 'Lleva el mayor elemento al inicio con una inversión de prefijo y luego a su posición final con otra.',
  'demo.name.counting-sort': 'Ordenación por conteo',
  'demo.tagline.counting-sort': 'Cuenta las apariciones de cada valor',
  'demo.description.counting-sort': 'Cuenta las veces que aparece cada entero y los escribe en orden ascendente; ideal para rangos pequeños.',
  'demo.name.bucket-sort': 'Ordenación por cubetas',
  'demo.tagline.bucket-sort': 'Distribuye en cubetas y ordénalas por separado',
  'demo.description.bucket-sort': 'Reparte los valores en cubetas según su rango, ordena cada cubeta y las concatena de vuelta.',
  'demo.name.radix-sort': 'Ordenación Radix',
  'demo.tagline.radix-sort': 'Ordenación estable dígito a dígito (LSD)',
  'demo.description.radix-sort': 'Desde el dígito menos significativo, aplica ordenación por conteo estable a cada dígito hasta ordenar todo.',
  'demo.name.pigeonhole-sort': 'Ordenación por nido de palomas',
  'demo.tagline.pigeonhole-sort': 'Un hueco por cada valor del rango',
  'demo.description.pigeonhole-sort': 'Cuando los enteros están en un rango continuo pequeño, coloca cada valor en su hueco y léelos en orden.',
  'demo.name.fibonacci': 'Número de Fibonacci',
  'demo.tagline.fibonacci': 'Recurrencia f(n) = f(n-1) + f(n-2)',
  'demo.description.fibonacci': 'Calcula los números de Fibonacci con DP unidimensional y conserva solo los dos últimos valores.',
  'demo.name.factorial': 'Factorial',
  'demo.tagline.factorial': 'Multiplica paso a paso: dp[i] = dp[i-1] × i',
  'demo.description.factorial': 'Construye el factorial desde 1 multiplicando el resultado anterior por el siguiente entero.',
  'demo.name.catalan-number': 'Número de Catalan',
  'demo.tagline.catalan-number': 'Recurrencia C(n) = Σ C(j)·C(n-1-j)',
  'demo.description.catalan-number': 'Calcula los números de Catalan dividiendo la estructura en la raíz y sumando productos de subproblemas.',
  'demo.name.integer-partition': 'Partición de enteros',
  'demo.tagline.integer-partition': 'Conteo estilo mochila completa',
  'demo.description.integer-partition': 'Cuenta las formas de escribir n como suma de enteros positivos con un DP tipo mochila completa.',
  'demo.name.ugly-numbers': 'Números feos',
  'demo.tagline.ugly-numbers': 'Mezcla múltiplos de 2, 3 y 5 con tres punteros',
  'demo.description.ugly-numbers': 'Genera números feos en orden mezclando las secuencias 2x, 3x y 5x con tres punteros.',
  'demo.name.lcs': 'Subsecuencia común más larga',
  'demo.tagline.lcs': 'DP 2D comparando prefijos',
  'demo.description.lcs': 'Llena una tabla donde dp[i][j] es la longitud de la LCS de los primeros i y j caracteres y reconstruye la respuesta.',
  'demo.name.longest-palindromic-subsequence':
      'Subsecuencia palindrómica más larga',
  'demo.tagline.longest-palindromic-subsequence':
      'DP de intervalos por longitud creciente',
  'demo.description.longest-palindromic-subsequence': 'Procesa subcadenas por longitud creciente y amplía el palíndromo cuando coinciden los extremos.',
  'demo.name.edit-distance': 'Distancia de edición de Levenshtein',
  'demo.tagline.edit-distance':
      'Mínimas operaciones de inserción, borrado y sustitución',
  'demo.description.edit-distance': 'Calcula el mínimo número de inserciones, borrados y sustituciones para transformar una cadena en otra.',
  'demo.name.shortest-common-supersequence': 'Supersequencia común más corta',
  'demo.tagline.shortest-common-supersequence':
      'Usa la longitud de LCS para construirla',
  'demo.description.shortest-common-supersequence': 'Combina dos cadenas en la supersequencia más corta que contenga ambas como subsecuencias.',
  'demo.name.lis': 'Subsecuencia creciente más larga',
  'demo.tagline.lis': 'dp[i] = LIS que termina en a[i]',
  'demo.description.lis': 'Para cada i calcula la longitud de la LIS que termina en a[i] revisando valores anteriores menores.',
  'demo.name.maximum-subarray': 'Subarreglo máximo',
  'demo.tagline.maximum-subarray': 'Escaneo lineal de Kadane',
  'demo.description.maximum-subarray': 'Recorre el arreglo una vez manteniendo la mejor suma que termina en la posición actual y el máximo global.',
  'demo.name.sliding-window': 'Ventana deslizante',
  'demo.tagline.sliding-window': 'Mantén la suma de una ventana de tamaño fijo',
  'demo.description.sliding-window': 'Desliza una ventana de tamaño fijo sumando el nuevo elemento y restando el saliente en O(1).',
  'demo.name.boyer-moore': 'Voto mayoritario de Boyer-Moore',
  'demo.tagline.boyer-moore': 'Cancela elementos distintos',
  'demo.description.boyer-moore': 'Cancela pares de elementos distintos para que el elemento que aparece más de la mitad quede como candidato.',
  'demo.name.shortest-unsorted-subarray': 'Subarreglo desordenado más corto',
  'demo.tagline.shortest-unsorted-subarray':
      'Encuentra el rango mínimo para ordenar todo',
  'demo.description.shortest-unsorted-subarray': 'Localiza las primeras y últimas posiciones fuera de orden y amplía el rango para incluir los valores desplazados.',
  'demo.name.knight-tour': 'Recorrido del caballo',
  'demo.tagline.knight-tour':
      'Visita cada casilla una vez con movimientos de caballo',
  'demo.description.knight-tour': 'Usa backtracking para encontrar una secuencia de movimientos de caballo que visite cada casilla una sola vez.',
  'demo.name.sudoku-solver': 'Solución de Sudoku',
  'demo.tagline.sudoku-solver':
      'Backtracking con restricciones de fila, columna y caja',
  'demo.description.sudoku-solver': 'Rellena casillas vacías comprobando fila, columna y caja 3×3, y retrocede cuando hay conflicto.',
  'demo.name.maximum-independent-set': 'Conjunto independiente máximo',
  'demo.tagline.maximum-independent-set':
      'Elige el mayor conjunto sin vértices adyacentes',
  'demo.description.maximum-independent-set': 'Usa backtracking para seleccionar el mayor conjunto de vértices donde ningún par esté conectado por una arista.',
  'demo.name.subset-sum': 'Suma de subconjuntos',
  'demo.tagline.subset-sum': 'Backtracking para alcanzar la suma objetivo',
  'demo.description.subset-sum': 'Decide para cada elemento si incluirlo, podando cuando la suma actual supera el objetivo.',
  'demo.name.sum-of-subsets': 'Suma de subconjuntos (todas las soluciones)',
  'demo.tagline.sum-of-subsets':
      'Encuentra todos los subconjuntos con la suma objetivo',
  'demo.description.sum-of-subsets': 'Enumera todos los subconjuntos cuya suma iguala el objetivo mostrando cada rama de incluir o excluir.',
  'demo.name.activity-selection': 'Selección de actividades',
  'demo.tagline.activity-selection':
      'Elige por hora de finalización más temprana',
  'demo.description.activity-selection': 'Ordena por hora de fin y elige con avaricia cada actividad que empieza después de que termina la última.',
  'demo.name.fractional-knapsack': 'Mochila fraccionada',
  'demo.tagline.fractional-knapsack':
      'Toma objetos por valor por unidad de peso',
  'demo.description.fractional-knapsack': 'Ordena por valor unitario y toma objetos completos o fracciones con avaricia hasta llenar la capacidad.',
  'demo.name.job-sequencing': 'Secuenciación de trabajos con plazo',
  'demo.tagline.job-sequencing':
      'Programa trabajos rentables antes de su plazo',
  'demo.description.job-sequencing': 'Ordena por beneficio y coloca cada trabajo en el último hueco libre antes de su fecha límite.',
  'demo.name.optimal-merge-pattern': 'Patrón de fusión óptimo',
  'demo.tagline.optimal-merge-pattern':
      'Fusiona los dos archivos más pequeños cada vez',
  'demo.description.optimal-merge-pattern': 'Fusiona repetidamente los dos archivos más pequeños con un montículo mínimo para minimizar el coste total.',
  'demo.name.closest-pair': 'Par de puntos más cercano',
  'demo.tagline.closest-pair': 'Divide por x y revisa la franja',
  'demo.description.closest-pair': 'Divide los puntos por x, resuelve ambas mitades recursivamente y solo revisa los puntos de la franja central.',
  'demo.name.strassen-multiplication': 'Multiplicación de matrices de Strassen',
  'demo.tagline.strassen-multiplication':
      '7 productos de submatrices en vez de 8',
  'demo.description.strassen-multiplication': 'Usa siete multiplicaciones recursivas de submatrices en lugar de ocho para bajar el exponente de 3 a 2.807.',
  'demo.name.karatsuba-multiplication': 'Multiplicación de Karatsuba',
  'demo.tagline.karatsuba-multiplication':
      'Divide los números y usa 3 productos recursivos',
  'demo.description.karatsuba-multiplication': 'Divide cada número en parte alta y baja y combina tres productos recursivos con sumas y restas.',
  'demo.name.topological-sort': 'Ordenación topológica',
  'demo.tagline.topological-sort':
      'Algoritmo de Kahn con cola de grados de entrada',
  'demo.description.topological-sort': 'Toma repetidamente vértices de grado cero desde una cola y elimina sus aristas salientes; detecta ciclos si el orden es menor que V.',
  'demo.name.bipartiteness-test': 'Prueba de grafo bipartito',
  'demo.tagline.bipartiteness-test':
      'Coloración con BFS para detectar ciclos impares',
  'demo.description.bipartiteness-test': 'Colorea alternativamente durante BFS; si una arista une dos vértices del mismo color, hay un ciclo impar.',
  'demo.name.floyd-warshall': 'Algoritmo de Floyd-Warshall',
  'demo.tagline.floyd-warshall': 'Caminos más cortos entre todos los pares',
  'demo.description.floyd-warshall': 'Usa programación dinámica sobre vértices intermedios para calcular la distancia más corta entre cada par de vértices.',
  'demo.name.tarjan-scc': 'Componentes fuertemente conexos de Tarjan',
  'demo.tagline.tarjan-scc': 'Pila DFS y valores low para hallar SCC',
  'demo.description.tarjan-scc': 'Un solo DFS con valores dfn, low y una pila encuentra cada componente fuertemente conexo del grafo dirigido.',
  'demo.name.bridges-articulation-points': 'Puentes y puntos de articulación',
  'demo.tagline.bridges-articulation-points':
      'Usa valores low para hallar aristas y vértices de corte',
  'demo.description.bridges-articulation-points': 'Ejecuta DFS con valores tin y low para detectar aristas y vértices cuya eliminación desconecta el grafo.',
  'demo.name.lowest-common-ancestor': 'Ancestro común más bajo',
  'demo.tagline.lowest-common-ancestor':
      'Sube por los padres hasta que ambos nodos coincidan',
  'demo.description.lowest-common-ancestor': 'Iguala profundidades subiendo el nodo más profundo y luego sube ambos hasta que coincidan en el LCA.',
  'demo.name.page-rank': 'PageRank',
  'demo.tagline.page-rank': 'Ranking iterativo a partir de enlaces entrantes',
  'demo.description.page-rank': 'Actualiza iterativamente el rango de cada nodo usando los rangos y grados de salida de sus vecinos entrantes con un factor de amortiguación.',
  'demo.name.longest-common-substring': 'Subcadena común más larga',
  'demo.tagline.longest-common-substring':
      'DP 2D para la subcadena común contigua',
  'demo.description.longest-common-substring': 'Usa un DP bidimensional donde dp[i][j] es la longitud de la subcadena común más larga que termina en ambas posiciones.',
  'demo.name.rabin-karp': 'Coincidencia de cadenas Rabin-Karp',
  'demo.tagline.rabin-karp': 'El hash rodante filtra ventanas y luego verifica',
  'demo.description.rabin-karp': 'Usa un hash polinómico rodante para filtrar ventanas en O(1) y verifica caracteres solo si los hashes coinciden.',
  'demo.name.kmp': 'Coincidencia de cadenas Knuth-Morris-Pratt',
  'demo.tagline.kmp': 'La función de prefijo salta prefijos ya coincidentes',
  'demo.description.kmp': 'Precalcula la función de prefijo lps y escanea el texto sin retroceder el índice en los desajustes.',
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
  String get templatesPinned => 'Plantillas fijadas';
  @override
  String get leetcodePinned => 'LeetCode fijadas';
  @override
  String get demosAll => 'Todas';
  @override
  String get demosEmpty => 'No hay demos que coincidan';
  @override
  String get demosSearchHint => 'Buscar nombre o descripción de demo';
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
  String get navLeetCode => 'LeetCode';
  @override
  String get leetcodeTitle => 'LeetCode Top 100';
  @override
  String get leetcodeSubtitle => 'LeetCode Top 100';
  @override
  String get leetcodeSearchHint => 'Buscar número o título';
  @override
  String get leetcodeEmpty => 'No hay problemas que coincidan';
  @override
  String get leetcodeAllTypes => 'Todos los tipos';
  @override
  String get leetcodeProblemLink => 'Enlace del problema';
  @override
  String get leetcodeLinkCopied => 'Enlace del problema copiado';
  @override
  String leetcodeCount(int count) => '$count problemas';
  @override
  String get leetcodeAnnotation => 'Notas de solución';
  @override
  String get leetcodeCode => 'Código';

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
  String get settingsPinned => 'Elementos fijados';
  @override
  String get settingsPinnedLimit => 'Límite de fijadas';
  @override
  String pinnedLimitOption(int limit) => '$limit';
  @override
  String get settingsPinnedHint =>
      'Usa el icono de chincheta en tarjetas de demos, plantillas y LeetCode para mantener tus favoritos arriba en cada lista.';
  @override
  String get settingsTemplate => 'Lenguaje de plantilla predeterminado';
  @override
  String get settingsTemplateHint =>
      'Lenguaje seleccionado al abrir la página de plantillas.';
  @override
  String get settingsTemplateLineNumbers => 'Mostrar números de línea';
  @override
  String get settingsTemplateLineNumbersHint =>
      'Muestra números de línea junto a los bloques de código en el detalle de plantillas. Activado por defecto.';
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
  static String get templatesPinned => _t.templatesPinned;
  static String get leetcodePinned => _t.leetcodePinned;
  static String get demosAll => _t.demosAll;
  static String get demosEmpty => _t.demosEmpty;
  static String get demosSearchHint => _t.demosSearchHint;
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

  static String get navLeetCode => _t.navLeetCode;
  static String get leetcodeTitle => _t.leetcodeTitle;
  static String get leetcodeSubtitle => _t.leetcodeSubtitle;
  static String get leetcodeSearchHint => _t.leetcodeSearchHint;
  static String get leetcodeEmpty => _t.leetcodeEmpty;
  static String get leetcodeAllTypes => _t.leetcodeAllTypes;
  static String leetcodeCount(int count) => _t.leetcodeCount(count);
  static String get leetcodeAnnotation => _t.leetcodeAnnotation;
  static String get leetcodeCode => _t.leetcodeCode;
  static String get leetcodeProblemLink => _t.leetcodeProblemLink;
  static String get leetcodeLinkCopied => _t.leetcodeLinkCopied;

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
  static String get settingsTemplateLineNumbers =>
      _t.settingsTemplateLineNumbers;
  static String get settingsTemplateLineNumbersHint =>
      _t.settingsTemplateLineNumbersHint;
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

  /// 固定读取英文内容，供非中文界面展示英文代码注释。
  static String englishContent(String key, String fallback) =>
      _enContent[key] ?? fallback;

  /// 演示详情页文案翻译（精确 + 模板匹配，回退原文）。
  static String demo(String text) => translateDemoText(text, appLanguage);
}
