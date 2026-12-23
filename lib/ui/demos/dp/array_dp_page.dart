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

enum ArrayDpMode {
  lis(
    'lis',
    '最长递增子序列',
    'Longest Increasing Subsequence',
    'dp[i] 以 a[i] 结尾的 LIS 长度',
  ),
  maximumSubarray(
    'maximum-subarray',
    '最大子数组和',
    'Maximum Subarray',
    'Kadane 线性扫描维护当前和',
  ),
  slidingWindow('sliding-window', '滑动窗口', 'Sliding Window', '固定窗口滚动维护窗口和'),
  boyerMoore(
    'boyer-moore',
    '多数投票',
    'Boyer-Moore Majority Vote',
    '抵消法寻找出现次数过半的元素',
  ),
  shortestUnsorted(
    'shortest-unsorted-subarray',
    '最短无序连续子数组',
    'Shortest Unsorted Continuous Subarray',
    '找到最短区间，使该区间排序后整个数组有序',
  );

  const ArrayDpMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class ArrayDpFrame {
  const ArrayDpFrame({
    required this.values,
    required this.active,
    required this.selected,
    required this.done,
    required this.danger,
    required this.codeLine,
    required this.note,
    required this.result,
    this.auxLabel,
    this.auxValues = const [],
    this.auxActive = const {},
    this.auxDone = const {},
    this.extra = const [],
  });

  final List<int> values;
  final Set<int> active;
  final Set<int> selected;
  final Set<int> done;
  final Set<int> danger;
  final int codeLine;
  final String note;
  final String result;
  final String? auxLabel;
  final List<String> auxValues;
  final Set<int> auxActive;
  final Set<int> auxDone;
  final List<(String, String)> extra;
}

/// 线性数据结构上的扫描算法：LIS、最大子数组、滑动窗口、多数投票、最短无序子数组。
class ArrayDpPage extends StatefulWidget {
  const ArrayDpPage({super.key, required this.initialMode});

  final ArrayDpMode initialMode;

  @override
  State<ArrayDpPage> createState() => _ArrayDpPageState();
}

class _ArrayDpPageState extends State<ArrayDpPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late ArrayDpMode _mode;
  late List<ArrayDpFrame> _frames;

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

  List<ArrayDpFrame> _buildFrames(ArrayDpMode mode) {
    switch (mode) {
      case ArrayDpMode.lis:
        return _lisFrames();
      case ArrayDpMode.maximumSubarray:
        return _maxSubarrayFrames();
      case ArrayDpMode.slidingWindow:
        return _slidingWindowFrames();
      case ArrayDpMode.boyerMoore:
        return _boyerMooreFrames();
      case ArrayDpMode.shortestUnsorted:
        return _shortestUnsortedFrames();
    }
  }

  List<ArrayDpFrame> _lisFrames() {
    final a = <int>[10, 9, 2, 5, 3, 7, 101, 18];
    final n = a.length;
    final dp = List<int>.filled(n, 1);
    final frames = <ArrayDpFrame>[
      ArrayDpFrame(
        values: a,
        active: const {0},
        selected: const {},
        done: const {},
        danger: const {},
        codeLine: 0,
        note: '初始化：每个元素单独构成长度 1 的递增子序列，dp 全部为 1。',
        result: 'dp 初始全为 1',
        auxLabel: 'dp 长度',
        auxValues: dp.map((v) => '$v').toList(),
      ),
    ];
    for (var i = 1; i < n; i++) {
      for (var j = 0; j < i; j++) {
        if (a[j] < a[i] && dp[j] + 1 > dp[i]) {
          dp[i] = dp[j] + 1;
          frames.add(
            ArrayDpFrame(
              values: a,
              active: {i, j},
              selected: {j},
              done: {for (var k = 0; k < i; k++) k},
              danger: const {},
              codeLine: 3,
              note:
                  'a[$j] = ${a[j]} < a[$i] = ${a[i]}，dp[$i] = max(dp[$i], dp[$j]+1) = ${dp[i]}',
              result: 'dp[$i] = ${dp[i]}',
              auxLabel: 'dp 长度',
              auxValues: dp.map((v) => '$v').toList(),
              auxActive: {i},
              auxDone: {for (var k = 0; k < i; k++) k},
            ),
          );
        }
      }
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {i},
          selected: const {},
          done: {for (var k = 0; k <= i; k++) k},
          danger: const {},
          codeLine: 4,
          note: '处理完 a[$i] = ${a[i]}，以它结尾的最长递增子序列长度为 ${dp[i]}。',
          result: 'dp[$i] = ${dp[i]}',
          auxLabel: 'dp 长度',
          auxValues: dp.map((v) => '$v').toList(),
          auxActive: {i},
          auxDone: {for (var k = 0; k <= i; k++) k},
        ),
      );
    }
    final best = dp.reduce((x, y) => x > y ? x : y);
    frames.add(
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: const {},
        done: {for (var k = 0; k < n; k++) k},
        danger: const {},
        codeLine: 5,
        note: '所有 dp 取最大值即为整个数组的 LIS 长度；可用 O(n log n) 的贪心 + 二分进一步优化。',
        result: 'LIS 长度 = $best',
        auxLabel: 'dp 长度',
        auxValues: dp.map((v) => '$v').toList(),
        auxDone: {for (var k = 0; k < n; k++) k},
      ),
    );
    return frames;
  }

  List<ArrayDpFrame> _maxSubarrayFrames() {
    final a = <int>[-2, 1, -3, 4, -1, 2, 1, -5, 4];
    final n = a.length;
    var cur = a[0];
    var best = a[0];
    var start = 0;
    var bestStart = 0;
    var bestEnd = 0;
    final frames = <ArrayDpFrame>[
      ArrayDpFrame(
        values: a,
        active: const {0},
        selected: const {0},
        done: const {},
        danger: const {},
        codeLine: 0,
        note: '初始：当前子数组从 a[0] = ${a[0]} 开始，当前和与最大和都为 $cur。',
        result: '当前和 $cur，最大和 $best',
        extra: [('current', '$cur'), ('best', '$best')],
      ),
    ];
    for (var i = 1; i < n; i++) {
      if (cur < 0) {
        cur = a[i];
        start = i;
      } else {
        cur += a[i];
      }
      if (cur > best) {
        best = cur;
        bestStart = start;
        bestEnd = i;
      }
      final window = {for (var k = start; k <= i; k++) k};
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {i},
          selected: window,
          done: {for (var k = 0; k < i; k++) k},
          danger: const {},
          codeLine: 3,
          note:
              '处理 a[$i] = ${a[i]}：当前和 = $cur，最大和 = $best（区间 [$bestStart, $bestEnd]）。',
          result: '最大和 = $best',
          extra: [('currentSum', '$cur'), ('bestSum', '$best')],
        ),
      );
    }
    frames.add(
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: {for (var k = bestStart; k <= bestEnd; k++) k},
        done: {for (var k = 0; k < n; k++) k},
        danger: const {},
        codeLine: 4,
        note: 'Kadane 算法只扫描一遍就得到最大子数组和，区间是 [$bestStart, $bestEnd]。',
        result: '最大和 = $best',
        extra: [
          ('区间', '[$bestStart, $bestEnd]'),
          ('长度', '${bestEnd - bestStart + 1}'),
        ],
      ),
    );
    return frames;
  }

  List<ArrayDpFrame> _slidingWindowFrames() {
    final a = <int>[2, 1, 5, 1, 3, 2, 4, 1];
    const k = 3;
    var sum = 0;
    for (var i = 0; i < k; i++) {
      sum += a[i];
    }
    var best = sum;
    var bestStart = 0;
    final frames = <ArrayDpFrame>[
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: {0, 1, 2},
        done: const {},
        danger: const {},
        codeLine: 0,
        note: '计算第一个长度为 $k 的窗口 [0, ${k - 1}] 的和 = $sum。',
        result: '窗口和 = $sum',
        extra: [('windowSum', '$sum'), ('maxSum', '$best')],
      ),
    ];
    for (var start = 1; start + k <= a.length; start++) {
      final leaving = a[start - 1];
      final entering = a[start + k - 1];
      sum = sum - leaving + entering;
      if (sum > best) {
        best = sum;
        bestStart = start;
      }
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {start - 1, start + k - 1},
          selected: {for (var i = start; i < start + k; i++) i},
          done: {for (var i = 0; i < start; i++) i},
          danger: const {},
          codeLine: 2,
          note:
              '窗口右移到 [$start, ${start + k - 1}]：移出 $leaving、移入 $entering，窗口和 = $sum。',
          result: '最大值 = $best',
          extra: [('windowSum', '$sum'), ('maxSum', '$best')],
        ),
      );
    }
    frames.add(
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: {for (var i = bestStart; i < bestStart + k; i++) i},
        done: {for (var i = 0; i < a.length; i++) i},
        danger: const {},
        codeLine: 3,
        note: '遍历完所有窗口，最大窗口和出现在 [$bestStart, ${bestStart + k - 1}]。',
        result: '最大窗口和 = $best',
        extra: [
          ('区间', '[$bestStart, ${bestStart + k - 1}]'),
          ('maxSum', '$best'),
        ],
      ),
    );
    return frames;
  }

  List<ArrayDpFrame> _boyerMooreFrames() {
    final a = <int>[2, 2, 1, 2, 1, 2, 2];
    final n = a.length;
    int? candidate;
    var count = 0;
    final frames = <ArrayDpFrame>[
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: const {},
        done: const {},
        danger: const {},
        codeLine: 0,
        note: '初始化：候选人 candidate = null，票数 count = 0。',
        result: 'candidate = null, count = 0',
      ),
    ];
    for (var i = 0; i < n; i++) {
      if (count == 0) {
        candidate = a[i];
        count = 1;
      } else if (a[i] == candidate) {
        count++;
      } else {
        count--;
      }
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {i},
          selected: {
            for (var j = 0; j <= i; j++)
              if (candidate != null && a[j] == candidate) j,
          },
          done: {for (var j = 0; j < i; j++) j},
          danger: const {},
          codeLine: 2,
          note:
              '处理 a[$i] = ${a[i]}：candidate = ${candidate ?? '无'}，count = $count',
          result: 'candidate = ${candidate ?? '无'}，count = $count',
          extra: [('candidate', '${candidate ?? '—'}'), ('count', '$count')],
        ),
      );
    }
    frames.add(
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: {
          for (var i = 0; i < n; i++)
            if (candidate != null && a[i] == candidate) i,
        },
        done: {for (var i = 0; i < n; i++) i},
        danger: const {},
        codeLine: 4,
        note: 'Boyer-Moore 投票法最后剩下的候选人即为多数元素候选；严格保证需要再遍历一次验证。',
        result: '多数元素候选 = ${candidate ?? '无'}',
      ),
    );
    return frames;
  }

  List<ArrayDpFrame> _shortestUnsortedFrames() {
    final a = <int>[1, 2, 4, 5, 3, 7, 8, 6, 9];
    final n = a.length;
    final frames = <ArrayDpFrame>[
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: const {},
        done: const {},
        danger: const {},
        codeLine: 0,
        note: '寻找最短的连续子数组，使对该子数组排序后整个数组递增。',
        result: '待扫描',
      ),
    ];
    var l = 0;
    while (l < n - 1 && a[l] <= a[l + 1]) {
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {l, l + 1},
          selected: const {},
          done: {for (var i = 0; i <= l; i++) i},
          danger: const {},
          codeLine: 1,
          note: '左端有序：a[$l] = ${a[l]} <= a[${l + 1}] = ${a[l + 1]}，左指针右移。',
          result: 'l = ${l + 1}',
        ),
      );
      l++;
    }
    if (l == n - 1) {
      frames.add(
        ArrayDpFrame(
          values: a,
          active: const {},
          selected: const {},
          done: {for (var i = 0; i < n; i++) i},
          danger: const {},
          codeLine: 2,
          note: '数组本身已经有序，不需要排序任何区间。',
          result: '最短长度 = 0',
        ),
      );
      return frames;
    }
    var r = n - 1;
    while (r > 0 && a[r] >= a[r - 1]) {
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {r - 1, r},
          selected: const {},
          done: {for (var i = r - 1; i < n; i++) i},
          danger: const {},
          codeLine: 2,
          note: '右端有序：a[$r] = ${a[r]} >= a[${r - 1}] = ${a[r - 1]}，右指针左移。',
          result: 'r = ${r - 1}',
        ),
      );
      r--;
    }
    var minValue = a[l];
    var maxValue = a[l];
    for (var i = l; i <= r; i++) {
      minValue = math.min(minValue, a[i]);
      maxValue = math.max(maxValue, a[i]);
    }
    frames.add(
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: {for (var i = l; i <= r; i++) i},
        done: const {},
        danger: const {},
        codeLine: 3,
        note: '区间 [$l, $r] 内最小值 $minValue，最大值 $maxValue；需要继续向外扩展。',
        result: '区间 [$l, $r]',
      ),
    );
    while (l > 0 && a[l - 1] > minValue) {
      l--;
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {l},
          selected: {for (var i = l; i <= r; i++) i},
          done: const {},
          danger: const {},
          codeLine: 4,
          note: 'a[$l] = ${a[l]} > 区间最小值 $minValue，左端点向左扩展到 $l。',
          result: 'l = $l',
        ),
      );
    }
    while (r < n - 1 && a[r + 1] < maxValue) {
      r++;
      frames.add(
        ArrayDpFrame(
          values: a,
          active: {r},
          selected: {for (var i = l; i <= r; i++) i},
          done: const {},
          danger: const {},
          codeLine: 5,
          note: 'a[$r] = ${a[r]} < 区间最大值 $maxValue，右端点向右扩展到 $r。',
          result: 'r = $r',
        ),
      );
    }
    frames.add(
      ArrayDpFrame(
        values: a,
        active: const {},
        selected: {for (var i = l; i <= r; i++) i},
        done: {for (var i = 0; i < n; i++) i},
        danger: const {},
        codeLine: 6,
        note: '最短无序连续子数组为 [$l, $r]，长度 ${r - l + 1}。',
        result: '最短长度 = ${r - l + 1}',
        extra: [('区间', '[$l, $r]'), ('长度', '${r - l + 1}')],
      ),
    );
    return frames;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case ArrayDpMode.lis:
        return const [
          'dp = 全 1 数组（每个元素自己构成长度 1）',
          'for i = 0 到 n-1:',
          '  for j = 0 到 i-1:',
          '    if a[j] < a[i]: dp[i] = max(dp[i], dp[j] + 1)',
          '  dp[i] 处理完成',
          '返回 max(dp)',
        ];
      case ArrayDpMode.maximumSubarray:
        return const [
          'cur = best = a[0]',
          'for i = 1 到 n-1:',
          '  cur = cur < 0 ? a[i] : cur + a[i]',
          '  best = max(best, cur)',
          '返回 best',
        ];
      case ArrayDpMode.slidingWindow:
        return const [
          'sum = a[0..k-1] 的和; best = sum',
          'for start = 1 到 n-k:',
          '  sum += a[start+k-1] - a[start-1]',
          '  best = max(best, sum)',
          '返回 best',
        ];
      case ArrayDpMode.boyerMoore:
        return const [
          'candidate = null; count = 0',
          'for x in a:',
          '  若 count == 0: candidate = x; count = 1',
          '  否则若 x == candidate: count++',
          '  否则: count--',
          '返回 candidate（可再扫描一次验证）',
        ];
      case ArrayDpMode.shortestUnsorted:
        return const [
          'l = 0; 向右移动直到遇到下降',
          'r = n-1; 向左移动直到遇到上升',
          '找到区间 [l, r] 内最小/最大值',
          '左扩展：while a[l-1] > minValue: l--',
          '右扩展：while a[r+1] < maxValue: r++',
          '返回 r-l+1',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case ArrayDpMode.lis:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n²)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '用 tails 数组 + 二分可以优化到 O(n log n)；本页展示最直观的 O(n²) 状态转移。');
      case ArrayDpMode.maximumSubarray:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n)'),
          ComplexityEntry('空间', 'O(1)'),
        ], note: 'Kadane 算法：当前和为负时另起一段，否则继续累加。');
      case ArrayDpMode.slidingWindow:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n)'),
          ComplexityEntry('空间', 'O(1)'),
        ], note: '窗口每滑动一格只做一次加法和一次减法，不需要重新求和整个窗口。');
      case ArrayDpMode.boyerMoore:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n)'),
          ComplexityEntry('空间', 'O(1)'),
        ], note: '不同元素两两抵消，出现次数超过一半的元素最终一定留下；严格判定需要第二次扫描验证。');
      case ArrayDpMode.shortestUnsorted:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n)'),
          ComplexityEntry('空间', 'O(1)'),
        ], note: '单调栈也可以同样 O(n) 找到左右边界；这里展示先找中间乱序段再向外扩展的写法。');
    }
  }

  IconData get _icon {
    switch (_mode) {
      case ArrayDpMode.lis:
        return Icons.trending_up_rounded;
      case ArrayDpMode.maximumSubarray:
        return Icons.show_chart_rounded;
      case ArrayDpMode.slidingWindow:
        return Icons.crop_free_rounded;
      case ArrayDpMode.boyerMoore:
        return Icons.how_to_vote_rounded;
      case ArrayDpMode.shortestUnsorted:
        return Icons.swap_horiz_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<ArrayDpFrame>(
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
      header: LabChoiceBar<ArrayDpMode>(
        label: '算法',
        value: _mode,
        options: [for (final mode in ArrayDpMode.values) (mode, mode.label)],
        onChanged: (mode) {
          if (mode == _mode) return;
          setState(() {
            _mode = mode;
            _rebuild();
          });
        },
      ),
      legend: [
        (AppColors.primary, '当前元素'),
        (AppColors.orange, '当前区间 / 窗口'),
        (AppColors.tertiary, '已处理'),
      ],
      visualization: (context, frame, index) {
        return DemoCard(
          title: S.visualization,
          icon: _icon,
          trailing: DemoText(
            'n = ${frame.values.length}',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11.5,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LabDataStrip(
                values: frame.values.map((v) => '$v').toList(),
                labels: List<String>.generate(frame.values.length, (i) => '$i'),
                active: frame.active,
                selected: frame.selected,
                done: frame.done,
                danger: frame.danger,
                cellWidth: 40,
              ),
              if (frame.auxValues.isNotEmpty) ...[
                const SizedBox(height: 8),
                DemoText(
                  frame.auxLabel ?? '',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                LabDataStrip(
                  values: frame.auxValues,
                  active: frame.auxActive,
                  done: frame.auxDone,
                  cellWidth: 40,
                ),
              ],
              const SizedBox(height: 10),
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
