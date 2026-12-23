import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/frame_demo_view.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum NumberDpMode {
  fibonacci(
    'fibonacci',
    '斐波那契数',
    'Fibonacci Number',
    '滚动递推 f(n) = f(n-1) + f(n-2)',
  ),
  factorial('factorial', '阶乘', 'Factorial', '逐项累乘 dp[i] = dp[i-1] × i'),
  catalan(
    'catalan-number',
    '卡特兰数',
    'Catalan Number',
    '卷积递推 C(n) = Σ C(j)·C(n-1-j)',
  ),
  integerPartition(
    'integer-partition',
    '整数划分',
    'Integer Partition',
    '完全背包式递推统计划分方案数',
  ),
  uglyNumbers('ugly-numbers', '丑数', 'Ugly Numbers', '三指针合并 2/3/5 的倍数生成丑数');

  const NumberDpMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class NumberDpFrame {
  const NumberDpFrame({
    required this.values,
    required this.active,
    required this.done,
    required this.codeLine,
    required this.note,
    required this.resultLabel,
    required this.result,
  });

  final List<String> values;
  final Set<int> active;
  final Set<int> done;
  final int codeLine;
  final String note;
  final String resultLabel;
  final String result;
}

/// 一维递推动态规划：斐波那契、阶乘、卡特兰数、整数划分、丑数。
class NumberDpPage extends StatefulWidget {
  const NumberDpPage({super.key, required this.initialMode});

  final NumberDpMode initialMode;

  @override
  State<NumberDpPage> createState() => _NumberDpPageState();
}

class _NumberDpPageState extends State<NumberDpPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late NumberDpMode _mode;
  late List<NumberDpFrame> _frames;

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

  List<NumberDpFrame> _buildFrames(NumberDpMode mode) {
    switch (mode) {
      case NumberDpMode.fibonacci:
        return _fibonacci();
      case NumberDpMode.factorial:
        return _factorial();
      case NumberDpMode.catalan:
        return _catalan();
      case NumberDpMode.integerPartition:
        return _integerPartition();
      case NumberDpMode.uglyNumbers:
        return _uglyNumbers();
    }
  }

  List<String> _dpValues(List<int> dp) => dp.map((v) => '$v').toList();

  List<NumberDpFrame> _fibonacci() {
    const n = 10;
    final dp = List<int>.filled(n + 1, 0);
    final frames = <NumberDpFrame>[];
    dp[0] = 0;
    dp[1] = 1;
    frames.add(
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {0, 1},
        done: const {0, 1},
        codeLine: 0,
        note: '边界：dp[0] = 0，dp[1] = 1。',
        resultLabel: 'dp[0..1]',
        result: '0, 1',
      ),
    );
    for (var i = 2; i <= n; i++) {
      dp[i] = dp[i - 1] + dp[i - 2];
      frames.add(
        NumberDpFrame(
          values: _dpValues(dp),
          active: {i, i - 1, i - 2},
          done: {for (var k = 0; k <= i; k++) k},
          codeLine: 2,
          note:
              'dp[$i] = dp[${i - 1}] + dp[${i - 2}] = ${dp[i - 1]} + ${dp[i - 2]} = ${dp[i]}',
          resultLabel: 'dp[$i]',
          result: '${dp[i]}',
        ),
      );
    }
    frames.add(
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {n},
        done: {for (var i = 0; i <= n; i++) i},
        codeLine: 3,
        note: '滚动数组只保留最近两项即可把空间降到 O(1)；当前得到 dp[$n] = ${dp[n]}。',
        resultLabel: 'dp[$n]',
        result: '${dp[n]}',
      ),
    );
    return frames;
  }

  List<NumberDpFrame> _factorial() {
    const n = 6;
    final dp = List<int>.filled(n + 1, 0);
    dp[0] = 1;
    final frames = <NumberDpFrame>[
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {0},
        done: const {0},
        codeLine: 0,
        note: '边界：0! = 1。',
        resultLabel: 'dp[0]',
        result: '1',
      ),
    ];
    for (var i = 1; i <= n; i++) {
      dp[i] = dp[i - 1] * i;
      frames.add(
        NumberDpFrame(
          values: _dpValues(dp),
          active: {i},
          done: {for (var k = 0; k <= i; k++) k},
          codeLine: 1,
          note: 'dp[$i] = dp[${i - 1}] × $i = ${dp[i - 1]} × $i = ${dp[i]}',
          resultLabel: '$i!',
          result: '${dp[i]}',
        ),
      );
    }
    frames.add(
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {n},
        done: {for (var i = 0; i <= n; i++) i},
        codeLine: 2,
        note: '递归写法自顶向下会有大量重复子问题，动态规划自底向上每项只算一次。',
        resultLabel: '$n!',
        result: '${dp[n]}',
      ),
    );
    return frames;
  }

  List<NumberDpFrame> _catalan() {
    const n = 6;
    final dp = List<int>.filled(n + 1, 0);
    dp[0] = 1;
    final frames = <NumberDpFrame>[
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {0},
        done: const {0},
        codeLine: 0,
        note: '边界：C(0) = 1。',
        resultLabel: 'C(0)',
        result: '1',
      ),
    ];
    for (var i = 1; i <= n; i++) {
      var sum = 0;
      for (var j = 0; j < i; j++) {
        sum += dp[j] * dp[i - 1 - j];
      }
      dp[i] = sum;
      frames.add(
        NumberDpFrame(
          values: _dpValues(dp),
          active: {i},
          done: {for (var k = 0; k <= i; k++) k},
          codeLine: 2,
          note:
              'C($i) = ${List<String>.generate(i, (j) => 'C($j)·C(${i - 1 - j})').join(' + ')} = $sum',
          resultLabel: 'C($i)',
          result: '$sum',
        ),
      );
    }
    frames.add(
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {n},
        done: {for (var i = 0; i <= n; i++) i},
        codeLine: 3,
        note: '卡特兰数可用于计数合法括号序列、二叉树形态与栈的出栈序列数。',
        resultLabel: 'C($n)',
        result: '${dp[n]}',
      ),
    );
    return frames;
  }

  List<NumberDpFrame> _integerPartition() {
    const n = 8;
    final dp = List<int>.filled(n + 1, 0);
    dp[0] = 1;
    final frames = <NumberDpFrame>[
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {0},
        done: const {0},
        codeLine: 0,
        note: 'dp[0] = 1，表示空划分有一种方案。',
        resultLabel: 'dp[$n]',
        result: '0',
      ),
    ];
    for (var part = 1; part <= n; part++) {
      for (var sum = part; sum <= n; sum++) {
        dp[sum] += dp[sum - part];
        frames.add(
          NumberDpFrame(
            values: _dpValues(dp),
            active: {sum, sum - part},
            done: {
              for (var k = 0; k <= n; k++)
                if (dp[k] > 0) k,
            },
            codeLine: 3,
            note: '使用 part = $part：dp[$sum] += dp[${sum - part}] → ${dp[sum]}',
            resultLabel: 'dp[$n]',
            result: '${dp[n]}',
          ),
        );
      }
      frames.add(
        NumberDpFrame(
          values: _dpValues(dp),
          active: const {0},
          done: {
            for (var k = 0; k <= n; k++)
              if (dp[k] > 0) k,
          },
          codeLine: 4,
          note: '已完成 part = $part；dp 表示用不超过 $part 的正整数划分各和的方案数。',
          resultLabel: 'dp[$n]',
          result: '${dp[n]}',
        ),
      );
    }
    frames.add(
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {n},
        done: {for (var i = 0; i <= n; i++) i},
        codeLine: 5,
        note: '整数 $n 共有 ${dp[n]} 种无序划分；该递推本质上是完全背包计数模型。',
        resultLabel: 'p($n)',
        result: '${dp[n]}',
      ),
    );
    return frames;
  }

  List<NumberDpFrame> _uglyNumbers() {
    const n = 10;
    final dp = List<int>.filled(n, 0);
    dp[0] = 1;
    var i2 = 0;
    var i3 = 0;
    var i5 = 0;
    final frames = <NumberDpFrame>[
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {0},
        done: const {0},
        codeLine: 0,
        note: '第一个丑数是 1，三个指针 i2、i3、i5 都指向 0。',
        resultLabel: 'ugly[0]',
        result: '1',
      ),
    ];
    for (var i = 1; i < n; i++) {
      final next = [
        dp[i2] * 2,
        dp[i3] * 3,
        dp[i5] * 5,
      ].reduce((a, b) => a < b ? a : b);
      dp[i] = next;
      final chosen = <int>{};
      if (dp[i2] * 2 == next) chosen.add(i2);
      if (dp[i3] * 3 == next) chosen.add(i3);
      if (dp[i5] * 5 == next) chosen.add(i5);
      if (dp[i2] * 2 == next) i2++;
      if (dp[i3] * 3 == next) i3++;
      if (dp[i5] * 5 == next) i5++;
      frames.add(
        NumberDpFrame(
          values: _dpValues(dp),
          active: {i, ...chosen},
          done: {for (var k = 0; k <= i; k++) k},
          codeLine: 3,
          note:
              '取 min(${dp[i2 == 0 ? 0 : i2 - 1] * 2}, 3 的倍数, 5 的倍数) = $next，指针 i2=$i2, i3=$i3, i5=$i5',
          resultLabel: 'ugly[${i + 1}]',
          result: '$next',
        ),
      );
    }
    frames.add(
      NumberDpFrame(
        values: _dpValues(dp),
        active: const {n - 1},
        done: {for (var i = 0; i < n; i++) i},
        codeLine: 4,
        note: '每个丑数只由更小的丑数乘 2、3、5 得到，三指针让生成过程保持线性。',
        resultLabel: '第 $n 个丑数',
        result: '${dp[n - 1]}',
      ),
    );
    return frames;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case NumberDpMode.fibonacci:
        return const [
          'dp[0] = 0; dp[1] = 1',
          'for i = 2 到 n:',
          '  dp[i] = dp[i-1] + dp[i-2]',
          'return dp[n]',
        ];
      case NumberDpMode.factorial:
        return const [
          'dp[0] = 1',
          'for i = 1 到 n: dp[i] = dp[i-1] * i',
          'return dp[n]',
        ];
      case NumberDpMode.catalan:
        return const [
          'dp[0] = 1',
          'for i = 1 到 n:',
          '  dp[i] = Σ dp[j] * dp[i-1-j] (j=0..i-1)',
          'return dp[n]',
        ];
      case NumberDpMode.integerPartition:
        return const [
          'dp[0] = 1',
          'for part = 1 到 n:',
          '  for sum = part 到 n:',
          '    dp[sum] += dp[sum-part]',
          'return dp[n]',
        ];
      case NumberDpMode.uglyNumbers:
        return const [
          'dp[0] = 1; i2=i3=i5=0',
          'for i = 1 到 n-1:',
          '  next = min(dp[i2]*2, dp[i3]*3, dp[i5]*5)',
          '  dp[i] = next; 对应指针前进',
          'return dp[n-1]',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case NumberDpMode.fibonacci:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n)'),
          ComplexityEntry('空间', 'O(n) / O(1)'),
        ], note: '朴素递归 O(2ⁿ)，记忆化或递推可把每个子问题只计算一次。');
      case NumberDpMode.factorial:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '大数阶乘在多数语言中需要使用高精度整数。');
      case NumberDpMode.catalan:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n²)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '通项公式 C(n)=C(2n,n)/(n+1) 在模意义下也可用阶乘逆元 O(n) 计算。');
      case NumberDpMode.integerPartition:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n²)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '外层枚举每种 part，内层正序枚举 sum，对应完全背包的“每种无限个”。');
      case NumberDpMode.uglyNumbers:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '三个指针分别指向尚未乘过 2、3、5 的最早位置，保证每个丑数只生成一次。');
    }
  }

  IconData get _icon {
    switch (_mode) {
      case NumberDpMode.fibonacci:
        return Icons.functions_rounded;
      case NumberDpMode.factorial:
        return Icons.exposure_plus_1_rounded;
      case NumberDpMode.catalan:
        return Icons.account_tree_outlined;
      case NumberDpMode.integerPartition:
        return Icons.grid_view_rounded;
      case NumberDpMode.uglyNumbers:
        return Icons.filter_alt_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<NumberDpFrame>(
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
      header: LabChoiceBar<NumberDpMode>(
        label: '算法',
        value: _mode,
        options: [for (final mode in NumberDpMode.values) (mode, mode.label)],
        onChanged: (mode) {
          if (mode == _mode) return;
          setState(() {
            _mode = mode;
            _rebuild();
          });
        },
      ),
      legend: [(AppColors.primary, '当前计算'), (AppColors.tertiary, '已计算')],
      visualization: (context, frame, index) {
        final maxIndex = frame.values.length - 1;
        return DemoCard(
          title: S.visualization,
          icon: _icon,
          trailing: DemoText(
            'n = $maxIndex',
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
                values: frame.values,
                labels: List<String>.generate(
                  frame.values.length,
                  (i) => i == 0 ? '0' : '$i',
                ),
                active: frame.active,
                done: frame.done,
                cellWidth: 42,
              ),
              const SizedBox(height: 10),
              DemoNoteBox(text: frame.note),
              const SizedBox(height: 8),
              StatWrap(
                items: [
                  (frame.resultLabel, frame.result),
                  ('数组长度', '${frame.values.length}'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
