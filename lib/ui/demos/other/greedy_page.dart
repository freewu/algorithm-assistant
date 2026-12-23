import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/frame_demo_view.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum GreedyMode {
  activitySelection(
    'activity-selection',
    '活动选择',
    'Activity Selection',
    '每次选择结束时间最早且不冲突的活动',
  ),
  fractionalKnapsack(
    'fractional-knapsack',
    '分数背包',
    'Fractional Knapsack',
    '按单位重量价值从高到低装入物品，可装入部分物品',
  ),
  jobSequencing(
    'job-sequencing',
    '带截止时间的作业调度',
    'Job Sequencing with Deadline',
    '按利润从高到低安排作业，尽量填入最晚空闲时间槽',
  ),
  optimalMerge(
    'optimal-merge-pattern',
    '最优合并模式',
    'Optimal Merge Pattern',
    '每次合并当前最小的两个文件，使总合并代价最小',
  );

  const GreedyMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class GreedyRow {
  const GreedyRow({
    required this.label,
    required this.detail,
    this.progress,
    this.selected = false,
    this.active = false,
    this.rejected = false,
  });

  final String label;
  final String detail;
  final double? progress;
  final bool selected;
  final bool active;
  final bool rejected;
}

class GreedyFrame {
  const GreedyFrame({
    required this.codeLine,
    required this.note,
    required this.result,
    this.rows = const [],
    this.values = const [],
    this.labels,
    this.active = const {},
    this.selected = const {},
    this.done = const {},
    this.danger = const {},
    this.extra = const [],
  });

  final int codeLine;
  final String note;
  final String result;
  final List<GreedyRow> rows;
  final List<String> values;
  final List<String>? labels;
  final Set<int> active;
  final Set<int> selected;
  final Set<int> done;
  final Set<int> danger;
  final List<(String, String)> extra;
}

/// 贪心算法：活动选择、分数背包、作业调度、最优合并。
class GreedyPage extends StatefulWidget {
  const GreedyPage({super.key, required this.initialMode});

  final GreedyMode initialMode;

  @override
  State<GreedyPage> createState() => _GreedyPageState();
}

class _GreedyPageState extends State<GreedyPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late GreedyMode _mode;
  late List<GreedyFrame> _frames;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
    _rebuild();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _rebuild() {
    _frames = _buildFrames(_mode);
    _player.load(_frames.length);
  }

  List<GreedyFrame> _buildFrames(GreedyMode mode) {
    switch (mode) {
      case GreedyMode.activitySelection:
        return _activityFrames();
      case GreedyMode.fractionalKnapsack:
        return _knapsackFrames();
      case GreedyMode.jobSequencing:
        return _jobSequencingFrames();
      case GreedyMode.optimalMerge:
        return _optimalMergeFrames();
    }
  }

  List<GreedyFrame> _activityFrames() {
    final activities = <(int, int, String)>[
      (1, 4, 'A'),
      (3, 5, 'B'),
      (0, 6, 'C'),
      (5, 7, 'D'),
      (3, 9, 'E'),
      (5, 9, 'F'),
      (6, 10, 'G'),
      (8, 11, 'H'),
      (8, 12, 'I'),
      (2, 14, 'J'),
    ];
    final sorted = [...activities]..sort((a, b) => a.$2.compareTo(b.$2));
    final selected = <int>{};
    final frames = <GreedyFrame>[];

    List<GreedyRow> rows() => [
      for (var i = 0; i < sorted.length; i++)
        GreedyRow(
          label: sorted[i].$3,
          detail: '区间 [${sorted[i].$1}, ${sorted[i].$2}]',
          progress: sorted[i].$2 / 15,
          selected: selected.contains(i),
        ),
    ];

    frames.add(
      GreedyFrame(
        codeLine: 0,
        note: '按结束时间从小到大排序，优先选结束最早的，给后续活动留下最多时间。',
        result: '候选活动 ${sorted.length} 个',
        rows: rows(),
      ),
    );
    var lastEnd = -1;
    for (var i = 0; i < sorted.length; i++) {
      final activity = sorted[i];
      final ok = activity.$1 >= lastEnd;
      if (ok) {
        selected.add(i);
        lastEnd = activity.$2;
      }
      frames.add(
        GreedyFrame(
          codeLine: ok ? 2 : 3,
          note: ok
              ? '活动 ${activity.$3} [${activity.$1}, ${activity.$2}] 与已选活动不冲突，选择它并更新结束时间 $lastEnd。'
              : '活动 ${activity.$3} [${activity.$1}, ${activity.$2}] 与已选活动时间重叠，跳过。',
          result: '已选 ${selected.length} 个活动',
          rows: [
            for (var j = 0; j < sorted.length; j++)
              GreedyRow(
                label: sorted[j].$3,
                detail: '区间 [${sorted[j].$1}, ${sorted[j].$2}]',
                progress: sorted[j].$2 / 15,
                selected: selected.contains(j),
                active: j == i,
                rejected: j == i && !ok,
              ),
          ],
          extra: [
            ('最近结束时间', '$lastEnd'),
            (
              '已选活动',
              selected.isEmpty
                  ? '∅'
                  : selected.map((i) => sorted[i].$3).join(', '),
            ),
          ],
        ),
      );
    }
    frames.add(
      GreedyFrame(
        codeLine: 4,
        note: '贪心策略结束：最后选出的活动集合数量最大，且任意时刻互不重叠。',
        result: '最多可选 ${selected.length} 个活动',
        rows: rows(),
        extra: [('已选活动', selected.map((i) => sorted[i].$3).join(', '))],
      ),
    );
    return frames;
  }

  List<GreedyFrame> _knapsackFrames() {
    final items = <(String, double, double)>[
      ('物品 1', 10, 60),
      ('物品 2', 20, 100),
      ('物品 3', 30, 120),
      ('物品 4', 15, 90),
      ('物品 5', 25, 75),
    ];
    const capacity = 50.0;
    final sorted = [...items]
      ..sort((a, b) => (b.$3 / b.$2).compareTo(a.$3 / a.$2));
    final taken = List<double>.filled(sorted.length, 0);
    var remaining = capacity;
    var totalValue = 0.0;
    final frames = <GreedyFrame>[];

    List<GreedyRow> rows({int active = -1, bool rejected = false}) => [
      for (var i = 0; i < sorted.length; i++)
        GreedyRow(
          label: sorted[i].$1,
          detail:
              '重量 ${sorted[i].$2.toStringAsFixed(0)} · 价值 ${sorted[i].$3.toStringAsFixed(0)} · 单位价值 ${(sorted[i].$3 / sorted[i].$2).toStringAsFixed(2)}'
              '${taken[i] > 0 ? ' · 已取 ${(taken[i] * 100).round()}%' : ''}',
          progress: taken[i],
          selected: taken[i] > 0,
          active: i == active,
          rejected: i == active && rejected,
        ),
    ];

    frames.add(
      GreedyFrame(
        codeLine: 0,
        note: '分数背包允许只拿物品的一部分，因此按“单位重量价值”降序排序后依次装填是最优的。',
        result: '背包容量 $capacity',
        rows: rows(),
        extra: [
          ('剩余容量', remaining.toStringAsFixed(0)),
          ('总价值', totalValue.toStringAsFixed(1)),
        ],
      ),
    );
    for (var i = 0; i < sorted.length; i++) {
      if (remaining <= 0) break;
      final item = sorted[i];
      final amount = math.min(remaining, item.$2);
      taken[i] = amount / item.$2;
      totalValue += item.$3 * taken[i];
      remaining -= amount;
      final full = (amount - item.$2).abs() < 0.001;
      frames.add(
        GreedyFrame(
          codeLine: full ? 2 : 3,
          note: full
              ? '装入${item.$1}的全部重量 ${item.$2.toStringAsFixed(0)}，获得价值 ${item.$3.toStringAsFixed(0)}。'
              : '剩余容量 $remaining 不足以装下整个${item.$1}，只装入 ${amount.toStringAsFixed(0)} 重量，价值按比例增加 ${(item.$3 * taken[i]).toStringAsFixed(1)}。',
          result: '总价值 = ${totalValue.toStringAsFixed(1)}',
          rows: rows(active: i),
          extra: [
            ('剩余容量', remaining.toStringAsFixed(0)),
            ('总价值', totalValue.toStringAsFixed(1)),
          ],
        ),
      );
    }
    frames.add(
      GreedyFrame(
        codeLine: 4,
        note: '背包已满或所有物品都已考虑完毕，分数背包的贪心解即为最优解。',
        result: '最大价值 = ${totalValue.toStringAsFixed(1)}',
        rows: rows(),
        extra: [
          ('剩余容量', remaining.toStringAsFixed(0)),
          ('总价值', totalValue.toStringAsFixed(1)),
        ],
      ),
    );
    return frames;
  }

  List<GreedyFrame> _jobSequencingFrames() {
    final jobs = <(String, int, int)>[
      ('J1', 2, 100),
      ('J2', 1, 19),
      ('J3', 2, 27),
      ('J4', 1, 25),
      ('J5', 3, 15),
    ];
    final sorted = [...jobs]..sort((a, b) => b.$3.compareTo(a.$3));
    const maxDeadline = 3;
    final slots = List<String?>.filled(maxDeadline, null);
    final scheduled = <int>{};
    final frames = <GreedyFrame>[];
    var totalProfit = 0;

    List<GreedyRow> rows({int active = -1, bool rejected = false}) => [
      for (var i = 0; i < sorted.length; i++)
        GreedyRow(
          label: sorted[i].$1,
          detail: '截止 ${sorted[i].$2} · 利润 ${sorted[i].$3}',
          progress: sorted[i].$3 / 100,
          selected: scheduled.contains(i),
          active: i == active,
          rejected: i == active && rejected,
        ),
    ];

    List<String> slotTexts() => slots.map((s) => s ?? '空闲').toList();
    List<String> slotLabels() => [
      for (var i = 0; i < maxDeadline; i++) 't=${i + 1}',
    ];

    frames.add(
      GreedyFrame(
        codeLine: 0,
        note: '按利润从高到低处理作业；每个作业尽量放到截止时间之前的最晚空闲时间槽，把更早的槽留给截止更早的作业。',
        result: '总利润 = $totalProfit',
        rows: rows(),
        values: slotTexts(),
        labels: slotLabels(),
        extra: [('时间槽', '$maxDeadline 个'), ('总利润', '$totalProfit')],
      ),
    );
    for (var i = 0; i < sorted.length; i++) {
      final job = sorted[i];
      var placed = false;
      for (var t = math.min(job.$2, maxDeadline) - 1; t >= 0; t--) {
        if (slots[t] == null) {
          slots[t] = job.$1;
          scheduled.add(i);
          totalProfit += job.$3;
          placed = true;
          frames.add(
            GreedyFrame(
              codeLine: 2,
              note:
                  '作业 ${job.$1}（截止 ${job.$2}，利润 ${job.$3}）放入最晚空闲时间槽 t=${t + 1}。',
              result: '总利润 = $totalProfit',
              rows: rows(active: i),
              values: slotTexts(),
              labels: slotLabels(),
              active: {t},
              done: {
                for (var k = 0; k < maxDeadline; k++)
                  if (slots[k] != null) k,
              },
              extra: [
                ('当前利润', '$totalProfit'),
                ('已安排', '${scheduled.length} 个作业'),
              ],
            ),
          );
          break;
        }
      }
      if (!placed) {
        frames.add(
          GreedyFrame(
            codeLine: 3,
            note: '作业 ${job.$1} 在其截止时间之前已经没有空闲时间槽，跳过该作业。',
            result: '总利润 = $totalProfit',
            rows: rows(active: i, rejected: true),
            values: slotTexts(),
            labels: slotLabels(),
            done: {
              for (var k = 0; k < maxDeadline; k++)
                if (slots[k] != null) k,
            },
            extra: [
              ('当前利润', '$totalProfit'),
              ('已安排', '${scheduled.length} 个作业'),
            ],
          ),
        );
      }
    }
    frames.add(
      GreedyFrame(
        codeLine: 4,
        note: '所有作业处理完毕。按利润降序 + 最晚可用槽安排，可得到总利润最大的可行调度。',
        result: '最大总利润 = $totalProfit',
        rows: rows(),
        values: slotTexts(),
        labels: slotLabels(),
        done: {
          for (var k = 0; k < maxDeadline; k++)
            if (slots[k] != null) k,
        },
        extra: [('已安排', '${scheduled.length} 个作业'), ('总利润', '$totalProfit')],
      ),
    );
    return frames;
  }

  List<GreedyFrame> _optimalMergeFrames() {
    var heap = <int>[4, 3, 2, 6];
    var totalCost = 0;
    final frames = <GreedyFrame>[];
    final log = <GreedyRow>[];

    List<String> heapLabels() => [
      for (var i = 0; i < heap.length; i++) '文件${i + 1}',
    ];

    frames.add(
      GreedyFrame(
        codeLine: 0,
        note: '每次从当前待合并文件中选择长度最小的两个合并，新文件放回集合，重复直到只剩一个。',
        result: '当前合并代价 = $totalCost',
        values: heap.map((w) => '$w').toList(),
        labels: heapLabels(),
        extra: [('文件数', '${heap.length}'), ('累计代价', '$totalCost')],
      ),
    );
    while (heap.length > 1) {
      heap.sort();
      final a = heap.removeAt(0);
      final b = heap.removeAt(0);
      final merged = a + b;
      totalCost += merged;
      heap.add(merged);
      heap.sort();
      log.add(
        GreedyRow(
          label: '合并 $a + $b',
          detail: '得到长度 $merged，累计代价 $totalCost',
          selected: true,
        ),
      );
      final activeIndex = heap.indexOf(merged);
      frames.add(
        GreedyFrame(
          codeLine: 2,
          note: '选出最小的两个文件 $a 和 $b，合并为长度 $merged，累计合并代价增加 $merged。',
          result: '当前合并代价 = $totalCost',
          rows: List<GreedyRow>.of(log),
          values: heap.map((w) => '$w').toList(),
          labels: heapLabels(),
          selected: activeIndex >= 0 ? {activeIndex} : const {},
          extra: [('合并次数', '${log.length}'), ('累计代价', '$totalCost')],
        ),
      );
    }
    frames.add(
      GreedyFrame(
        codeLine: 3,
        note: '只剩一个文件，合并过程结束；每次合并最小两个文件可保证总合并代价最小。',
        result: '最小总代价 = $totalCost',
        rows: List<GreedyRow>.of(log),
        values: heap.map((w) => '$w').toList(),
        labels: heapLabels(),
        done: {0},
        extra: [('最终文件长度', '${heap.first}'), ('最小总代价', '$totalCost')],
      ),
    );
    return frames;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case GreedyMode.activitySelection:
        return const [
          '按结束时间升序排序活动',
          'lastEnd = -∞',
          'for each 活动 [s, f]:',
          '  if s >= lastEnd: 选择该活动，lastEnd = f',
          '  else: 跳过',
          '返回已选活动',
        ];
      case GreedyMode.fractionalKnapsack:
        return const [
          '按单位价值 v/w 降序排序物品',
          'for each 物品:',
          '  若剩余容量 >= 重量: 整个装入',
          '  否则: 装入剩余容量对应比例，结束',
          '返回总价值',
        ];
      case GreedyMode.jobSequencing:
        return const [
          '按利润降序排序作业',
          'for each 作业 (d, p):',
          '  从 min(d, 最大槽) 向下寻找空闲槽',
          '  找到则安排，累加利润',
          '  否则跳过该作业',
          '返回总利润',
        ];
      case GreedyMode.optimalMerge:
        return const [
          '将文件长度放入最小优先队列',
          'while 队列中超过 1 个元素:',
          '  取出最小的两个 a, b',
          '  合并 a+b 放回队列，累加代价',
          '返回累计合并代价',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case GreedyMode.activitySelection:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n log n)'),
          ComplexityEntry('空间', 'O(1)'),
        ], note: '主要开销是按结束时间排序；已排序输入可做到 O(n)。');
      case GreedyMode.fractionalKnapsack:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n log n)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '与 0/1 背包不同，分数背包允许切分物品，因此贪心策略即可得到最优解。');
      case GreedyMode.jobSequencing:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n log n + n·d)'),
          ComplexityEntry('空间', 'O(d)'),
        ], note: '按利润排序后为每个作业寻找最晚空闲槽；使用并查集优化可接近 O(n log n)。');
      case GreedyMode.optimalMerge:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n log n)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '用最小堆维护文件长度，每次取两次最小值并插入新值，共 n-1 次合并。');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<GreedyFrame>(
      title: S.content('demo.name.${_mode.id}', _mode.label),
      player: _player,
      frames: _frames,
      pseudo: _pseudo,
      complexity: _complexity,
      activeLine: (frame) => frame.codeLine,
      onRandom: () {
        setState(() {
          _frames = _buildFrames(_mode);
          _player.load(_frames.length);
        });
      },
      header: LabChoiceBar<GreedyMode>(
        label: '算法',
        value: _mode,
        options: [for (final mode in GreedyMode.values) (mode, mode.label)],
        onChanged: (mode) {
          if (mode == _mode) return;
          setState(() {
            _mode = mode;
            _rebuild();
          });
        },
      ),
      legend: [
        (AppColors.primary, '已选 / 已安排'),
        (AppColors.orange, '当前考虑'),
        (AppColors.error, '跳过 / 拒绝'),
      ],
      visualization: (context, frame, index) {
        return DemoCard(
          title: S.visualization,
          icon: Icons.auto_awesome_rounded,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (frame.rows.isNotEmpty) ...[
                for (final row in frame.rows)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: _GreedyRowView(row: row),
                  ),
              ],
              if (frame.values.isNotEmpty) ...[
                const SizedBox(height: 4),
                LabDataStrip(
                  values: frame.values,
                  labels: frame.labels,
                  active: frame.active,
                  selected: frame.selected,
                  done: frame.done,
                  danger: frame.danger,
                  cellWidth: 48,
                ),
              ],
              const SizedBox(height: 8),
              DemoNoteBox(text: frame.note),
              const SizedBox(height: 8),
              StatWrap(items: [('结果', frame.result), ...frame.extra]),
            ],
          ),
        );
      },
    );
  }
}

class _GreedyRowView extends StatelessWidget {
  const _GreedyRowView({required this.row});

  final GreedyRow row;

  @override
  Widget build(BuildContext context) {
    final color = row.rejected
        ? AppColors.error
        : row.active
        ? AppColors.orange
        : row.selected
        ? AppColors.primary
        : AppColors.textSecondary;
    final fill = row.rejected
        ? AppColors.error.withValues(alpha: 0.12)
        : row.active
        ? AppColors.orange.withValues(alpha: 0.12)
        : row.selected
        ? AppColors.primary.withValues(alpha: 0.12)
        : AppColors.surfaceHigh.withValues(alpha: 0.45);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: color.withValues(
            alpha: row.active || row.selected || row.rejected ? 0.65 : 0.3,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 58,
            child: DemoText(
              row.label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DemoText(
                  row.detail,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
                if (row.progress != null) ...[
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: row.progress!.clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: AppColors.outline.withValues(
                        alpha: 0.45,
                      ),
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
