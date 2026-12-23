import 'dart:math';

import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

class QueueFrame {
  const QueueFrame({
    required this.items,
    required this.enqueues,
    required this.dequeues,
    required this.codeLine,
    required this.note,
    this.enqueuedIndex,
    this.removedValue,
  });

  final List<int> items;
  final int enqueues;
  final int dequeues;
  final int codeLine;
  final String note;
  final int? enqueuedIndex;
  final int? removedValue;
}

/// 队列（FIFO）可视化演示。
class QueuePage extends StatefulWidget {
  const QueuePage({super.key});

  @override
  State<QueuePage> createState() => _QueuePageState();
}

class _QueuePageState extends State<QueuePage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'enqueue(queue, v):',
    '  queue.append(v)          // 在队尾入队',
    '  queue.size += 1',
    'dequeue(queue):',
    '  v = queue.pop(0)         // 在队首出队',
    '  queue.size -= 1',
    'front(queue) = queue[0]   // 队首元素',
    'rear(queue) = queue[-1]   // 队尾元素',
  ];

  static const _complexity = ComplexityInfo([
    ComplexityEntry('入队 enqueue', 'O(1)'),
    ComplexityEntry('出队 dequeue', 'O(1)'),
    ComplexityEntry('查看队首/队尾', 'O(1)'),
    ComplexityEntry('空间', 'O(n)'),
  ], note: '队列遵循先进先出（FIFO）。用头指针或双端队列实现时，入队与出队均为 O(1)；若普通数组每次出队移动元素则为 O(n)。');

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();

  late List<QueueFrame> _frames = <QueueFrame>[_emptyFrame()];

  static QueueFrame _emptyFrame() => const QueueFrame(
    items: <int>[],
    enqueues: 0,
    dequeues: 0,
    codeLine: 6,
    note: '队列为空。输入数字后入队：元素从队尾进入、从队首离开。',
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

  void _append(QueueFrame Function(QueueFrame base) build) {
    final base = _frames.last;
    final next = build(base);
    final oldTotal = _frames.length;
    setState(() => _frames = [..._frames, next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  void _enqueue([int? value]) {
    final parsed = value ?? int.tryParse(_valueController.text.trim());
    if (parsed == null) {
      _message('请输入有效的整数');
      return;
    }
    if (_frames.last.items.length >= 14) {
      _message('演示最多容纳 14 个元素');
      return;
    }
    _valueController.text = '$parsed';
    _append((base) {
      final nextItems = [...base.items, parsed];
      return QueueFrame(
        items: nextItems,
        enqueuedIndex: nextItems.length - 1,
        enqueues: base.enqueues + 1,
        dequeues: base.dequeues,
        codeLine: 1,
        note:
            '入队 $parsed：放到队尾（REAR = ${nextItems.length - 1}），size = ${nextItems.length}',
      );
    });
  }

  void _dequeue() {
    final base = _frames.last;
    if (base.items.isEmpty) {
      _message('队列为空，无法出队');
      return;
    }
    final removed = base.items.first;
    _append(
      (base) => QueueFrame(
        items: base.items.sublist(1),
        removedValue: removed,
        enqueues: base.enqueues,
        dequeues: base.dequeues + 1,
        codeLine: 4,
        note: '出队 $removed：从队首移除，FRONT 指向下一个元素，size = ${base.items.length - 1}',
      ),
    );
  }

  void _randomEnqueue() => _enqueue(_random.nextInt(90) + 10);

  void _clear() {
    setState(() => _frames = <QueueFrame>[_emptyFrame()]);
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final front = frame.items.isEmpty ? '—' : '${frame.items.first}';
        final rear = frame.items.isEmpty ? '—' : '${frame.items.last}';
        return DemoPageScaffold(
          title: S.content('demo.name.queue', '队列可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.view_week_rounded,
              trailing: DemoText(
                'size = ${frame.items.length}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _QueueView(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '队首 FRONT'),
                      (AppColors.secondary, '队尾 REAR'),
                      (AppColors.tertiary, '本次入队'),
                      (AppColors.orange, '刚出队'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('元素个数', '${frame.items.length}'),
                      ('队首 FRONT', front),
                      ('队尾 REAR', rear),
                      ('入队次数', '${frame.enqueues}'),
                      ('出队次数', '${frame.dequeues}'),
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
                          onSubmitted: (_) => _enqueue(),
                          decoration: InputDecoration(
                            hintText: S.demo('数值'),
                            hintStyle: TextStyle(fontSize: 12),
                            isDense: true,
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '入队 Enqueue',
                        icon: Icons.login_rounded,
                        filled: true,
                        onPressed: _enqueue,
                      ),
                      DemoActionButton(
                        label: '出队 Dequeue',
                        icon: Icons.logout_rounded,
                        onPressed: _dequeue,
                      ),
                      DemoActionButton(
                        label: '随机',
                        icon: Icons.casino_outlined,
                        onPressed: _randomEnqueue,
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
                    onRandom: _randomEnqueue,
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
              title: S.aboutTitle(S.content('demo.name.queue', '队列')),
              text: '队列在队尾入队、队首出队，遵循先进先出（FIFO）原则，就像排队购票。常用于任务调度、广度优先搜索（BFS）与缓冲区管理等场景。',
            ),
          ],
        );
      },
    );
  }
}

class _QueueView extends StatelessWidget {
  const _QueueView({required this.frame});

  final QueueFrame frame;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    if (frame.removedValue != null) {
      children.add(
        _QueueCell(
          value: frame.removedValue!,
          label: '已出队',
          color: AppColors.orange,
          ghost: true,
        ),
      );
    }
    final count = frame.items.length;
    for (var i = 0; i < count; i++) {
      final isFront = i == 0;
      final isRear = i == count - 1;
      final isNew = frame.enqueuedIndex == i;
      final label = count == 1
          ? 'FRONT · REAR'
          : isFront
          ? 'FRONT'
          : isRear
          ? 'REAR'
          : '位置 $i';
      final color = isNew
          ? AppColors.tertiary
          : isFront
          ? AppColors.primary
          : isRear
          ? AppColors.secondary
          : AppColors.outline;
      children.add(
        _QueueCell(
          value: frame.items[i],
          label: label,
          color: color,
          highlight: isFront || isRear || isNew,
        ),
      );
    }
    if (children.isEmpty) {
      children.add(
        Container(
          width: 180,
          padding: const EdgeInsets.symmetric(vertical: 24),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceHigh.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.outline.withValues(alpha: 0.7)),
          ),
          child: DemoText(
            '空队列',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ),
      );
    }
    return Container(
      height: 132,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth - 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class _QueueCell extends StatelessWidget {
  const _QueueCell({
    required this.value,
    required this.label,
    required this.color,
    this.highlight = false,
    this.ghost = false,
  });

  final int value;
  final String label;
  final Color color;
  final bool highlight;
  final bool ghost;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DemoText(
            label,
            style: TextStyle(
              color: color.withValues(alpha: ghost ? 0.75 : 1),
              fontSize: 10,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 5),
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 68,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ghost
                  ? AppColors.orange.withValues(alpha: 0.10)
                  : color.withValues(alpha: highlight ? 0.18 : 0.07),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: color.withValues(alpha: ghost ? 0.45 : 0.75),
                width: highlight ? 1.4 : 1,
              ),
              boxShadow: [
                if (highlight && !ghost)
                  BoxShadow(
                    color: color.withValues(alpha: 0.2),
                    blurRadius: 7,
                    spreadRadius: 1,
                  ),
              ],
            ),
            child: DemoText(
              '$value',
              style: TextStyle(
                color: ghost ? AppColors.orange : AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
