import 'dart:math';

import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

class HeapFrame {
  const HeapFrame({
    required this.values,
    required this.codeLine,
    required this.note,
    required this.comparisons,
    required this.swaps,
    this.activeIndex,
    this.compareIndex,
    this.removedValue,
  });

  final List<int> values;
  final int codeLine;
  final String note;
  final int comparisons;
  final int swaps;

  /// 当前正在上浮 / 下沉的节点下标。
  final int? activeIndex;

  /// 参与比较的父节点 / 子节点下标。
  final int? compareIndex;

  /// 本帧刚被取出的堆顶元素。
  final int? removedValue;
}

/// 二叉堆（大顶堆）可视化：插入上浮与提取最大值下沉。
class BinaryHeapPage extends StatefulWidget {
  const BinaryHeapPage({super.key});

  @override
  State<BinaryHeapPage> createState() => _BinaryHeapPageState();
}

class _BinaryHeapPageState extends State<BinaryHeapPage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    'insert(heap, v):',
    '  heap.append(v); i = size - 1    // 末尾插入',
    '  while i > 0:',
    '    parent = (i - 1) // 2',
    '    if heap[i] > heap[parent]: swap(i, parent); i = parent  // 上浮',
    '    else: break',
    'extractMax(heap):',
    '  max = heap[0]; heap[0] = heap.pop()  // 取堆顶，末尾补位',
    '  i = 0',
    '  while 有子节点:',
    '    largest = 子节点中较大的一个',
    '    if heap[largest] > heap[i]: swap(i, largest); i = largest  // 下沉',
    '    else: break',
    '  return max',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('插入（上浮）', 'O(log n)'),
      ComplexityEntry('提取最大值（下沉）', 'O(log n)'),
      ComplexityEntry('查看堆顶', 'O(1)'),
      ComplexityEntry('建堆', 'O(n)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: '大顶堆满足父节点 ≥ 子节点，用数组存储：下标 i 的父节点为 (i-1)//2，左右子节点为 2i+1 与 2i+2。插入与提取最大值只需沿树高调整，时间 O(log n)。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();

  late List<HeapFrame> _frames = <HeapFrame>[_emptyFrame()];

  static HeapFrame _emptyFrame() => const HeapFrame(
    values: <int>[],
    codeLine: 0,
    note: '空堆。输入数字后插入，或点击“提取最大值”观察堆顶下沉调整。',
    comparisons: 0,
    swaps: 0,
  );

  @override
  void dispose() {
    _player.dispose();
    _valueController.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  void _appendMany(List<HeapFrame> Function(HeapFrame base) build) {
    final base = _frames.last;
    final next = build(base);
    if (next.isEmpty) return;
    final oldTotal = _frames.length;
    setState(() => _frames = [..._frames, ...next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  void _insert([int? value]) {
    final parsed = value ?? int.tryParse(_valueController.text.trim());
    if (parsed == null) {
      _message('请输入有效的整数');
      return;
    }
    if (_frames.last.values.length >= 15) {
      _message('演示最多容纳 15 个节点');
      return;
    }
    _valueController.text = '$parsed';
    _appendMany((base) {
      final values = [...base.values, parsed];
      var comparisons = base.comparisons;
      var swaps = base.swaps;
      final frames = <HeapFrame>[];
      var i = values.length - 1;
      frames.add(
        HeapFrame(
          values: List<int>.of(values),
          activeIndex: i,
          codeLine: 1,
          note: '将 $parsed 追加到数组末尾（下标 $i），开始向上调整',
          comparisons: comparisons,
          swaps: swaps,
        ),
      );
      while (i > 0) {
        final parent = (i - 1) ~/ 2;
        comparisons++;
        frames.add(
          HeapFrame(
            values: List<int>.of(values),
            activeIndex: i,
            compareIndex: parent,
            codeLine: 4,
            note: '比较 a[$i] = ${values[i]} 与父节点 a[$parent] = ${values[parent]}',
            comparisons: comparisons,
            swaps: swaps,
          ),
        );
        if (values[i] > values[parent]) {
          final temp = values[i];
          values[i] = values[parent];
          values[parent] = temp;
          swaps++;
          final movedTo = parent;
          frames.add(
            HeapFrame(
              values: List<int>.of(values),
              activeIndex: movedTo,
              compareIndex: i,
              codeLine: 4,
              note: '子节点更大：交换下标 $i ↔ $parent，${values[movedTo]} 继续向上浮动',
              comparisons: comparisons,
              swaps: swaps,
            ),
          );
          i = movedTo;
        } else {
          frames.add(
            HeapFrame(
              values: List<int>.of(values),
              activeIndex: i,
              compareIndex: parent,
              codeLine: 5,
              note: '父节点 ${values[parent]} ≥ 子节点 ${values[i]}，满足大顶堆性质，上浮结束',
              comparisons: comparisons,
              swaps: swaps,
            ),
          );
          break;
        }
      }
      if (i == 0) {
        frames.add(
          HeapFrame(
            values: List<int>.of(values),
            activeIndex: 0,
            codeLine: 5,
            note: '$parsed 已上浮到堆顶（根节点），插入完成',
            comparisons: comparisons,
            swaps: swaps,
          ),
        );
      }
      return frames;
    });
  }

  void _extractMax() {
    final base = _frames.last;
    if (base.values.isEmpty) {
      _message('堆为空，无法提取');
      return;
    }
    _appendMany((base) {
      final maxValue = base.values[0];
      final values = [...base.values];
      final last = values.removeLast();
      if (values.isNotEmpty) values[0] = last;
      var comparisons = base.comparisons;
      var swaps = base.swaps;
      final frames = <HeapFrame>[];
      frames.add(
        HeapFrame(
          values: List<int>.of(values),
          activeIndex: values.isEmpty ? null : 0,
          removedValue: maxValue,
          codeLine: 7,
          note: values.isEmpty
              ? '取出堆顶最大值 $maxValue：堆已空'
              : '取出堆顶最大值 $maxValue：将末尾元素 $last 移到根位置，size = ${values.length}',
          comparisons: comparisons,
          swaps: swaps,
        ),
      );
      if (values.isEmpty) return frames;
      if (values.length == 1) {
        frames.add(
          HeapFrame(
            values: List<int>.of(values),
            activeIndex: 0,
            codeLine: 12,
            note: '堆中只剩一个元素，已在根节点，无需下沉',
            comparisons: comparisons,
            swaps: swaps,
          ),
        );
        return frames;
      }
      var i = 0;
      while (true) {
        final left = 2 * i + 1;
        final right = left + 1;
        if (left >= values.length) {
          frames.add(
            HeapFrame(
              values: List<int>.of(values),
              activeIndex: i,
              codeLine: 12,
              note: '下标 $i 已到达叶子节点，下沉结束',
              comparisons: comparisons,
              swaps: swaps,
            ),
          );
          break;
        }
        var largest = left;
        if (right < values.length) {
          comparisons++;
          frames.add(
            HeapFrame(
              values: List<int>.of(values),
              activeIndex: i,
              compareIndex: right,
              codeLine: 10,
              note:
                  '比较左右子节点 a[$left] = ${values[left]} 与 a[$right] = ${values[right]}，选较大者',
              comparisons: comparisons,
              swaps: swaps,
            ),
          );
          if (values[right] > values[left]) largest = right;
        }
        comparisons++;
        frames.add(
          HeapFrame(
            values: List<int>.of(values),
            activeIndex: i,
            compareIndex: largest,
            codeLine: 11,
            note:
                '比较父节点 a[$i] = ${values[i]} 与较大子节点 a[$largest] = ${values[largest]}',
            comparisons: comparisons,
            swaps: swaps,
          ),
        );
        if (values[largest] > values[i]) {
          final temp = values[i];
          values[i] = values[largest];
          values[largest] = temp;
          swaps++;
          frames.add(
            HeapFrame(
              values: List<int>.of(values),
              activeIndex: largest,
              compareIndex: i,
              codeLine: 11,
              note: '子节点更大：交换下标 $i ↔ $largest，${values[largest]} 继续向下调整',
              comparisons: comparisons,
              swaps: swaps,
            ),
          );
          i = largest;
        } else {
          frames.add(
            HeapFrame(
              values: List<int>.of(values),
              activeIndex: i,
              compareIndex: largest,
              codeLine: 12,
              note: '堆顶元素 ${values[i]} ≥ 子节点 ${values[largest]}，满足大顶堆性质，下沉结束',
              comparisons: comparisons,
              swaps: swaps,
            ),
          );
          break;
        }
      }
      return frames;
    });
  }

  void _randomInsert() => _insert(_random.nextInt(90) + 10);

  void _clear() {
    setState(() => _frames = <HeapFrame>[_emptyFrame()]);
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final top = frame.values.isEmpty ? '—' : '${frame.values[0]}';
        return DemoPageScaffold(
          title: S.content('demo.name.binary-heap', '二叉堆可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_rounded,
              trailing: DemoText(
                'size = ${frame.values.length}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _HeapTreeView(frame: frame),
                  const SizedBox(height: 10),
                  _HeapArrayView(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, '当前调整节点'),
                      (AppColors.secondary, '比较对象'),
                      (AppColors.primary, '堆节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('元素个数', '${frame.values.length}'),
                      ('堆顶最大值', top),
                      ('比较次数', '${frame.comparisons}'),
                      ('交换次数', '${frame.swaps}'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.operations,
              icon: Icons.touch_app_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 120,
                        child: TextField(
                          controller: _valueController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          style: const TextStyle(fontSize: 13),
                          onSubmitted: (_) => _insert(),
                          decoration: InputDecoration(
                            hintText: S.demo('数值'),
                            hintStyle: TextStyle(fontSize: 12),
                            isDense: true,
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '插入',
                        icon: Icons.add_circle_outline_rounded,
                        filled: true,
                        onPressed: _insert,
                      ),
                      DemoActionButton(
                        label: '提取最大值',
                        icon: Icons.vertical_align_top_rounded,
                        onPressed: _extractMax,
                      ),
                      DemoActionButton(
                        label: '随机',
                        icon: Icons.casino_outlined,
                        onPressed: _randomInsert,
                      ),
                      DemoActionButton(
                        label: '清空',
                        icon: Icons.delete_sweep_outlined,
                        onPressed: _clear,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  PlaybackBar(
                    isPlaying: _player.isPlaying,
                    canPlay: _player.totalFrames > 1,
                    canStepForward: _player.canStepForward,
                    canStepBack: _player.canStepBack,
                    onPlayPause: _player.togglePlay,
                    onStepForward: _player.stepForward,
                    onStepBack: _player.stepBack,
                    onReset: _clear,
                    onRandom: _randomInsert,
                    speed: _player.speed,
                    onSpeedChanged: _player.setSpeed,
                    currentStep: index,
                    totalSteps: _player.totalSteps,
                    showBack: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const PseudoCodeCard(lines: _pseudo, activeLine: -1),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.binary-heap', '二叉堆')),
              text: '二叉堆是一棵完全二叉树，通常用数组紧凑存储。大顶堆中每个父节点都大于或等于它的子节点，因此堆顶 a[0] 就是最大值。插入时新元素放在末尾并不断与父节点交换（上浮）；提取最大值后用末尾元素补位并不断与较大的子节点交换（下沉）。优先队列常用它实现。',
            ),
          ],
        );
      },
    );
  }
}

Color _heapColor(HeapFrame frame, int index) {
  if (frame.activeIndex == index) return AppColors.warning;
  if (frame.compareIndex == index) return AppColors.secondary;
  return AppColors.primary;
}

class _HeapTreeView extends StatelessWidget {
  const _HeapTreeView({required this.frame});

  final HeapFrame frame;

  static const double _slotWidth = 54;
  static const double _levelHeight = 60;
  static const double _radius = 17;

  @override
  Widget build(BuildContext context) {
    final values = frame.values;
    return Container(
      height: 280,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: values.isEmpty
          ? Center(
              child: DemoText(
                '空堆',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final maxDepth = values.length.bitLength - 1;
                final treeWidth = (1 << maxDepth) * _slotWidth;
                final viewport = constraints.maxWidth;
                final contentWidth = max(viewport, treeWidth);
                final startX = (contentWidth - treeWidth) / 2;
                final positions = <Offset>[];
                for (var i = 0; i < values.length; i++) {
                  final depth = (i + 1).bitLength - 1;
                  final positionInLevel = i - ((1 << depth) - 1);
                  final slots = 1 << depth;
                  final x =
                      startX + (positionInLevel + 0.5) * (treeWidth / slots);
                  final y = 28 + depth * _levelHeight;
                  positions.add(Offset(x, y));
                }
                final edges = <(Offset, Offset)>[];
                for (var i = 1; i < values.length; i++) {
                  edges.add((positions[(i - 1) ~/ 2], positions[i]));
                }
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: contentWidth,
                    height: 280,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _HeapEdgePainter(edges: edges),
                          ),
                        ),
                        for (var i = 0; i < values.length; i++)
                          Positioned(
                            left: positions[i].dx - _radius,
                            top: positions[i].dy - _radius,
                            child: _HeapNodeCircle(
                              value: values[i],
                              color: _heapColor(frame, i),
                              diameter: _radius * 2,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _HeapEdgePainter extends CustomPainter {
  const _HeapEdgePainter({required this.edges});

  final List<(Offset, Offset)> edges;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.outline
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;
    for (final (from, to) in edges) {
      canvas.drawLine(
        Offset(from.dx, from.dy + _HeapTreeView._radius * 0.8),
        Offset(to.dx, to.dy - _HeapTreeView._radius * 0.8),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HeapEdgePainter oldDelegate) => true;
}

class _HeapNodeCircle extends StatelessWidget {
  const _HeapNodeCircle({
    required this.value,
    required this.color,
    required this.diameter,
  });

  final int value;
  final Color color;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    final highlighted = color != AppColors.primary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: highlighted ? 0.22 : 0.1),
        border: Border.all(
          color: color.withValues(alpha: highlighted ? 0.95 : 0.65),
          width: highlighted ? 1.8 : 1.2,
        ),
        boxShadow: [
          if (highlighted)
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 8,
              spreadRadius: 1,
            ),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: DemoText(
            '$value',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeapArrayView extends StatelessWidget {
  const _HeapArrayView({required this.frame});

  final HeapFrame frame;

  @override
  Widget build(BuildContext context) {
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
            '数组表示（0-based 下标）',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 10.5),
          ),
          const SizedBox(height: 6),
          if (frame.values.isEmpty)
            DemoText(
              '[]',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            )
          else
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (var i = 0; i < frame.values.length; i++)
                  _HeapArrayCell(
                    index: i,
                    value: frame.values[i],
                    color: _heapColor(frame, i),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _HeapArrayCell extends StatelessWidget {
  const _HeapArrayCell({
    required this.index,
    required this.value,
    required this.color,
  });

  final int index;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final highlighted = color != AppColors.primary;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DemoText(
          '$index',
          style: TextStyle(
            color: AppColors.textSecondary.withValues(alpha: 0.85),
            fontSize: 9.5,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 38,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: highlighted ? 0.22 : 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: color.withValues(alpha: highlighted ? 0.95 : 0.55),
              width: highlighted ? 1.5 : 1,
            ),
          ),
          child: DemoText(
            '$value',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}
