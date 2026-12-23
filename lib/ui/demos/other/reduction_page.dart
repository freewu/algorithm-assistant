import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class ReductionFrame {
  const ReductionFrame({
    required this.selected,
    required this.conflicts,
    required this.edgesVisible,
    required this.clique,
    required this.codeLine,
    required this.note,
  });

  final List<int> selected;
  final List<(int, int)> conflicts;
  final bool edgesVisible;
  final bool clique;
  final int codeLine;
  final String note;
}

/// NP-Complete 归约演示：3-SAT 归约到 CLIQUE（团问题）。
class ReductionPage extends StatefulWidget {
  const ReductionPage({super.key});

  @override
  State<ReductionPage> createState() => _ReductionPageState();
}

class _ReductionPageState extends State<ReductionPage> with AppAppearanceAware {
  static const int _n = 9;
  static const List<bool> _positive = <bool>[
    true, true, true, // 子句 C0: (x ∨ y ∨ z)
    false, true, true, // 子句 C1: (¬x ∨ y ∨ z)
    true, false, false, // 子句 C2: (x ∨ ¬y ∨ ¬z)
  ];
  static const List<String> _vars = <String>[
    'x',
    'y',
    'z',
    'x',
    'y',
    'z',
    'x',
    'y',
    'z',
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.16, 0.18),
    Offset(0.16, 0.5),
    Offset(0.16, 0.82),
    Offset(0.5, 0.18),
    Offset(0.5, 0.5),
    Offset(0.5, 0.82),
    Offset(0.84, 0.18),
    Offset(0.84, 0.5),
    Offset(0.84, 0.82),
  ];
  static const _pseudo = <String>[
    '// 3-SAT（子句数 m）归约到 CLIQUE',
    '每个子句的每个文字对应一个顶点（共 3m 个顶点）',
    '不同子句的两个顶点若文字不冲突（非 x 与 ¬x）则连边',
    '枚举每个子句各取一个顶点组成的三元组:',
    '  if 三元组两两之间都有边:',
    '    找到 3-clique ⇒ 对应一个可满足赋值',
    'return 可满足赋值（否则公式不可满足）',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('顶点数', '3m（m 为子句数）'),
      ComplexityEntry('边数', 'O(m²)'),
      ComplexityEntry('归约时间', '多项式 O(m²)'),
      ComplexityEntry('结论', '3-SAT ≤ₚ CLIQUE'),
    ],
    note: '3-SAT 到 CLIQUE 是经典的 NP-Complete 归约：每个子句的每个文字建一个顶点；来自不同子句且不冲突（不是 x 与 ¬x）的两个顶点之间连边。子句数 m 的公式可满足当且仅当构造出的图存在大小为 m 的团。CLIQUE 中检查 m 个顶点两两相邻对应每个子句选一个为真的文字且互不矛盾。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late List<ReductionFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  String _label(int v) => _positive[v] ? _vars[v] : '¬${_vars[v]}';

  int _clauseOf(int v) => v ~/ 3;

  bool _compatible(int a, int b) {
    if (_clauseOf(a) == _clauseOf(b)) return false;
    return !(_vars[a] == _vars[b] && _positive[a] != _positive[b]);
  }

  List<(int, int)> _allEdges() {
    final edges = <(int, int)>[];
    for (var a = 0; a < _n; a++) {
      for (var b = a + 1; b < _n; b++) {
        if (_compatible(a, b)) edges.add((a, b));
      }
    }
    return edges;
  }

  List<ReductionFrame> _buildFrames() {
    final frames = <ReductionFrame>[
      const ReductionFrame(
        selected: <int>[],
        conflicts: <(int, int)>[],
        edgesVisible: false,
        clique: false,
        codeLine: 0,
        note: '公式包含 3 个子句：C0 = (x ∨ y ∨ z)，C1 = (¬x ∨ y ∨ z)，C2 = (x ∨ ¬y ∨ ¬z)。每个子句的 3 个文字各建一个顶点，共 9 个顶点。',
      ),
    ];
    final edgeCount = _allEdges().length;
    frames.add(
      ReductionFrame(
        selected: const <int>[],
        conflicts: const <(int, int)>[],
        edgesVisible: true,
        clique: false,
        codeLine: 2,
        note:
            '在所有来自不同子句、且不是互补文字（x 与 ¬x）的顶点对之间连边。图中一共有 ${3 * 9} 个跨子句顶点对，去掉互补冲突后形成 $edgeCount 条边。',
      ),
    );
    for (var i = 0; i < 3; i++) {
      for (var j = 0; j < 3; j++) {
        for (var k = 0; k < 3; k++) {
          final a = i;
          final b = 3 + j;
          final c = 6 + k;
          final selected = <int>[a, b, c];
          final conflicts = <(int, int)>[];
          for (final pair in <(int, int)>[(a, b), (a, c), (b, c)]) {
            if (!_compatible(pair.$1, pair.$2)) conflicts.add(pair);
          }
          if (conflicts.isEmpty) {
            final assignment = <String, bool>{};
            for (final v in selected) {
              assignment[_vars[v]] = _positive[v];
            }
            final assignmentText = assignment.entries
                .map((e) => '${e.key} = ${e.value ? 'true' : 'false'}')
                .join(', ');
            frames.add(
              ReductionFrame(
                selected: selected,
                conflicts: const <(int, int)>[],
                edgesVisible: true,
                clique: true,
                codeLine: 5,
                note:
                    '三元组 {${selected.map(_label).join(', ')}} 两两之间都有边，构成 3-clique！对应赋值：$assignmentText，使 3 个子句同时为真，因此原 3-SAT 公式可满足。',
              ),
            );
            return frames;
          }
          frames.add(
            ReductionFrame(
              selected: selected,
              conflicts: conflicts,
              edgesVisible: true,
              clique: false,
              codeLine: 4,
              note:
                  '尝试三元组 {${selected.map(_label).join(', ')}}：存在冲突 ${conflicts.map((e) => '${_label(e.$1)} 与 ${_label(e.$2)}').join('、')}，缺少边，不是团。',
            ),
          );
        }
      }
    }
    return frames;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final selectedSet = frame.selected.toSet();
        final conflictSet = frame.conflicts.toSet();
        final allEdges = _allEdges();
        final selectedEdgeSet = <(int, int)>{
          if (frame.selected.length == 3)
            for (final p in <(int, int)>[
              (frame.selected[0], frame.selected[1]),
              (frame.selected[0], frame.selected[2]),
              (frame.selected[1], frame.selected[2]),
            ])
              p.$1 < p.$2 ? p : (p.$2, p.$1),
        };
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: _label(i),
              border: conflictSet.any((e) => e.$1 == i || e.$2 == i)
                  ? AppColors.error
                  : selectedSet.contains(i)
                  ? (frame.clique ? AppColors.tertiary : AppColors.primary)
                  : AppColors.outline,
              fill: selectedSet.contains(i)
                  ? (frame.clique ? AppColors.tertiary : AppColors.primary)
                        .withValues(alpha: 0.22)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[];
        if (frame.edgesVisible) {
          for (final e in allEdges) {
            final key = e.$1 < e.$2 ? e : (e.$2, e.$1);
            final isSelected = selectedEdgeSet.contains(key);
            edges.add(
              LabEdge(
                from: e.$1,
                to: e.$2,
                color: isSelected
                    ? (frame.clique ? AppColors.tertiary : AppColors.primary)
                    : AppColors.outline,
                width: isSelected ? 2.8 : 0.8,
                dashed: !isSelected,
              ),
            );
          }
        }
        for (final e in frame.conflicts) {
          edges.add(
            LabEdge(
              from: e.$1,
              to: e.$2,
              color: AppColors.error,
              width: 2.4,
              dashed: true,
            ),
          );
        }
        return DemoPageScaffold(
          title: S.content('demo.name.reductions', 'NP 完全归约'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_outlined,
              trailing: DemoText(
                '3-SAT → CLIQUE',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DemoText(
                    '子句：C0=(x∨y∨z)   C1=(¬x∨y∨z)   C2=(x∨¬y∨¬z)',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  LabGraphView(
                    positions: _positions,
                    nodes: nodes,
                    edges: edges,
                    height: 300,
                    nodeRadius: 17,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.outline, '不冲突的候选边'),
                      (AppColors.primary, '当前检查的三元组'),
                      (AppColors.tertiary, '找到的 3-clique'),
                      (AppColors.error, '互补文字冲突'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('子句数', '3'),
                      ('顶点数', '$_n'),
                      ('边数', '${allEdges.length}'),
                      (
                        '当前三元组',
                        frame.selected.isEmpty
                            ? '—'
                            : frame.selected.map(_label).join(' / '),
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
              title: S.aboutTitle(S.content('demo.name.reductions', 'NP 完全归约')),
              text: '归约（Reduction）把问题 A 的任意实例在多项式时间内转化为问题 B 的实例，使得 A 有解当且仅当 B 有解。3-SAT 到 CLIQUE 的归约证明了 CLIQUE 是 NP-hard；若能在多项式时间内解决 CLIQUE，就能解决所有 NP 问题。',
            ),
          ],
        );
      },
    );
  }
}
