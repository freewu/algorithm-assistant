import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class VertexCoverFrame {
  const VertexCoverFrame({
    required this.candidate,
    required this.uncoveredEdges,
    required this.best,
    required this.codeLine,
    required this.note,
  });

  final List<int> candidate;
  final List<int> uncoveredEdges;
  final List<int> best;
  final int codeLine;
  final String note;
}

/// 最小顶点覆盖（Minimum Vertex Cover）：枚举顶点子集暴力求解。
class VertexCoverPage extends StatefulWidget {
  const VertexCoverPage({super.key});

  @override
  State<VertexCoverPage> createState() => _VertexCoverPageState();
}

class _VertexCoverPageState extends State<VertexCoverPage>
    with AppAppearanceAware {
  static const int _n = 6;
  static const List<(int, int)> _edges = <(int, int)>[
    (0, 1),
    (1, 2),
    (2, 0),
    (2, 3),
    (3, 4),
    (4, 5),
    (5, 3),
    (1, 4),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.2, 0.25),
    Offset(0.5, 0.12),
    Offset(0.5, 0.48),
    Offset(0.82, 0.38),
    Offset(0.68, 0.8),
    Offset(0.28, 0.78),
  ];
  static const _pseudo = <String>[
    'best = 所有顶点        // 初始可行解（上界）',
    'for mask in 所有顶点子集（按大小递增）:',
    '  if popcount(mask) >= |best|: continue',
    '  allCovered = true',
    '  for (u, v) in edges:',
    '    if u not in mask and v not in mask:',
    '      allCovered = false; break',
    '  if allCovered: best = mask',
    'return best',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('枚举所有子集', 'O(2^V · E)'),
      ComplexityEntry('空间', 'O(V + E)'),
      ComplexityEntry('问题性质', 'NP-hard（一般图）'),
      ComplexityEntry('二分图', '可用 König 定理在多项式时间求解'),
    ],
    note: '顶点覆盖是选择最少的顶点，使图中每条边至少有一个端点被选中。它是 NP-hard 问题，暴力枚举所有顶点子集需要 O(2^V·E)；二分图上由 König 定理可转化为最大匹配。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.2,
  );
  late List<VertexCoverFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  int _popcount(int x) {
    var count = 0;
    while (x != 0) {
      x &= x - 1;
      count++;
    }
    return count;
  }

  List<VertexCoverFrame> _buildFrames() {
    final frames = <VertexCoverFrame>[
      const VertexCoverFrame(
        candidate: <int>[],
        uncoveredEdges: <int>[],
        best: <int>[0, 1, 2, 3, 4, 5],
        codeLine: 0,
        note: '图有 6 个顶点、8 条边。先令 best = 所有顶点（一定覆盖全部边），再按顶点数从小到大枚举子集寻找最小覆盖。',
      ),
    ];
    final masks = List<int>.generate(1 << _n, (m) => m)
      ..sort((a, b) {
        final cmp = _popcount(a).compareTo(_popcount(b));
        return cmp != 0 ? cmp : a.compareTo(b);
      });
    for (final mask in masks) {
      final selected = <int>[
        for (var i = 0; i < _n; i++)
          if ((mask & (1 << i)) != 0) i,
      ];
      final uncovered = <int>[];
      for (var e = 0; e < _edges.length; e++) {
        final edge = _edges[e];
        if ((mask & (1 << edge.$1)) == 0 && (mask & (1 << edge.$2)) == 0) {
          uncovered.add(e);
        }
      }
      if (uncovered.isEmpty) {
        frames.add(
          VertexCoverFrame(
            candidate: selected,
            uncoveredEdges: const <int>[],
            best: selected,
            codeLine: 7,
            note:
                '顶点集 {${selected.join(', ')}}（大小 ${selected.length}）覆盖了全部 ${_edges.length} 条边，由于按大小递增枚举，它就是最小顶点覆盖。',
          ),
        );
        break;
      }
      frames.add(
        VertexCoverFrame(
          candidate: selected,
          uncoveredEdges: uncovered,
          best: const <int>[],
          codeLine: 5,
          note:
              '尝试 ${selected.isEmpty ? '空集' : '顶点集 {${selected.join(', ')}}'}（大小 ${selected.length}）：边 ${uncovered.map((e) => '(${_edges[e].$1},${_edges[e].$2})').join('、')} 两端都未选中，未完全覆盖。',
        ),
      );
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
        final candidateSet = frame.candidate.toSet();
        final bestSet = frame.best.toSet();
        final uncoveredSet = frame.uncoveredEdges.toSet();
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: '$i',
              border: candidateSet.contains(i)
                  ? AppColors.primary
                  : bestSet.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: candidateSet.contains(i)
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : bestSet.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (var e = 0; e < _edges.length; e++)
            LabEdge(
              from: _edges[e].$1,
              to: _edges[e].$2,
              color: uncoveredSet.contains(e)
                  ? AppColors.error
                  : AppColors.outline,
              width: uncoveredSet.contains(e) ? 2.8 : 1.4,
            ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.mvc', '最小顶点覆盖'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.hub_outlined,
              trailing: DemoText(
                'V = $_n, E = ${_edges.length}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabGraphView(
                    positions: _positions,
                    nodes: nodes,
                    edges: edges,
                    height: 280,
                    nodeRadius: 16,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前枚举的顶点集'),
                      (AppColors.tertiary, '当前最优覆盖'),
                      (AppColors.error, '尚未被覆盖的边'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      (
                        '当前候选大小',
                        frame.candidate.isEmpty
                            ? '0'
                            : '${frame.candidate.length}',
                      ),
                      (
                        '当前候选顶点',
                        frame.candidate.isEmpty
                            ? '∅'
                            : frame.candidate.join(', '),
                      ),
                      ('未覆盖边数', '${frame.uncoveredEdges.length}'),
                      (
                        '最优覆盖',
                        frame.best.isEmpty
                            ? '待定'
                            : frame.best.length == _n
                            ? '全部顶点'
                            : frame.best.join(', '),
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
              title: S.aboutTitle(S.content('demo.name.mvc', '最小顶点覆盖')),
              text: '最小顶点覆盖（MVC）求最小的顶点集合，使图中每条边至少有一个端点在该集合中。它是最经典的 NP-hard 问题之一；在二分图上可借助 König 定理转化为最大匹配，在一般图上常用暴力或分支搜索求解。',
            ),
          ],
        );
      },
    );
  }
}
