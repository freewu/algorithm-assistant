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

class DoublyLinkedListFrame {
  const DoublyLinkedListFrame({
    required this.values,
    required this.highlighted,
    required this.codeLine,
    required this.note,
    required this.steps,
  });

  final List<int> values;
  final Set<int> highlighted;
  final int codeLine;
  final String note;
  final int steps;
}

/// 双向链表演示：每个节点同时持有 prev 与 next 指针。
class DoublyLinkedListPage extends StatefulWidget {
  const DoublyLinkedListPage({super.key});

  @override
  State<DoublyLinkedListPage> createState() => _DoublyLinkedListPageState();
}

class _DoublyLinkedListPageState extends State<DoublyLinkedListPage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    'insertFront(v):',
    '  node = Node(v, prev=null, next=head)',
    '  if head != null: head.prev = node',
    '  head = node; if tail == null: tail = node',
    'insertBack(v):',
    '  node = Node(v, prev=tail, next=null)',
    '  if tail != null: tail.next = node',
    '  tail = node; if head == null: head = node',
    'delete(node):',
    '  node.prev?.next = node.next',
    '  node.next?.prev = node.prev',
    '  更新 head / tail，释放 node',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('头部插入 / 删除', 'O(1)'),
      ComplexityEntry('尾部插入 / 删除', 'O(1)'),
      ComplexityEntry('按值查找', 'O(n)'),
      ComplexityEntry('已知节点删除', 'O(1)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: '双向链表每个节点保存前驱 prev 与后继 next 两个指针，因此给定节点时可在 O(1) 内删除，也能从两端双向遍历；代价是每个节点多一个指针的额外空间。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();
  late List<DoublyLinkedListFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = <DoublyLinkedListFrame>[
      const DoublyLinkedListFrame(
        values: <int>[8, 15, 23, 4],
        highlighted: <int>{0, 3},
        codeLine: 0,
        note: '初始双向链表 [8, 15, 23, 4]：head 指向 8，tail 指向 4；每个节点同时拥有 prev 与 next。',
        steps: 0,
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

  void _append(DoublyLinkedListFrame next) {
    final oldTotal = _frames.length;
    setState(() => _frames = <DoublyLinkedListFrame>[..._frames, next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  void _insert({required bool front}) {
    final value = int.tryParse(_valueController.text.trim());
    if (value == null) {
      _message('请输入有效的整数');
      return;
    }
    final base = _frames.last;
    if (base.values.length >= 12) {
      _message('演示最多展示 12 个节点');
      return;
    }
    final next = List<int>.of(base.values);
    if (front) {
      next.insert(0, value);
    } else {
      next.add(value);
    }
    _append(
      DoublyLinkedListFrame(
        values: next,
        highlighted: <int>{front ? 0 : next.length - 1},
        codeLine: front ? 1 : 5,
        note: front
            ? '头插 $value：新节点 next 指向原 head，原 head.prev 指向新节点，再更新 head。'
            : '尾插 $value：新节点 prev 指向原 tail，原 tail.next 指向新节点，再更新 tail。',
        steps: base.steps + 1,
      ),
    );
  }

  void _delete({required bool front}) {
    final base = _frames.last;
    if (base.values.isEmpty) {
      _message('链表为空');
      return;
    }
    final next = List<int>.of(base.values);
    final removed = front ? next.removeAt(0) : next.removeLast();
    _append(
      DoublyLinkedListFrame(
        values: next,
        highlighted: next.isEmpty
            ? const <int>{}
            : <int>{front ? 0 : next.length - 1},
        codeLine: front ? 9 : 10,
        note: front
            ? '删除 head($removed)：把新 head.prev 置空；若链表为空则 tail 也置空。'
            : '删除 tail($removed)：把新 tail.next 置空；若链表为空则 head 也置空。',
        steps: base.steps + 1,
      ),
    );
  }

  void _search() {
    final value = int.tryParse(_valueController.text.trim());
    if (value == null) {
      _message('请输入要查找的整数');
      return;
    }
    final base = _frames.last;
    final next = List<int>.of(base.values);
    final found = next.indexOf(value);
    _append(
      DoublyLinkedListFrame(
        values: next,
        highlighted: found >= 0 ? <int>{found} : const <int>{},
        codeLine: 0,
        note: found >= 0
            ? '查找 $value：从 head 沿 next 指针遍历 ${found + 1} 步，在位置 $found 找到。'
            : '查找 $value：沿 next 走到 tail 仍未找到，返回 null。',
        steps: base.steps + 1,
      ),
    );
  }

  void _randomInsert() {
    _valueController.text = '${_random.nextInt(90) + 10}';
    _insert(front: _random.nextBool());
  }

  void _reset() {
    setState(() {
      _frames = <DoublyLinkedListFrame>[
        const DoublyLinkedListFrame(
          values: <int>[8, 15, 23, 4],
          highlighted: <int>{0, 3},
          codeLine: 0,
          note: '已重置双向链表。',
          steps: 0,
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
        return DemoPageScaffold(
          title: S.content('demo.name.doubly-linked-list', '双向链表'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.compare_arrows_rounded,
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
                    labels: List<String>.generate(
                      frame.values.length,
                      (i) => i == 0
                          ? 'head'
                          : i == frame.values.length - 1
                          ? 'tail'
                          : 'node $i',
                    ),
                    active: frame.highlighted,
                    showArrows: true,
                    cellWidth: 54,
                    cellHeight: 46,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, 'head / tail 或刚操作节点'),
                      (AppColors.textSecondary, 'prev ↔ next 双向链接'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      (
                        'head',
                        frame.values.isEmpty ? 'null' : '${frame.values.first}',
                      ),
                      (
                        'tail',
                        frame.values.isEmpty ? 'null' : '${frame.values.last}',
                      ),
                      ('节点数', '${frame.values.length}'),
                      ('操作次数', '${frame.steps}'),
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
                            labelText: S.demo('节点值'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '头插',
                        icon: Icons.vertical_align_top_rounded,
                        filled: true,
                        onPressed: () => _insert(front: true),
                      ),
                      DemoActionButton(
                        label: '尾插',
                        icon: Icons.vertical_align_bottom_rounded,
                        onPressed: () => _insert(front: false),
                      ),
                      DemoActionButton(
                        label: '删头',
                        icon: Icons.remove_circle_outline_rounded,
                        onPressed: () => _delete(front: true),
                      ),
                      DemoActionButton(
                        label: '删尾',
                        icon: Icons.do_not_disturb_on_outlined,
                        onPressed: () => _delete(front: false),
                      ),
                      DemoActionButton(
                        label: '查找',
                        icon: Icons.search_rounded,
                        onPressed: _search,
                      ),
                      DemoActionButton(
                        label: '随机',
                        icon: Icons.casino_outlined,
                        onPressed: _randomInsert,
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
            PseudoCodeCard(
              lines: _pseudo,
              activeLine: frame.codeLine,
              title: S.pseudoCode,
            ),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(
                S.content('demo.name.doubly-linked-list', '双向链表'),
              ),
              text: '双向链表为每个节点维护 prev 与 next 两个引用，因此既可以从头或尾 O(1) 插入删除，也可以双向遍历；Java LinkedList、C++ std::list 都采用这种结构。',
            ),
          ],
        );
      },
    );
  }
}
