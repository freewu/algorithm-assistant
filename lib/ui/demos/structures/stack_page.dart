import 'dart:math';

import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

class StackFrame {
  const StackFrame({
    required this.items,
    required this.pushes,
    required this.pops,
    required this.codeLine,
    required this.note,
    this.pushedIndex,
    this.removedValue,
  });

  final List<int> items;
  final int pushes;
  final int pops;
  final int codeLine;
  final String note;

  /// 本次帧新压入元素的下标。
  final int? pushedIndex;

  /// 本次帧刚弹出的元素（用于残影展示）。
  final int? removedValue;
}

/// 堆栈（LIFO）可视化演示。
class StackPage extends StatefulWidget {
  const StackPage({super.key});

  @override
  State<StackPage> createState() => _StackPageState();
}

class _StackPageState extends State<StackPage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'push(stack, v):',
    '  stack.append(v)          // 压入栈顶',
    '  stack.size += 1',
    'pop(stack):',
    '  v = stack.pop()          // 弹出栈顶',
    '  stack.size -= 1',
    'peek(stack) = stack[-1]    // 查看栈顶',
  ];

  static const _complexity = ComplexityInfo([
    ComplexityEntry('入栈 push', 'O(1)'),
    ComplexityEntry('出栈 pop', 'O(1)'),
    ComplexityEntry('查看栈顶 peek', 'O(1)'),
    ComplexityEntry('空间', 'O(n)'),
  ], note: '栈是后进先出（LIFO）的线性结构，只在栈顶进行压入与弹出；用数组或链表实现时单次操作均为常数时间。');

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();

  late List<StackFrame> _frames = <StackFrame>[_emptyFrame()];

  static StackFrame _emptyFrame() => const StackFrame(
    items: <int>[],
    pushes: 0,
    pops: 0,
    codeLine: 6,
    note: '栈为空。输入数字后点击“压入”，或使用随机按钮；栈顶指针位于栈顶元素处。',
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

  void _append(StackFrame Function(StackFrame base) build) {
    final base = _frames.last;
    final next = build(base);
    final oldTotal = _frames.length;
    setState(() => _frames = [..._frames, next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  void _push([int? value]) {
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
      final topIndex = nextItems.length - 1;
      return StackFrame(
        items: nextItems,
        pushedIndex: topIndex,
        pushes: base.pushes + 1,
        pops: base.pops,
        codeLine: 1,
        note: '压入 $parsed：栈顶指针上移到位置 $topIndex，size = ${nextItems.length}',
      );
    });
  }

  void _pop() {
    final base = _frames.last;
    if (base.items.isEmpty) {
      _message('栈为空，无法弹出');
      return;
    }
    final popped = base.items.last;
    _append(
      (base) => StackFrame(
        items: base.items.sublist(0, base.items.length - 1),
        removedValue: popped,
        pushes: base.pushes,
        pops: base.pops + 1,
        codeLine: 4,
        note: '弹出栈顶 $popped，栈顶指针下移，size = ${base.items.length - 1}',
      ),
    );
  }

  void _randomPush() {
    _push(_random.nextInt(90) + 10);
  }

  void _clear() {
    setState(() => _frames = <StackFrame>[_emptyFrame()]);
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final top = frame.items.isEmpty ? '—' : '${frame.items.last}';
        return DemoPageScaffold(
          title: S.content('demo.name.stack', '堆栈可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.vertical_align_top_rounded,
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
                  _StackView(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前栈顶'),
                      (AppColors.tertiary, '本次压入'),
                      (AppColors.orange, '刚弹出'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('元素个数', '${frame.items.length}'),
                      ('栈顶元素', top),
                      ('压入次数', '${frame.pushes}'),
                      ('弹出次数', '${frame.pops}'),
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
                          onSubmitted: (_) => _push(),
                          decoration: InputDecoration(
                            hintText: S.demo('数值'),
                            hintStyle: TextStyle(fontSize: 12),
                            isDense: true,
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '压入 Push',
                        icon: Icons.arrow_upward_rounded,
                        filled: true,
                        onPressed: _push,
                      ),
                      DemoActionButton(
                        label: '弹出 Pop',
                        icon: Icons.arrow_downward_rounded,
                        onPressed: _pop,
                      ),
                      DemoActionButton(
                        label: '随机',
                        icon: Icons.casino_outlined,
                        onPressed: _randomPush,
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
            const PseudoCodeCard(lines: _pseudo, activeLine: -1),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.stack', '堆栈')),
              text: '堆栈只允许在栈顶进行压入（push）与弹出（pop），遵循后进先出（LIFO）原则。常用场景包括函数调用栈、表达式求值、括号匹配与撤销操作等。',
            ),
          ],
        );
      },
    );
  }
}

class _StackView extends StatelessWidget {
  const _StackView({required this.frame});

  final StackFrame frame;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    if (frame.removedValue != null) {
      children.add(
        _StackItem(
          value: frame.removedValue!,
          label: '已弹出',
          color: AppColors.orange,
          ghost: true,
        ),
      );
    }
    for (var i = frame.items.length - 1; i >= 0; i--) {
      final isTop = i == frame.items.length - 1;
      final isNew = frame.pushedIndex == i;
      children.add(
        _StackItem(
          value: frame.items[i],
          label: isNew
              ? '新栈顶'
              : isTop
              ? '栈顶'
              : '位置 $i',
          color: isNew
              ? AppColors.tertiary
              : isTop
              ? AppColors.primary
              : AppColors.outline,
          highlight: isNew || isTop,
        ),
      );
    }
    if (children.isEmpty) {
      children.add(
        Container(
          width: 170,
          padding: const EdgeInsets.symmetric(vertical: 26),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceHigh.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.outline.withValues(alpha: 0.7)),
          ),
          child: DemoText(
            '空栈',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ),
      );
    }
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: SizedBox(
        height: 250,
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 230),
            child: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: children),
            ),
          ),
        ),
      ),
    );
  }
}

class _StackItem extends StatelessWidget {
  const _StackItem({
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
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 190,
      height: 38,
      margin: const EdgeInsets.only(bottom: 7),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: ghost
            ? AppColors.orange.withValues(alpha: 0.10)
            : color.withValues(alpha: highlight ? 0.18 : 0.07),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: color.withValues(alpha: ghost ? 0.45 : 0.75),
          width: highlight ? 1.4 : 1,
        ),
        boxShadow: [
          if (highlight && !ghost)
            BoxShadow(
              color: color.withValues(alpha: 0.22),
              blurRadius: 8,
              spreadRadius: 1,
            ),
        ],
      ),
      child: Row(
        children: [
          DemoText(
            '$value',
            style: TextStyle(
              color: ghost ? AppColors.orange : AppColors.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 14,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const Spacer(),
          DemoText(
            label,
            style: TextStyle(
              color: ghost
                  ? AppColors.orange.withValues(alpha: 0.85)
                  : color == AppColors.outline
                  ? AppColors.textSecondary
                  : color,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
