import 'dart:math';

import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

class KnapsackItem {
  const KnapsackItem({
    required this.name,
    required this.weight,
    required this.value,
  });

  final String name;
  final int weight;
  final int value;
}

class KnapsackFrame {
  const KnapsackFrame({
    required this.dp,
    required this.items,
    required this.capacity,
    required this.selected,
    required this.note,
    required this.codeLine,
    this.row,
    this.col,
    this.take = false,
    this.traceback = false,
    this.done = false,
  });

  /// dp 表快照；-1 表示尚未填写。
  final List<List<int>> dp;
  final List<KnapsackItem> items;
  final int capacity;

  /// 回溯阶段已确认选中的物品下标（0-based）。
  final Set<int> selected;
  final String note;
  final int codeLine;

  /// 当前处理的行（物品序号 1..n）与列（容量）。
  final int? row;
  final int? col;
  final bool take;
  final bool traceback;
  final bool done;
}

/// 0/1 背包动态规划可视化：逐格填表与回溯最优解。
class KnapsackPage extends StatefulWidget {
  const KnapsackPage({super.key});

  @override
  State<KnapsackPage> createState() => _KnapsackPageState();
}

class _KnapsackPageState extends State<KnapsackPage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'dp[0][w] = 0, dp[i][0] = 0   // 边界：没有物品或容量为 0',
    'for i = 1..n:                 // 逐个考虑第 i 件物品',
    '  for w = 0..W:               // 容量从小到大',
    '    if weight[i] > w: dp[i][w] = dp[i-1][w]   // 装不下',
    '    else: dp[i][w] = max(dp[i-1][w],           // 不选',
    '                        dp[i-1][w-weight[i]] + value[i])  // 选',
    '回溯：i = n, w = W',
    '  if dp[i][w] == dp[i-1][w] → 第 i 件未选，i -= 1',
    '  else → 第 i 件入选，w -= weight[i], i -= 1',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('时间复杂度', 'O(n·W)'),
      ComplexityEntry('空间复杂度', 'O(n·W)'),
      ComplexityEntry('空间优化', 'O(W) 滚动数组'),
      ComplexityEntry('问题类型', '0/1 背包（每件至多选一次）'),
    ],
    note: 'dp[i][w] 表示只用前 i 件物品、背包容量为 w 时能获得的最大价值，状态转移为 max(不选第 i 件, 选第 i 件)。回溯 dp 表即可还原具体选中的物品。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _dummy = TextEditingController();

  int _itemCount = 4;
  int _capacity = 8;
  late List<KnapsackItem> _items;
  late List<KnapsackFrame> _frames;

  @override
  void initState() {
    super.initState();
    _items = _randomItems(_itemCount);
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  @override
  void dispose() {
    _dummy.dispose();
    _player.dispose();
    super.dispose();
  }

  List<KnapsackItem> _randomItems(int count) {
    return List<KnapsackItem>.generate(count, (i) {
      return KnapsackItem(
        name: String.fromCharCode(65 + i),
        weight: _random.nextInt(5) + 1,
        value: _random.nextInt(9) + 1,
      );
    });
  }

  List<List<int>> _copyTable(List<List<int>> table) =>
      table.map((row) => List<int>.of(row)).toList(growable: false);

  List<KnapsackFrame> _buildFrames() {
    final n = _items.length;
    final capacity = _capacity;
    final dp = List<List<int>>.generate(
      n + 1,
      (_) => List<int>.filled(capacity + 1, -1),
    );
    for (var w = 0; w <= capacity; w++) {
      dp[0][w] = 0;
    }
    for (var i = 1; i <= n; i++) {
      dp[i][0] = 0;
    }
    final frames = <KnapsackFrame>[
      KnapsackFrame(
        dp: _copyTable(dp),
        items: _items,
        capacity: capacity,
        selected: const <int>{},
        codeLine: 0,
        note: '边界初始化：dp[0][w] = 0（没有物品），dp[i][0] = 0（容量为 0）。其余格子待填。',
      ),
    ];

    for (var i = 1; i <= n; i++) {
      final item = _items[i - 1];
      for (var w = 1; w <= capacity; w++) {
        if (item.weight > w) {
          dp[i][w] = dp[i - 1][w];
          frames.add(
            KnapsackFrame(
              dp: _copyTable(dp),
              items: _items,
              capacity: capacity,
              selected: const <int>{},
              row: i,
              col: w,
              codeLine: 3,
              note:
                  '物品 ${item.name} 重 ${item.weight} > 当前容量 $w，装不下：dp[$i][$w] = dp[${i - 1}][$w] = ${dp[i][w]}',
            ),
          );
        } else {
          final skip = dp[i - 1][w];
          final take = dp[i - 1][w - item.weight] + item.value;
          final takeIt = take > skip;
          dp[i][w] = takeIt ? take : skip;
          frames.add(
            KnapsackFrame(
              dp: _copyTable(dp),
              items: _items,
              capacity: capacity,
              selected: const <int>{},
              row: i,
              col: w,
              take: takeIt,
              codeLine: takeIt ? 5 : 4,
              note:
                  'dp[$i][$w] = max(不选 ${item.name} → $skip, 选 ${item.name} → $take) = ${dp[i][w]}，${takeIt ? "选择物品 ${item.name}" : "不选物品 ${item.name}"}',
            ),
          );
        }
      }
    }

    // 回溯最优解
    var i = n;
    var w = capacity;
    final selected = <int>{};
    frames.add(
      KnapsackFrame(
        dp: _copyTable(dp),
        items: _items,
        capacity: capacity,
        selected: const <int>{},
        row: i,
        col: w,
        traceback: true,
        codeLine: 6,
        note:
            '填表完成，最大价值 dp[$n][$capacity] = ${dp[n][capacity]}。从右下角开始回溯，还原选中的物品。',
      ),
    );
    while (i > 0 && w > 0) {
      final item = _items[i - 1];
      if (dp[i][w] == dp[i - 1][w]) {
        frames.add(
          KnapsackFrame(
            dp: _copyTable(dp),
            items: _items,
            capacity: capacity,
            selected: Set<int>.of(selected),
            row: i,
            col: w,
            traceback: true,
            take: false,
            codeLine: 7,
            note:
                'dp[$i][$w] = ${dp[i][w]} == dp[${i - 1}][$w]，物品 ${item.name} 未被选中：i 减 1',
          ),
        );
        i--;
      } else {
        selected.add(i - 1);
        frames.add(
          KnapsackFrame(
            dp: _copyTable(dp),
            items: _items,
            capacity: capacity,
            selected: Set<int>.of(selected),
            row: i,
            col: w,
            traceback: true,
            take: true,
            codeLine: 8,
            note:
                'dp[$i][$w] = ${dp[i][w]} ≠ dp[${i - 1}][$w] = ${dp[i - 1][w]}，物品 ${item.name} 入选：w 减 ${item.weight}，i 减 1',
          ),
        );
        w -= item.weight;
        i--;
      }
    }
    final chosenNames = selected.toList()..sort();
    final names = chosenNames.map((index) => _items[index].name).join('、');
    final totalWeight = chosenNames.fold<int>(
      0,
      (sum, index) => sum + _items[index].weight,
    );
    frames.add(
      KnapsackFrame(
        dp: _copyTable(dp),
        items: _items,
        capacity: capacity,
        selected: selected,
        traceback: true,
        done: true,
        codeLine: 8,
        note:
            '回溯完成：选中物品 ${names.isEmpty ? "无" : names}，总重量 $totalWeight / $capacity，最大价值 ${dp[n][capacity]}。',
      ),
    );
    return frames;
  }

  void _reload() {
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  void _randomizeItems() {
    setState(() {
      _items = _randomItems(_itemCount);
    });
    _reload();
  }

  void _changeItemCount(int count) {
    final next = count.clamp(3, 5);
    if (next == _itemCount) return;
    setState(() {
      _itemCount = next;
      _items = _randomItems(next);
    });
    _reload();
  }

  void _changeCapacity(int capacity) {
    final next = capacity.clamp(4, 12);
    if (next == _capacity) return;
    setState(() => _capacity = next);
    _reload();
  }

  void _resetSolution() {
    _player.load(_frames.length);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final n = frame.items.length;
        final maxValue = frame.dp[n][frame.capacity];
        var filled = 0;
        for (final row in frame.dp) {
          for (final cell in row) {
            if (cell >= 0) filled++;
          }
        }
        final selectedWeight = frame.selected.fold<int>(
          0,
          (sum, itemIndex) => sum + frame.items[itemIndex].weight,
        );
        final showTraceStats = frame.traceback;
        return DemoPageScaffold(
          title: S.content('demo.name.knapsack', '背包可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.grid_view_rounded,
              trailing: DemoText(
                'n = $n · W = ${frame.capacity}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ItemCards(frame: frame),
                  const SizedBox(height: 10),
                  _KnapsackTableView(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty)
                    DemoNoteBox(
                      text: frame.note,
                      accent: frame.done
                          ? AppColors.tertiary
                          : frame.traceback
                          ? AppColors.secondary
                          : null,
                    ),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, '当前填表格'),
                      (AppColors.tertiary, '选择该物品'),
                      (AppColors.secondary, '回溯路径'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('最大价值', '$maxValue'),
                      ('已填格子', '$filled / ${(n + 1) * (frame.capacity + 1)}'),
                      (
                        '已选物品',
                        showTraceStats ? '${frame.selected.length} 件' : '—',
                      ),
                      ('总重量', showTraceStats ? '$selectedWeight' : '—'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.controls,
              icon: Icons.tune_rounded,
              child: PlaybackBar(
                isPlaying: _player.isPlaying,
                canPlay: _player.totalFrames > 1,
                canStepForward: _player.canStepForward,
                canStepBack: _player.canStepBack,
                onPlayPause: _player.togglePlay,
                onStepForward: _player.stepForward,
                onStepBack: _player.stepBack,
                onReset: _resetSolution,
                onRandom: _randomizeItems,
                speed: _player.speed,
                onSpeedChanged: _player.setSpeed,
                currentStep: index,
                totalSteps: _player.totalSteps,
                showBack: true,
                extra: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    LabeledSlider(
                      label: '物品数',
                      value: _itemCount.toDouble(),
                      min: 3,
                      max: 5,
                      divisions: 2,
                      valueText: '$_itemCount',
                      width: 130,
                      onChanged: (value) => _changeItemCount(value.round()),
                    ),
                    LabeledSlider(
                      label: '容量 W',
                      value: _capacity.toDouble(),
                      min: 4,
                      max: 12,
                      divisions: 8,
                      valueText: '$_capacity',
                      width: 130,
                      onChanged: (value) => _changeCapacity(value.round()),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            PseudoCodeCard(lines: _pseudo, activeLine: frame.codeLine),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.knapsack', '0/1 背包')),
              text: '给定若干物品，每件物品有重量和价值，背包容量有限，每件物品最多选一次，求能装入背包的最大总价值。动态规划用 dp[i][w] 记录前 i 件物品在容量 w 下的最优值，按行逐格填写表格，答案位于右下角 dp[n][W]；再从右下角逆向回溯，即可得到具体选择了哪些物品。',
            ),
          ],
        );
      },
    );
  }
}

class _ItemCards extends StatelessWidget {
  const _ItemCards({required this.frame});

  final KnapsackFrame frame;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < frame.items.length; i++)
          _ItemCard(
            item: frame.items[i],
            selected: frame.selected.contains(i),
            active: frame.traceback && frame.row == i + 1,
          ),
      ],
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({
    required this.item,
    required this.selected,
    required this.active,
  });

  final KnapsackItem item;
  final bool selected;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AppColors.tertiary
        : active
        ? AppColors.secondary
        : AppColors.outline;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: selected || active
            ? color.withValues(alpha: 0.14)
            : AppColors.surfaceHigh.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withValues(alpha: selected || active ? 0.85 : 0.6),
          width: selected || active ? 1.4 : 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: (selected ? AppColors.tertiary : AppColors.primary)
                  .withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: DemoText(
              item.name,
              style: TextStyle(
                color: selected ? AppColors.tertiary : AppColors.textPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 7),
          DemoText(
            '重 ${item.weight} · 值 ${item.value}',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 11.5,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (selected) ...[
            const SizedBox(width: 5),
            Icon(
              Icons.check_circle_rounded,
              size: 14,
              color: AppColors.tertiary,
            ),
          ],
        ],
      ),
    );
  }
}

class _KnapsackTableView extends StatelessWidget {
  const _KnapsackTableView({required this.frame});

  final KnapsackFrame frame;

  static const double _cellWidth = 38;
  static const double _cellHeight = 30;
  static const double _headerWidth = 34;

  @override
  Widget build(BuildContext context) {
    final n = frame.items.length;
    final capacity = frame.capacity;
    final tableWidth = _headerWidth + (capacity + 1) * _cellWidth;
    final tableHeight = (n + 1) * _cellHeight + 22;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DemoText(
            'dp[i][w] 表格：行 = 前 i 件物品，列 = 背包容量 w',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 10.5),
          ),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              height: tableHeight,
              child: Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: _headerWidth,
                        height: 22,
                        child: Center(
                          child: DemoText(
                            'i\\w',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      for (var w = 0; w <= capacity; w++)
                        SizedBox(
                          width: _cellWidth,
                          height: 22,
                          child: Center(
                            child: DemoText(
                              '$w',
                              style: TextStyle(
                                color:
                                    frame.col == w &&
                                        frame.traceback &&
                                        frame.row != null
                                    ? AppColors.secondary
                                    : AppColors.textSecondary,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  for (var i = 0; i <= n; i++)
                    Row(
                      children: [
                        SizedBox(
                          width: _headerWidth,
                          height: _cellHeight,
                          child: Center(
                            child: DemoText(
                              i == 0 ? '0' : frame.items[i - 1].name,
                              style: TextStyle(
                                color: i > 0 && frame.selected.contains(i - 1)
                                    ? AppColors.tertiary
                                    : frame.row == i
                                    ? AppColors.warning
                                    : AppColors.textSecondary,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        for (var w = 0; w <= capacity; w++)
                          _DpCell(
                            value: frame.dp[i][w],
                            current: frame.row == i && frame.col == w,
                            take: frame.take,
                            traceback: frame.traceback,
                          ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DpCell extends StatelessWidget {
  const _DpCell({
    required this.value,
    required this.current,
    required this.take,
    required this.traceback,
  });

  final int value;
  final bool current;
  final bool take;
  final bool traceback;

  @override
  Widget build(BuildContext context) {
    final Color? accent = !current
        ? null
        : traceback
        ? (take ? AppColors.tertiary : AppColors.secondary)
        : take
        ? AppColors.tertiary
        : AppColors.warning;
    return Container(
      width: _KnapsackTableView._cellWidth - 2,
      height: _KnapsackTableView._cellHeight - 2,
      margin: const EdgeInsets.all(1),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: accent != null
            ? accent.withValues(alpha: 0.18)
            : value >= 0
            ? AppColors.surface.withValues(alpha: 0.7)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color:
              accent ??
              (value >= 0
                  ? AppColors.outline.withValues(alpha: 0.55)
                  : AppColors.outline.withValues(alpha: 0.28)),
          width: accent != null ? 1.5 : 1,
        ),
        boxShadow: [
          if (accent != null)
            BoxShadow(
              color: accent.withValues(alpha: 0.28),
              blurRadius: 6,
              spreadRadius: 0.5,
            ),
        ],
      ),
      child: DemoText(
        value >= 0 ? '$value' : '·',
        style: TextStyle(
          color: value >= 0
              ? (accent ?? AppColors.textPrimary)
              : AppColors.textSecondary.withValues(alpha: 0.55),
          fontSize: 11,
          fontWeight: accent != null || value >= 0
              ? FontWeight.w700
              : FontWeight.w400,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
