import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class CycleFindingFrame {
  const CycleFindingFrame({
    required this.slow,
    required this.fast,
    required this.phase,
    required this.entry,
    required this.cycleLength,
    required this.cycleNodes,
    required this.codeLine,
    required this.note,
  });

  final int? slow;
  final int? fast;
  final int phase;
  final int? entry;
  final int? cycleLength;
  final Set<int> cycleNodes;
  final int codeLine;
  final String note;
}

/// 循环查找演示：Floyd 龟兔赛跑算法（判定环、求入口、求环长）。
class CycleFindingPage extends StatefulWidget {
  const CycleFindingPage({super.key});

  @override
  State<CycleFindingPage> createState() => _CycleFindingPageState();
}

class _CycleFindingPageState extends State<CycleFindingPage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    '// 阶段 1：判断是否有环',
    'slow = head; fast = head',
    'while fast != null and fast.next != null:',
    '  slow = slow.next',
    '  fast = fast.next.next',
    '  if slow == fast: 找到相遇点 meeting，进入阶段 2',
    '// 阶段 2：找环入口',
    'slow = head; fast = meeting',
    'while slow != fast: slow = slow.next; fast = fast.next',
    'entry = slow                     // 环入口',
    '// 阶段 3：求环长度',
    'length = 1; cur = entry.next',
    'while cur != entry: cur = cur.next; length += 1',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('判断是否有环', 'O(n)'),
      ComplexityEntry('找环入口', 'O(n)'),
      ComplexityEntry('求环长度', 'O(n)'),
      ComplexityEntry('空间', 'O(1)'),
    ],
    note: 'Floyd 龟兔算法用两个一快一慢的指针遍历：若存在环，快指针最终会追上慢指针。相遇后把慢指针放回头部、两指针同速前进，再次相遇的位置就是环入口；从入口走一圈即环长。总时间 O(n)，仅用常数空间。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  var _preset = 0;
  late List<int> _next;
  late List<CycleFindingFrame> _frames;

  static const _presets = <(String, List<int>)>[
    ('带尾巴的环', <int>[1, 2, 3, 4, 2]),
    ('纯环', <int>[1, 2, 3, 4, 0]),
    ('无环（终止于终点）', <int>[1, 2, 3, 4, -1]),
  ];

  static const _positions = <Offset>[
    Offset(0.12, 0.52),
    Offset(0.30, 0.2),
    Offset(0.52, 0.5),
    Offset(0.72, 0.2),
    Offset(0.86, 0.68),
  ];

  @override
  void initState() {
    super.initState();
    _loadPreset(0);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _loadPreset(int index) {
    _preset = index;
    _next = List<int>.of(_presets[index].$2);
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  int? _f(int? node) {
    if (node == null) return null;
    if (node < 0 || node >= _next.length) return null;
    final next = _next[node];
    return next < 0 ? null : next;
  }

  List<CycleFindingFrame> _buildFrames() {
    final frames = <CycleFindingFrame>[];
    final head = 0;
    frames.add(
      CycleFindingFrame(
        slow: head,
        fast: head,
        phase: 1,
        entry: null,
        cycleLength: null,
        cycleNodes: const <int>{},
        codeLine: 1,
        note: '阶段 1：slow 与 fast 都从头节点 $head 出发，fast 每次走两步、slow 每次走一步。',
      ),
    );
    int? slow = head;
    int? fast = head;
    int? meeting;
    var guard = 0;
    while (fast != null && _f(fast) != null && guard++ < 100) {
      slow = _f(slow);
      fast = _f(_f(fast));
      frames.add(
        CycleFindingFrame(
          slow: slow,
          fast: fast,
          phase: 1,
          entry: null,
          cycleLength: null,
          cycleNodes: const <int>{},
          codeLine: 4,
          note: fast == null
              ? 'fast 走到终点 null，无法继续前进：该链不存在环。'
              : slow == fast
              ? 'slow 与 fast 都停在节点 $slow：龟兔相遇，说明存在环！'
              : 'slow 前进一步到 $slow，fast 前进两步到 $fast，两者还未相遇。',
        ),
      );
      if (fast == null) break;
      if (slow == fast) {
        meeting = slow;
        break;
      }
    }
    if (meeting == null) {
      frames.add(
        CycleFindingFrame(
          slow: slow,
          fast: fast,
          phase: 1,
          entry: null,
          cycleLength: 0,
          cycleNodes: const <int>{},
          codeLine: 3,
          note: 'fast 无法继续走两步，循环结束：结论是链表无环。',
        ),
      );
      return frames;
    }
    frames.add(
      CycleFindingFrame(
        slow: slow,
        fast: fast,
        phase: 2,
        entry: null,
        cycleLength: null,
        cycleNodes: const <int>{},
        codeLine: 6,
        note: '阶段 2：把 slow 放回 head，fast 留在相遇点 $meeting，然后两指针每次各走一步。',
      ),
    );
    slow = head;
    fast = meeting;
    guard = 0;
    while (slow != fast && guard++ < 100) {
      slow = _f(slow);
      fast = _f(fast);
      frames.add(
        CycleFindingFrame(
          slow: slow,
          fast: fast,
          phase: 2,
          entry: slow == fast ? slow : null,
          cycleLength: null,
          cycleNodes: const <int>{},
          codeLine: 8,
          note: slow == fast
              ? '两指针在节点 $slow 再次相遇：它就是环的入口。'
              : 'slow 到 $slow，fast 到 $fast，继续同步前进。',
        ),
      );
    }
    final entry = slow ?? head;
    // 计算环长与环上节点。
    final cycleNodes = <int>{entry};
    var length = 1;
    var cur = _f(entry) ?? entry;
    guard = 0;
    while (cur != entry && guard++ < 100) {
      cycleNodes.add(cur);
      length++;
      cur = _f(cur) ?? entry;
    }
    frames.add(
      CycleFindingFrame(
        slow: entry,
        fast: entry,
        phase: 3,
        entry: entry,
        cycleLength: length,
        cycleNodes: Set<int>.of(cycleNodes),
        codeLine: 10,
        note:
            '阶段 3：从入口 $entry 出发绕环一周回到入口，数得环上共 $length 个节点（${cycleNodes.join(' → ')}）。',
      ),
    );
    var walk = _f(entry) ?? entry;
    var count = 1;
    guard = 0;
    while (walk != entry && guard++ < 100) {
      count++;
      frames.add(
        CycleFindingFrame(
          slow: walk,
          fast: entry,
          phase: 3,
          entry: entry,
          cycleLength: count,
          cycleNodes: Set<int>.of(cycleNodes),
          codeLine: 12,
          note: '绕环计数：当前在节点 $walk，已数到 $count 个节点；继续沿 next 前进直到回到入口 $entry。',
        ),
      );
      walk = _f(walk) ?? entry;
    }
    frames.add(
      CycleFindingFrame(
        slow: entry,
        fast: entry,
        phase: 3,
        entry: entry,
        cycleLength: length,
        cycleNodes: Set<int>.of(cycleNodes),
        codeLine: 12,
        note: '回到入口 $entry：环入口 = $entry，环长度 = $length。',
      ),
    );
    return frames;
  }

  void _setPreset(int index) {
    setState(() => _loadPreset(index));
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final nodes = <LabNode>[
          for (var i = 0; i < _next.length; i++)
            LabNode(
              label: '$i',
              border: frame.slow == i
                  ? AppColors.primary
                  : frame.fast == i
                  ? AppColors.orange
                  : frame.cycleNodes.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: frame.slow == i
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : frame.fast == i
                  ? AppColors.orange.withValues(alpha: 0.22)
                  : frame.cycleNodes.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (var i = 0; i < _next.length; i++)
            if (_next[i] >= 0)
              LabEdge(
                from: i,
                to: _next[i],
                directed: true,
                color:
                    frame.cycleNodes.contains(i) &&
                        frame.cycleNodes.contains(_next[i])
                    ? AppColors.tertiary
                    : AppColors.outline,
                width: frame.slow == i || frame.fast == i ? 2.2 : 1.4,
              ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.cycle-finding', '循环查找'),
          children: [
            DemoCard(
              title: '选择函数图 f(i) = next[i]',
              icon: Icons.touch_app_rounded,
              child: LabChoiceBar<int>(
                value: _preset,
                options: [
                  for (var i = 0; i < _presets.length; i++)
                    (
                      i,
                      '${_presets[i].$1}：${_presets[i].$2.map((e) => e < 0 ? '∅' : '$e').join(', ')}',
                    ),
                ],
                onChanged: _setPreset,
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.visualization,
              icon: Icons.loop_rounded,
              trailing: DemoText(
                '阶段 ${frame.phase} / 3',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabGraphView(
                    positions: _positions.sublist(0, _next.length),
                    nodes: nodes,
                    edges: edges,
                    height: 220,
                  ),
                  const SizedBox(height: 10),
                  LabDataStrip(
                    values: _next.map((e) => e < 0 ? '∅' : '$e').toList(),
                    labels: List<String>.generate(_next.length, (i) => 'f($i)'),
                    active: {
                      if (frame.slow != null) frame.slow!,
                      if (frame.fast != null) frame.fast!,
                    },
                    done: frame.cycleNodes,
                    cellWidth: 50,
                    cellHeight: 38,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '慢指针 slow'),
                      (AppColors.orange, '快指针 fast'),
                      (AppColors.tertiary, '已确定在环上的节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('slow', frame.slow == null ? 'null' : '${frame.slow}'),
                      ('fast', frame.fast == null ? 'null' : '${frame.fast}'),
                      ('环入口', frame.entry == null ? '—' : '${frame.entry}'),
                      (
                        '环长度',
                        frame.cycleLength == null
                            ? '—'
                            : '${frame.cycleLength}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.operations,
              icon: Icons.play_circle_outline_rounded,
              child: PlaybackBar(
                isPlaying: _player.isPlaying,
                canPlay: _player.totalFrames > 1,
                canStepForward: _player.canStepForward,
                canStepBack: _player.canStepBack,
                onPlayPause: _player.togglePlay,
                onStepForward: _player.stepForward,
                onStepBack: _player.stepBack,
                onReset: () => _player.jumpTo(0),
                onRandom: null,
                speed: _player.speed,
                onSpeedChanged: _player.setSpeed,
                currentStep: index,
                totalSteps: _player.totalSteps,
                showBack: true,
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
              title: S.aboutTitle(S.content('demo.name.cycle-finding', '循环查找')),
              text: '循环查找（Cycle Detection）用于判断链表/函数图是否有环，并求出环入口和环长。Floyd 龟兔算法利用快慢指针相遇性质，只需 O(1) 额外空间；也可以用哈希表记录访问过的节点，但空间为 O(n)。',
            ),
          ],
        );
      },
    );
  }
}
