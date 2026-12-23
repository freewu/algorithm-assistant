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

enum DivideConquerMode {
  closestPair(
    'closest-pair',
    '最近点对',
    'Closest Pair of Points',
    '按 x 分治，合并时只检查中线附近的条带',
  ),
  strassen(
    'strassen-multiplication',
    'Strassen 矩阵乘法',
    'Strassen Matrix Multiplication',
    '用 7 次子矩阵乘法代替普通分块的 8 次',
  ),
  karatsuba(
    'karatsuba-multiplication',
    'Karatsuba 大整数乘法',
    'Karatsuba Multiplication',
    '把两个 n 位整数拆成三段，用 3 次乘法和加减法合并',
  );

  const DivideConquerMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class DacPoint {
  const DacPoint(this.x, this.y);

  final double x;
  final double y;
}

class DacFrame {
  const DacFrame({
    required this.codeLine,
    required this.note,
    required this.result,
    this.formulas = const [],
    this.values = const [],
    this.labels,
    this.active = const {},
    this.selected = const {},
    this.points = const [],
    this.splitMid,
    this.splitX,
    this.strip = const {},
    this.pairA,
    this.pairB,
    this.activeA,
    this.activeB,
    this.matrixA,
    this.matrixB,
    this.matrixC,
    this.activeC,
    this.activeM,
  });

  final int codeLine;
  final String note;
  final String result;
  final List<(String, String)> formulas;
  final List<String> values;
  final List<String>? labels;
  final Set<int> active;
  final Set<int> selected;
  final List<DacPoint> points;
  final int? splitMid;
  final double? splitX;
  final Set<int> strip;
  final int? pairA;
  final int? pairB;
  final int? activeA;
  final int? activeB;
  final List<List<int>>? matrixA;
  final List<List<int>>? matrixB;
  final List<List<int>>? matrixC;
  final int? activeC;
  final int? activeM;
}

/// 分治法：最近点对、Strassen 矩阵乘法、Karatsuba 乘法。
class DivideConquerPage extends StatefulWidget {
  const DivideConquerPage({super.key, required this.initialMode});

  final DivideConquerMode initialMode;

  @override
  State<DivideConquerPage> createState() => _DivideConquerPageState();
}

class _DivideConquerPageState extends State<DivideConquerPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late DivideConquerMode _mode;
  late List<DacFrame> _frames;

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

  List<DacFrame> _buildFrames(DivideConquerMode mode) {
    switch (mode) {
      case DivideConquerMode.closestPair:
        return _closestPairFrames();
      case DivideConquerMode.strassen:
        return _strassenFrames();
      case DivideConquerMode.karatsuba:
        return _karatsubaFrames();
    }
  }

  List<DacFrame> _closestPairFrames() {
    final raw = <DacPoint>[
      const DacPoint(0.8, 2.1),
      const DacPoint(1.4, 6.8),
      const DacPoint(2.6, 1.2),
      const DacPoint(3.4, 4.9),
      const DacPoint(4.2, 2.4),
      const DacPoint(5.8, 5.6),
      const DacPoint(7.2, 1.7),
      const DacPoint(8.6, 4.1),
    ];
    final sorted = [...raw]..sort((a, b) => a.x.compareTo(b.x));
    final points = List<DacPoint>.of(sorted);
    final frames = <DacFrame>[];
    var bestD = double.infinity;
    int? bestA;
    int? bestB;

    double dist(int i, int j) {
      final dx = points[i].x - points[j].x;
      final dy = points[i].y - points[j].y;
      return math.sqrt(dx * dx + dy * dy);
    }

    String fmt(double d) => d.isFinite ? d.toStringAsFixed(2) : '∞';

    void add({
      required int line,
      required String note,
      int? splitMid,
      double? splitX,
      Set<int> strip = const {},
      int? activeA,
      int? activeB,
      int? pairA,
      int? pairB,
    }) {
      if (frames.length > 4800) return;
      frames.add(
        DacFrame(
          codeLine: line,
          note: note,
          result: '当前最短距离 = ${fmt(bestD)}',
          points: List<DacPoint>.of(points),
          splitMid: splitMid,
          splitX: splitX,
          strip: strip,
          pairA: pairA ?? bestA,
          pairB: pairB ?? bestB,
          activeA: activeA,
          activeB: activeB,
        ),
      );
    }

    add(line: 0, note: '先把所有点按 x 坐标排序，然后用分治法递归处理左右两半，合并时只需检查跨越中线的点对。');

    double solve(int l, int r) {
      if (frames.length > 4800) return bestD;
      add(
        line: 0,
        note: '递归求解区间 [$l, $r]，共 ${r - l + 1} 个点。',
        splitMid: (l + r) ~/ 2,
        splitX: (points[l].x + points[r].x) / 2,
        strip: {for (var i = l; i <= r; i++) i},
      );
      if (r - l <= 2) {
        for (var i = l; i <= r; i++) {
          for (var j = i + 1; j <= r; j++) {
            final d = dist(i, j);
            add(
              line: 1,
              note: '规模 ≤ 3，直接计算点 $i 与点 $j 的距离 = ${d.toStringAsFixed(2)}。',
              splitMid: null,
              strip: {for (var k = l; k <= r; k++) k},
              activeA: i,
              activeB: j,
            );
            if (d < bestD) {
              bestD = d;
              bestA = i;
              bestB = j;
            }
          }
        }
        return bestD;
      }
      final mid = (l + r) ~/ 2;
      final midX = (points[mid].x + points[mid + 1].x) / 2;
      solve(l, mid);
      solve(mid + 1, r);
      final strip = <int>[
        for (var i = l; i <= r; i++)
          if ((points[i].x - midX).abs() < bestD) i,
      ];
      add(
        line: 2,
        note:
            '合并区间 [$l, $r]：中线 x = ${midX.toStringAsFixed(2)}，只保留与中线距离小于当前最短距离 ${fmt(bestD)} 的点，共 ${strip.length} 个。',
        splitMid: mid,
        splitX: midX,
        strip: strip.toSet(),
      );
      strip.sort((a, b) => points[a].y.compareTo(points[b].y));
      for (var i = 0; i < strip.length; i++) {
        for (var j = i + 1; j < strip.length; j++) {
          if (points[strip[j]].y - points[strip[i]].y >= bestD) break;
          final d = dist(strip[i], strip[j]);
          add(
            line: 3,
            note:
                '条带内按 y 排序后比较点 ${strip[i]} 与点 ${strip[j]}，距离 = ${d.toStringAsFixed(2)}。',
            splitMid: mid,
            splitX: midX,
            strip: strip.toSet(),
            activeA: strip[i],
            activeB: strip[j],
          );
          if (d < bestD) {
            bestD = d;
            bestA = strip[i];
            bestB = strip[j];
          }
        }
      }
      return bestD;
    }

    solve(0, points.length - 1);
    frames.add(
      DacFrame(
        codeLine: 4,
        note: '分治结束：最近点对是点 $bestA 与点 $bestB，最小距离为 ${fmt(bestD)}。',
        result: '最近点对距离 = ${fmt(bestD)}（点 $bestA, 点 $bestB）',
        points: List<DacPoint>.of(points),
        pairA: bestA,
        pairB: bestB,
        strip: {?bestA, ?bestB},
      ),
    );
    return frames;
  }

  List<DacFrame> _strassenFrames() {
    final a = <List<int>>[
      [1, 2],
      [3, 4],
    ];
    final b = <List<int>>[
      [5, 6],
      [7, 8],
    ];
    final c = <List<int>>[
      [0, 0],
      [0, 0],
    ];
    final m = List<int?>.filled(7, null);
    final frames = <DacFrame>[];

    List<String> mValues() => [for (final v in m) v == null ? '' : '$v'];

    void add(int line, String note, {int? activeM, int? activeC}) {
      frames.add(
        DacFrame(
          codeLine: line,
          note: note,
          result: '已计算 ${m.where((v) => v != null).length} / 7 个 M 乘积',
          values: mValues(),
          labels: const ['M1', 'M2', 'M3', 'M4', 'M5', 'M6', 'M7'],
          active: {
            ?activeM,
            for (var i = 0; i < m.length; i++)
              if (m[i] != null) i,
          },
          matrixA: [for (final row in a) List<int>.of(row)],
          matrixB: [for (final row in b) List<int>.of(row)],
          matrixC: [for (final row in c) List<int>.of(row)],
          activeC: activeC,
          activeM: activeM,
        ),
      );
    }

    add(0, '把 A、B 分成 2×2 的四个象限；Strassen 通过 7 个子矩阵乘法 M1~M7 来计算结果矩阵 C。');

    m[0] = (a[0][0] + a[1][1]) * (b[0][0] + b[1][1]);
    add(
      1,
      'M1 = (a11 + a22)(b11 + b22) = (${a[0][0]} + ${a[1][1]}) × (${b[0][0]} + ${b[1][1]}) = ${m[0]}',
      activeM: 0,
    );
    m[1] = (a[1][0] + a[1][1]) * b[0][0];
    add(
      1,
      'M2 = (a21 + a22)b11 = (${a[1][0]} + ${a[1][1]}) × ${b[0][0]} = ${m[1]}',
      activeM: 1,
    );
    m[2] = a[0][0] * (b[0][1] - b[1][1]);
    add(
      1,
      'M3 = a11(b12 - b22) = ${a[0][0]} × (${b[0][1]} - ${b[1][1]}) = ${m[2]}',
      activeM: 2,
    );
    m[3] = a[1][1] * (b[1][0] - b[0][0]);
    add(
      1,
      'M4 = a22(b21 - b11) = ${a[1][1]} × (${b[1][0]} - ${b[0][0]}) = ${m[3]}',
      activeM: 3,
    );
    m[4] = (a[0][0] + a[0][1]) * b[1][1];
    add(
      1,
      'M5 = (a11 + a12)b22 = (${a[0][0]} + ${a[0][1]}) × ${b[1][1]} = ${m[4]}',
      activeM: 4,
    );
    m[5] = (a[1][0] - a[0][0]) * (b[0][0] + b[0][1]);
    add(
      1,
      'M6 = (a21 - a11)(b11 + b12) = (${a[1][0]} - ${a[0][0]}) × (${b[0][0]} + ${b[0][1]}) = ${m[5]}',
      activeM: 5,
    );
    m[6] = (a[0][1] - a[1][1]) * (b[1][0] + b[1][1]);
    add(
      1,
      'M7 = (a12 - a22)(b21 + b22) = (${a[0][1]} - ${a[1][1]}) × (${b[1][0]} + ${b[1][1]}) = ${m[6]}',
      activeM: 6,
    );

    final m1 = m[0]!;
    final m2 = m[1]!;
    final m3 = m[2]!;
    final m4 = m[3]!;
    final m5 = m[4]!;
    final m6 = m[5]!;
    final m7 = m[6]!;
    c[0][0] = m1 + m4 - m5 + m7;
    add(
      2,
      'C11 = M1 + M4 - M5 + M7 = $m1 + $m4 - $m5 + $m7 = ${c[0][0]}',
      activeC: 0,
    );
    c[0][1] = m3 + m5;
    add(2, 'C12 = M3 + M5 = $m3 + $m5 = ${c[0][1]}', activeC: 1);
    c[1][0] = m2 + m4;
    add(2, 'C21 = M2 + M4 = $m2 + $m4 = ${c[1][0]}', activeC: 2);
    c[1][1] = m1 - m2 + m3 + m6;
    add(
      2,
      'C22 = M1 - M2 + M3 + M6 = $m1 - $m2 + $m3 + $m6 = ${c[1][1]}',
      activeC: 3,
    );

    frames.add(
      DacFrame(
        codeLine: 3,
        note: 'Strassen 用 7 次乘法替换了普通 2×2 分块的 8 次乘法；当矩阵规模更大时递归使用可降低乘法次数。',
        result: 'C = [[${c[0][0]}, ${c[0][1]}], [${c[1][0]}, ${c[1][1]}]]',
        values: mValues(),
        labels: const ['M1', 'M2', 'M3', 'M4', 'M5', 'M6', 'M7'],
        matrixA: [for (final row in a) List<int>.of(row)],
        matrixB: [for (final row in b) List<int>.of(row)],
        matrixC: [for (final row in c) List<int>.of(row)],
      ),
    );
    return frames;
  }

  List<DacFrame> _karatsubaFrames() {
    const x = 1234;
    const y = 5678;
    const half = 100;
    const xHigh = 12;
    const xLow = 34;
    const yHigh = 56;
    const yLow = 78;
    final z2 = xHigh * yHigh;
    final z0 = xLow * yLow;
    final sumX = xHigh + xLow;
    final sumY = yHigh + yLow;
    final z1 = sumX * sumY - z2 - z0;
    final result = z2 * half * half + z1 * half + z0;
    final frames = <DacFrame>[];

    List<String> zValues({
      bool z0Done = false,
      bool z1Done = false,
      bool z2Done = false,
    }) => [z2Done ? '$z2' : '', z1Done ? '$z1' : '', z0Done ? '$z0' : ''];

    DacFrame frame({
      required int line,
      required String note,
      bool z0Done = false,
      bool z1Done = false,
      bool z2Done = false,
      List<(String, String)> extraFormulas = const [],
      String? resultOverride,
      Set<int> active = const {},
    }) {
      return DacFrame(
        codeLine: line,
        note: note,
        result: resultOverride ?? 'z2=$z2, z1=$z1, z0=$z0',
        values: zValues(z0Done: z0Done, z1Done: z1Done, z2Done: z2Done),
        labels: const ['z2', 'z1', 'z0'],
        active: {...active},
        selected: {if (z2Done) 0, if (z1Done) 1, if (z0Done) 2},
        formulas: [
          ('分解', '$x = $xHigh × $half + $xLow'),
          ('分解', '$y = $yHigh × $half + $yLow'),
          ...extraFormulas,
        ],
      );
    }

    frames.add(
      frame(
        line: 0,
        note:
            '把两个 n 位整数分别拆成高位和低位：$x = $xHigh × $half + $xLow，$y = $yHigh × $half + $yLow。',
      ),
    );
    frames.add(
      frame(
        line: 1,
        note: '先计算高位乘积 z2 = $xHigh × $yHigh = $z2。',
        z2Done: true,
        active: const {0},
        extraFormulas: [('z2', '$xHigh × $yHigh = $z2')],
      ),
    );
    frames.add(
      frame(
        line: 2,
        note: '再计算低位乘积 z0 = $xLow × $yLow = $z0。',
        z2Done: true,
        z0Done: true,
        active: const {2},
        extraFormulas: [('z0', '$xLow × $yLow = $z0')],
      ),
    );
    frames.add(
      frame(
        line: 3,
        note:
            '中间项用 (xH+xL)(yH+yL) - z2 - z0 得到：($xHigh + $xLow) × ($yHigh + $yLow) = ${sumX * sumY}，再减去 z2 和 z0。',
        z2Done: true,
        z0Done: true,
        z1Done: true,
        active: const {1},
        extraFormulas: [('z1', '$sumX × $sumY - $z2 - $z0 = $z1')],
      ),
    );
    frames.add(
      DacFrame(
        codeLine: 4,
        note: '合并三项：x·y = z2·$half² + z1·$half + z0 = $result。',
        result: '$x × $y = $result',
        values: ['$z2', '$z1', '$z0'],
        labels: const ['z2', 'z1', 'z0'],
        selected: const {0, 1, 2},
        formulas: [
          ('合并', '$z2 × ${half * half} + $z1 × $half + $z0'),
          ('结果', '$result'),
        ],
      ),
    );
    return frames;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case DivideConquerMode.closestPair:
        return const [
          '按 x 排序，solve(l, r)',
          '若规模 ≤ 3: 暴力计算所有点对',
          'mid = (l+r)/2; 递归 solve(l,mid), solve(mid+1,r)',
          '取中线附近宽度 < d 的条带点，按 y 排序',
          '检查条带中相邻至多 7 个点，更新最小距离',
        ];
      case DivideConquerMode.strassen:
        return const [
          '将 A、B 分为四个子矩阵',
          '计算 M1 ~ M7（共 7 次子矩阵乘法）',
          'C11 = M1 + M4 - M5 + M7',
          'C12 = M3 + M5; C21 = M2 + M4',
          'C22 = M1 - M2 + M3 + M6',
        ];
      case DivideConquerMode.karatsuba:
        return const [
          'x = xH·B + xL, y = yH·B + yL',
          'z2 = xH × yH',
          'z0 = xL × yL',
          'z1 = (xH+xL)(yH+yL) - z2 - z0',
          'x·y = z2·B² + z1·B + z0',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case DivideConquerMode.closestPair:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n log n)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '合并时条带内每个点最多与后续 7 个点比较，因此合并步骤为线性；朴素两两比较需要 O(n²)。');
      case DivideConquerMode.strassen:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n^log₂7) ≈ O(n^2.807)'),
          ComplexityEntry('空间', 'O(n²)'),
        ], note: '7 次递归乘法加矩阵加减；实际工程中常数较大，通常在小矩阵切换回普通乘法。');
      case DivideConquerMode.karatsuba:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n^log₂3) ≈ O(n^1.585)'),
          ComplexityEntry('空间', 'O(n)'),
        ], note: '把 4 次子乘法降为 3 次，适合大整数乘法；在十进制中通常以 10^k 为分块基数。');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<DacFrame>(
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
      header: LabChoiceBar<DivideConquerMode>(
        label: '算法',
        value: _mode,
        options: [
          for (final mode in DivideConquerMode.values) (mode, mode.label),
        ],
        onChanged: (mode) {
          if (mode == _mode) return;
          setState(() {
            _mode = mode;
            _rebuild();
          });
        },
      ),
      legend: [
        (AppColors.primary, '最优 / 已计算'),
        (AppColors.orange, '当前比较'),
        (AppColors.tertiary, '条带 / 已完成'),
      ],
      visualization: (context, frame, index) {
        return DemoCard(
          title: S.visualization,
          icon: _mode == DivideConquerMode.closestPair
              ? Icons.scatter_plot_rounded
              : Icons.grid_view_rounded,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (frame.points.isNotEmpty)
                _ClosestPairPlot(frame: frame)
              else if (frame.matrixA != null) ...[
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _MatrixBox(
                      label: 'A',
                      values: frame.matrixA!,
                      color: AppColors.primary,
                    ),
                    _MatrixBox(
                      label: 'B',
                      values: frame.matrixB!,
                      color: AppColors.primary,
                    ),
                    _MatrixBox(
                      label: 'C',
                      values: frame.matrixC!,
                      color: AppColors.orange,
                      activeIndex: frame.activeC,
                    ),
                  ],
                ),
                if (frame.values.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  LabDataStrip(
                    values: frame.values,
                    labels: frame.labels,
                    active: frame.active,
                    selected: frame.selected,
                    cellWidth: 42,
                  ),
                ],
              ] else if (frame.values.isNotEmpty) ...[
                LabDataStrip(
                  values: frame.values,
                  labels: frame.labels,
                  active: frame.active,
                  selected: frame.selected,
                  cellWidth: 54,
                ),
              ],
              if (frame.formulas.isNotEmpty) ...[
                const SizedBox(height: 10),
                for (final formula in frame.formulas)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 44,
                          child: DemoText(
                            formula.$1,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Expanded(
                          child: DemoText(
                            formula.$2,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 11.5,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
              const SizedBox(height: 8),
              DemoNoteBox(text: frame.note),
              const SizedBox(height: 8),
              StatWrap(items: [('结果', frame.result)]),
            ],
          ),
        );
      },
    );
  }
}

class _MatrixBox extends StatelessWidget {
  const _MatrixBox({
    required this.label,
    required this.values,
    required this.color,
    this.activeIndex,
  });

  final String label;
  final List<List<int>> values;
  final Color color;
  final int? activeIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DemoText(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.surfaceHigh.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.outline),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var r = 0; r < values.length; r++)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var c = 0; c < values[r].length; c++)
                      Container(
                        width: 34,
                        height: 28,
                        margin: const EdgeInsets.all(1),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: activeIndex == r * values[r].length + c
                              ? color.withValues(alpha: 0.2)
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: activeIndex == r * values[r].length + c
                                ? color
                                : AppColors.outline.withValues(alpha: 0.6),
                          ),
                        ),
                        child: DemoText(
                          '${values[r][c]}',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ClosestPairPlot extends StatelessWidget {
  const _ClosestPairPlot({required this.frame});

  final DacFrame frame;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.7)),
      ),
      clipBehavior: Clip.antiAlias,
      child: CustomPaint(
        painter: _ClosestPairPainter(frame),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _ClosestPairPainter extends CustomPainter {
  _ClosestPairPainter(this.frame);

  final DacFrame frame;

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 26.0;
    final w = size.width - pad * 2;
    final h = size.height - pad * 2;
    if (frame.points.isEmpty) return;
    double xMax = 0;
    double yMax = 0;
    var xMin = double.infinity;
    var yMin = double.infinity;
    for (final p in frame.points) {
      xMin = math.min(xMin, p.x);
      xMax = math.max(xMax, p.x);
      yMin = math.min(yMin, p.y);
      yMax = math.max(yMax, p.y);
    }
    xMax = math.max(xMax, xMin + 1);
    yMax = math.max(yMax, yMin + 1);

    Offset map(DacPoint p) {
      final nx = (p.x - xMin) / (xMax - xMin);
      final ny = (p.y - yMin) / (yMax - yMin);
      return Offset(pad + nx * w, size.height - pad - ny * h);
    }

    if (frame.splitX != null) {
      final sx = pad + ((frame.splitX! - xMin) / (xMax - xMin)) * w;
      final paint = Paint()
        ..color = AppColors.orange.withValues(alpha: 0.65)
        ..strokeWidth = 1.2
        ..style = PaintingStyle.stroke;
      // 简单虚线
      const dash = 5.0;
      for (var y = pad - 4; y < size.height - pad + 4; y += dash * 2) {
        canvas.drawLine(
          Offset(sx, y),
          Offset(sx, math.min(y + dash, size.height - pad + 4)),
          paint,
        );
      }
    }

    // best pair line
    if (frame.pairA != null && frame.pairB != null) {
      final a = map(frame.points[frame.pairA!]);
      final b = map(frame.points[frame.pairB!]);
      final p = Paint()
        ..color = AppColors.primary
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;
      canvas.drawLine(a, b, p);
    }
    // active pair line
    if (frame.activeA != null && frame.activeB != null) {
      final a = map(frame.points[frame.activeA!]);
      final b = map(frame.points[frame.activeB!]);
      final p = Paint()
        ..color = AppColors.error
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke;
      canvas.drawLine(a, b, p);
    }
    // points
    for (var i = 0; i < frame.points.length; i++) {
      final center = map(frame.points[i]);
      final isPair = i == frame.pairA || i == frame.pairB;
      final isActive = i == frame.activeA || i == frame.activeB;
      final isStrip = frame.strip.contains(i);
      final color = isActive
          ? AppColors.error
          : isPair
          ? AppColors.primary
          : isStrip
          ? AppColors.orange
          : AppColors.tertiary;
      canvas.drawCircle(
        center,
        isPair || isActive ? 6 : 4.5,
        Paint()..color = color,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: '$i',
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, center + const Offset(7, -7));
    }
  }

  @override
  bool shouldRepaint(covariant _ClosestPairPainter oldDelegate) {
    return oldDelegate.frame != frame;
  }
}
