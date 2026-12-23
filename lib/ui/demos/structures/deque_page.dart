import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class DequeFrame {
  const DequeFrame({
    required this.values,
    required this.highlighted,
    required this.removed,
    required this.codeLine,
    required this.note,
    required this.frontOps,
    required this.backOps,
  });

  final List<int> values;
  final Set<int> highlighted;
  final int? removed;
  final int codeLine;
  final String note;
  final int frontOps;
  final int backOps;
}

/// 双端队列（Deque）演示：两端均可入队与出队。
class DequePage extends StatefulWidget {
  const DequePage({super.key});

  @override
  State<DequePage> createState() => _DequePageState();
}

class _DequePageState extends State<DequePage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'push_front(v): deque.appendleft(v)   // 头部入队',
    'push_back(v):  deque.append(v)        // 尾部入队',
    'pop_front():   v = deque.popleft()    // 头部出队',
    'pop_back():    v = deque.pop()        // 尾部出队',
    'front() = deque[0]                    // 查看队首',
    'back()  = deque[-1]                   // 查看队尾',
  ];

  static const _complexity = ComplexityInfo([
    ComplexityEntry('两端插入 / 删除', 'O(1)'),
    ComplexityEntry('随机访问', 'O(1)'),
    ComplexityEntry('查找', 'O(n)'),
    ComplexityEntry('空间', 'O(n)'),
  ], note: '双端队列允许在队首和队尾都以 O(1) 进行插入和删除，常用循环数组或双向链表实现，是滑动窗口、撤销队列与 BFS 的基础容器。');

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();
  late List<DequeFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = <DequeFrame>[
      const DequeFrame(
        values: <int>[14, 27, 8],
        highlighted: <int>{0, 2},
        removed: null,
        codeLine: 0,
        note: '初始双端队列 [14, 27, 8]：下标 0 为队首，末尾为队尾。',
        frontOps: 0,
        backOps: 0,
      ),
    ];
    _player.load(1);
  }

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

  void _append(DequeFrame next) {
    final oldTotal = _frames.length;
    setState(() => _frames = <DequeFrame>[..._frames, next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  void _push({required bool front}) {
    final value = int.tryParse(_valueController.text.trim());
    if (value == null) {
      _message('请输入有效的整数');
      return;
    }
    final base = _frames.last;
    if (base.values.length >= 12) {
      _message('演示最多展示 12 个元素');
      return;
    }
    final next = List<int>.of(base.values);
    if (front) {
      next.insert(0, value);
    } else {
      next.add(value);
    }
    _append(
      DequeFrame(
        values: next,
        highlighted: <int>{front ? 0 : next.length - 1},
        removed: null,
        codeLine: front ? 0 : 1,
        note: front
            ? 'push_front($value)：在队首插入，原元素整体后移，队首变为 $value。'
            : 'push_back($value)：在队尾追加，队尾变为 $value。',
        frontOps: base.frontOps + (front ? 1 : 0),
        backOps: base.backOps + (front ? 0 : 1),
      ),
    );
  }

  void _pop({required bool front}) {
    final base = _frames.last;
    if (base.values.isEmpty) {
      _message('双端队列为空');
      return;
    }
    final next = List<int>.of(base.values);
    final removed = front ? next.removeAt(0) : next.removeLast();
    _append(
      DequeFrame(
        values: next,
        highlighted: next.isEmpty
            ? const <int>{}
            : <int>{front ? 0 : next.length - 1},
        removed: removed,
        codeLine: front ? 2 : 3,
        note: front
            ? 'pop_front()：弹出队首 $removed，后面的元素成为新的队首。'
            : 'pop_back()：弹出队尾 $removed，前面的元素成为新的队尾。',
        frontOps: base.frontOps + (front ? 1 : 0),
        backOps: base.backOps + (front ? 0 : 1),
      ),
    );
  }

  void _randomPush() {
    final value = _random.nextInt(90) + 10;
    _valueController.text = '$value';
    _push(front: _random.nextBool());
  }

  void _reset() {
    setState(() {
      _frames = <DequeFrame>[
        const DequeFrame(
          values: <int>[14, 27, 8],
          highlighted: <int>{0, 2},
          removed: null,
          codeLine: 0,
          note: '已重置双端队列 [14, 27, 8]。',
          frontOps: 0,
          backOps: 0,
        ),
      ];
    });
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final labels = List<String>.generate(
          frame.values.length,
          (i) => i == 0
              ? 'front'
              : i == frame.values.length - 1
              ? 'rear'
              : '[$i]',
        );
        return DemoPageScaffold(
          title: S.content('demo.name.deque', '双端队列'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.swap_horiz_rounded,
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
                  LabDataStrip(
                    values: frame.values.map((e) => '$e').toList(),
                    labels: labels,
                    active: frame.highlighted,
                    cellWidth: 54,
                    cellHeight: 48,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '队首 / 队尾'),
                      (AppColors.orange, '刚弹出'),
                      (AppColors.textSecondary, '队列内部元素'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      (
                        '队首 front',
                        frame.values.isEmpty ? '—' : '${frame.values.first}',
                      ),
                      (
                        '队尾 back',
                        frame.values.isEmpty ? '—' : '${frame.values.last}',
                      ),
                      ('头部操作', '${frame.frontOps}'),
                      ('尾部操作', '${frame.backOps}'),
                      ('已弹出', frame.removed == null ? '—' : '${frame.removed}'),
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
                        width: 110,
                        child: TextField(
                          controller: _valueController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('数值'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                          onSubmitted: (_) => _push(front: true),
                        ),
                      ),
                      DemoActionButton(
                        label: '头部入队',
                        icon: Icons.first_page_rounded,
                        filled: true,
                        onPressed: () => _push(front: true),
                      ),
                      DemoActionButton(
                        label: '尾部入队',
                        icon: Icons.last_page_rounded,
                        onPressed: () => _push(front: false),
                      ),
                      DemoActionButton(
                        label: '头部出队',
                        icon: Icons.keyboard_double_arrow_left_rounded,
                        onPressed: () => _pop(front: true),
                      ),
                      DemoActionButton(
                        label: '尾部出队',
                        icon: Icons.keyboard_double_arrow_right_rounded,
                        onPressed: () => _pop(front: false),
                      ),
                      DemoActionButton(
                        label: '随机',
                        icon: Icons.casino_outlined,
                        onPressed: _randomPush,
                      ),
                      DemoActionButton(
                        label: '重置',
                        icon: Icons.restart_alt_rounded,
                        onPressed: _reset,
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
                    onReset: _reset,
                    onRandom: _randomPush,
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
            PseudoCodeCard(
              lines: _pseudo,
              activeLine: frame.codeLine,
              title: S.pseudoCode,
            ),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.deque', '双端队列')),
              text: '双端队列（Double-ended Queue）允许在两端插入与删除，常由循环数组或双向链表实现；它是 BFS、单调队列滑动窗口、回文检查等算法的重要工具。',
            ),
          ],
        );
      },
    );
  }
}
