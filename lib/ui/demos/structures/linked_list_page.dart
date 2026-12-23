import 'dart:math';

import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

class LinkedListFrame {
  const LinkedListFrame({
    required this.values,
    required this.codeLine,
    required this.note,
    this.activeIndex,
    this.foundIndex,
    this.insertedIndex,
    this.removedIndex,
    this.removedValue,
  });

  final List<int> values;
  final int codeLine;
  final String note;

  /// 当前 cur 指针指向的节点下标。
  final int? activeIndex;
  final int? foundIndex;
  final int? insertedIndex;

  /// 被删除节点原来的下标与值（用于残影展示）。
  final int? removedIndex;
  final int? removedValue;
}

/// 单链表可视化：头插、尾插、查找与删除。
class LinkedListPage extends StatefulWidget {
  const LinkedListPage({super.key});

  @override
  State<LinkedListPage> createState() => _LinkedListPageState();
}

class _LinkedListPageState extends State<LinkedListPage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    'insertHead(head, v):',
    '  head = Node(v, next = head)       // 头插 O(1)',
    'insertTail(head, v):',
    '  cur = head',
    '  while cur.next != null: cur = cur.next',
    '  cur.next = Node(v)                // 尾插 O(n)',
    'search(head, target):',
    '  cur = head',
    '  while cur != null and cur.value != target:',
    '    cur = cur.next',
    'delete(head, target):',
    '  找到目标的前驱 prev，令 prev.next = target.next',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('头插', 'O(1)'),
      ComplexityEntry('尾插', 'O(n)'),
      ComplexityEntry('查找', 'O(n)'),
      ComplexityEntry('删除', 'O(n)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: '单链表头插只需修改 head 指针；尾插需要沿 next 遍历到尾节点（维护 tail 指针可降到 O(1)）。删除需要先找到目标节点的前驱。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();

  late List<LinkedListFrame> _frames = <LinkedListFrame>[_emptyFrame()];

  static LinkedListFrame _emptyFrame() => const LinkedListFrame(
    values: <int>[],
    codeLine: 0,
    note: '链表为空（head = null）。输入数值后尝试头插、尾插、查找或删除。',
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

  int? _readValue() {
    final parsed = int.tryParse(_valueController.text.trim());
    if (parsed == null) {
      _message('请输入有效的整数');
      return null;
    }
    return parsed;
  }

  void _appendMany(List<LinkedListFrame> Function(LinkedListFrame base) build) {
    final base = _frames.last;
    final next = build(base);
    if (next.isEmpty) return;
    final oldTotal = _frames.length;
    setState(() => _frames = [..._frames, ...next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  void _insertHead([int? value]) {
    final parsed = value ?? _readValue();
    if (parsed == null) return;
    if (_frames.last.values.length >= 12) {
      _message('演示最多容纳 12 个节点');
      return;
    }
    _valueController.text = '$parsed';
    _appendMany((base) {
      final next = [parsed, ...base.values];
      return [
        LinkedListFrame(
          values: next,
          insertedIndex: 0,
          codeLine: 1,
          note:
              '头插 $parsed：新节点 next 指向原 head（${base.values.isEmpty ? "null" : base.values.first}），HEAD 前移到新节点',
        ),
      ];
    });
  }

  void _insertTail([int? value]) {
    final parsed = value ?? _readValue();
    if (parsed == null) return;
    if (_frames.last.values.length >= 12) {
      _message('演示最多容纳 12 个节点');
      return;
    }
    _valueController.text = '$parsed';
    _appendMany((base) {
      final next = [...base.values, parsed];
      final index = next.length - 1;
      return [
        LinkedListFrame(
          values: next,
          insertedIndex: index,
          codeLine: base.values.isEmpty ? 2 : 5,
          note: base.values.isEmpty
              ? '链表为空，尾插 $parsed：新节点同时成为 HEAD 与 TAIL'
              : '尾插 $parsed：从 head 沿 next 遍历到原 tail（${base.values.last}），令 tail.next 指向新节点，TAIL 后移',
        ),
      ];
    });
  }

  void _search() {
    final target = _readValue();
    if (target == null) return;
    _appendMany((base) {
      final values = base.values;
      if (values.isEmpty) {
        return [
          LinkedListFrame(
            values: values,
            codeLine: 8,
            note: '链表为空，cur 为 null，未找到 $target',
          ),
        ];
      }
      final frames = <LinkedListFrame>[];
      for (var i = 0; i < values.length; i++) {
        if (values[i] == target) {
          frames.add(
            LinkedListFrame(
              values: values,
              activeIndex: i,
              foundIndex: i,
              codeLine: 8,
              note: '命中！cur 指向第 ${i + 1} 个节点，值 ${values[i]} == $target',
            ),
          );
          return frames;
        }
        frames.add(
          LinkedListFrame(
            values: values,
            activeIndex: i,
            codeLine: 8,
            note:
                'cur 指向第 ${i + 1} 个节点（值 ${values[i]}）≠ $target，cur = cur.next 继续',
          ),
        );
      }
      frames.add(
        LinkedListFrame(
          values: values,
          codeLine: 9,
          note: 'cur 走到 null，链表中没有 $target',
        ),
      );
      return frames;
    });
  }

  void _delete() {
    final target = _readValue();
    if (target == null) return;
    if (_frames.last.values.isEmpty) {
      _message('链表为空，无法删除');
      return;
    }
    _appendMany((base) {
      final values = base.values;
      final frames = <LinkedListFrame>[];
      for (var i = 0; i < values.length; i++) {
        if (values[i] == target) {
          final remaining = [...values]..removeAt(i);
          frames.add(
            LinkedListFrame(
              values: remaining,
              removedIndex: i,
              removedValue: target,
              codeLine: 11,
              note: i == 0
                  ? '删除头节点 $target：HEAD = head.next，原节点被释放'
                  : '找到 $target：prev（第 $i 个节点）的 next 指向 cur.next，节点被释放',
            ),
          );
          return frames;
        }
        frames.add(
          LinkedListFrame(
            values: values,
            activeIndex: i,
            codeLine: 11,
            note: 'cur 访问第 ${i + 1} 个节点（值 ${values[i]}），不是要删除的 $target',
          ),
        );
      }
      frames.add(
        LinkedListFrame(
          values: values,
          codeLine: 11,
          note: '遍历到 null，链表中没有 $target，无需删除',
        ),
      );
      return frames;
    });
  }

  void _randomOp() {
    final value = _random.nextInt(90) + 10;
    if (_random.nextBool()) {
      _insertHead(value);
    } else {
      _insertTail(value);
    }
  }

  void _clear() {
    setState(() => _frames = <LinkedListFrame>[_emptyFrame()]);
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final head = frame.values.isEmpty ? 'null' : '${frame.values.first}';
        final tail = frame.values.isEmpty ? 'null' : '${frame.values.last}';
        return DemoPageScaffold(
          title: S.content('demo.name.linked-list', '链表可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.link_rounded,
              trailing: DemoText(
                'nodes = ${frame.values.length}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _LinkedListView(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, 'cur 指针'),
                      (AppColors.tertiary, '找到'),
                      (AppColors.secondary, '新增节点'),
                      (AppColors.orange, '已删除'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点个数', '${frame.values.length}'),
                      ('HEAD', head),
                      ('TAIL', tail),
                      ('当前步', '$index / ${_player.totalSteps}'),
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
                          onSubmitted: (_) => _insertTail(),
                          decoration: InputDecoration(
                            hintText: S.demo('数值'),
                            hintStyle: TextStyle(fontSize: 12),
                            isDense: true,
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '头插',
                        icon: Icons.vertical_align_top_rounded,
                        filled: true,
                        onPressed: _insertHead,
                      ),
                      DemoActionButton(
                        label: '尾插',
                        icon: Icons.vertical_align_bottom_rounded,
                        onPressed: _insertTail,
                      ),
                      DemoActionButton(
                        label: '查找',
                        icon: Icons.search_rounded,
                        onPressed: _search,
                      ),
                      DemoActionButton(
                        label: '删除',
                        icon: Icons.delete_outline_rounded,
                        onPressed: _delete,
                      ),
                      DemoActionButton(
                        label: '随机',
                        icon: Icons.casino_outlined,
                        onPressed: _randomOp,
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
                    onRandom: _randomOp,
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
              title: S.aboutTitle(S.content('demo.name.linked-list', '链表')),
              text: '链表由一系列节点组成，每个节点保存数据与指向下一个节点的 next 指针，节点在内存中不必连续。头插与已知位置插入为 O(1)，但按值查找或删除需要从头沿指针遍历，时间为 O(n)。',
            ),
          ],
        );
      },
    );
  }
}

class _LinkedListView extends StatelessWidget {
  const _LinkedListView({required this.frame});

  final LinkedListFrame frame;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    final count = frame.values.length;

    void addPart(Widget part) {
      if (children.isNotEmpty) {
        children.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Icon(
              Icons.arrow_right_alt_rounded,
              size: 18,
              color: AppColors.textSecondary.withValues(alpha: 0.7),
            ),
          ),
        );
      }
      children.add(part);
    }

    Widget ghost() => _NodeCell(
      value: frame.removedValue!,
      tags: const ['已删除'],
      color: AppColors.orange,
      ghost: true,
    );

    if (frame.removedValue != null && frame.removedIndex == 0) {
      addPart(ghost());
    }
    for (var i = 0; i < count; i++) {
      final isFound = frame.foundIndex == i;
      final isActive = frame.activeIndex == i;
      final isInserted = frame.insertedIndex == i;
      final tags = <String>[
        if (i == 0) 'HEAD',
        if (i == count - 1) 'TAIL',
        if (isActive) 'cur',
        if (isFound) '找到',
        if (isInserted) 'new',
      ];
      final color = isFound || isInserted
          ? AppColors.tertiary
          : isActive
          ? AppColors.warning
          : AppColors.primary;
      addPart(
        _NodeCell(
          value: frame.values[i],
          tags: tags,
          color: color,
          highlight: isActive || isFound || isInserted,
        ),
      );
      if (frame.removedValue != null && frame.removedIndex == i + 1) {
        addPart(ghost());
      }
    }
    if (count == 0 && frame.removedValue == null) {
      children.add(
        Container(
          width: 180,
          padding: const EdgeInsets.symmetric(vertical: 22),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceHigh.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.outline.withValues(alpha: 0.7)),
          ),
          child: DemoText(
            '空链表（head = null）',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ),
      );
    } else {
      children.add(
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child: DemoText(
            'null',
            style: TextStyle(
              color: AppColors.textSecondary.withValues(alpha: 0.8),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }
    return Container(
      height: 138,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth - 28),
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

class _NodeCell extends StatelessWidget {
  const _NodeCell({
    required this.value,
    required this.tags,
    required this.color,
    this.highlight = false,
    this.ghost = false,
  });

  final int value;
  final List<String> tags;
  final Color color;
  final bool highlight;
  final bool ghost;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 74,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 16,
            child: tags.isEmpty
                ? null
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: DemoText(
                      tags.join(' · '),
                      style: TextStyle(
                        color: color,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 56,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: highlight ? 0.2 : 0.08),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: color.withValues(alpha: ghost ? 0.5 : 0.75),
                width: highlight ? 1.5 : 1,
              ),
              boxShadow: [
                if (highlight && !ghost)
                  BoxShadow(
                    color: color.withValues(alpha: 0.24),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
              ],
            ),
            child: DemoText(
              '$value',
              style: TextStyle(
                color: ghost ? AppColors.orange : AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                decoration: ghost ? TextDecoration.lineThrough : null,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
