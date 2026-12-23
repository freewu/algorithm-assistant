import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class SteinerFrame {
  const SteinerFrame({
    required this.included,
    required this.selectedEdges,
    required this.weight,
    required this.bestWeight,
    required this.bestEdges,
    required this.connected,
    required this.codeLine,
    required this.note,
  });

  final List<int> included;
  final List<int> selectedEdges;
  final int? weight;
  final int? bestWeight;
  final List<int> bestEdges;
  final bool connected;
  final int codeLine;
  final String note;
}

/// Steiner 树演示：枚举非终端顶点子集，对每个子集用 Kruskal 求最小生成树。
class SteinerTreePage extends StatefulWidget {
  const SteinerTreePage({super.key});

  @override
  State<SteinerTreePage> createState() => _SteinerTreePageState();
}

class _SteinerTreePageState extends State<SteinerTreePage>
    with AppAppearanceAware {
  static const int _n = 6;
  static const List<int> _terminals = <int>[0, 1, 2];
  static const List<int> _candidates = <int>[3, 4, 5];
  static const List<(int, int, int)> _edges = <(int, int, int)>[
    (0, 3, 3),
    (0, 1, 8),
    (1, 2, 10),
    (1, 4, 2),
    (2, 5, 2),
    (3, 4, 4),
    (4, 5, 2),
    (0, 4, 5),
    (1, 5, 9),
    (2, 4, 8),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.16, 0.22),
    Offset(0.5, 0.1),
    Offset(0.84, 0.22),
    Offset(0.16, 0.8),
    Offset(0.5, 0.88),
    Offset(0.84, 0.8),
  ];
  static const _pseudo = <String>[
    'best = ∞',
    'for mask in 所有非终端顶点子集:',
    "  V' = terminals ∪ mask",
    "  T' = Kruskal(V' 诱导的子图)",
    "  if T' 连通且 weight(T') < best:",
    "    best = weight(T'); bestTree = T'",
    'return bestTree        // Steiner 树',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('枚举非终端子集', 'O(2^s · (E log E + V))'),
      ComplexityEntry('Kruskal 每次', 'O(E log E)'),
      ComplexityEntry('空间', 'O(V + E)'),
      ComplexityEntry('问题性质', 'NP-hard'),
    ],
    note: 'Steiner 树问题要求用最小的总边权把给定终端集合连通，允许经过额外的 Steiner 顶点。它比最小生成树更难：一般图上是 NP-hard，枚举 Steiner 顶点子集并对每个子图求 MST 是一种 O(2^s · E log E) 的精确算法。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late List<SteinerFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  (List<int>?, int) _kruskal(Set<int> included) {
    final edgeOrder = List<int>.generate(_edges.length, (i) => i)
      ..sort((a, b) => _edges[a].$3.compareTo(_edges[b].$3));
    final parent = List<int>.generate(_n, (i) => i);
    int find(int x) {
      while (parent[x] != x) {
        parent[x] = parent[parent[x]];
        x = parent[x];
      }
      return x;
    }

    final selected = <int>[];
    var weight = 0;
    for (final e in edgeOrder) {
      final u = _edges[e].$1;
      final v = _edges[e].$2;
      if (!included.contains(u) || !included.contains(v)) continue;
      final ru = find(u);
      final rv = find(v);
      if (ru == rv) continue;
      parent[ru] = rv;
      selected.add(e);
      weight += _edges[e].$3;
      if (selected.length == included.length - 1) break;
    }
    if (selected.length == included.length - 1) return (selected, weight);
    return (null, weight);
  }

  List<SteinerFrame> _buildFrames() {
    final frames = <SteinerFrame>[
      const SteinerFrame(
        included: <int>[0, 1, 2],
        selectedEdges: <int>[],
        weight: null,
        bestWeight: null,
        bestEdges: <int>[],
        connected: true,
        codeLine: 0,
        note: '终端为顶点 0、1、2，候选 Steiner 顶点为 3、4、5。枚举这 3 个顶点的 8 个子集，对每个子集求包含所有终端与所选 Steiner 顶点的最小生成树。',
      ),
    ];
    var bestWeight = 1 << 30;
    var bestEdges = <int>[];
    var bestIncluded = <int>[];
    for (var mask = 0; mask < (1 << _candidates.length); mask++) {
      final extra = <int>[
        for (var i = 0; i < _candidates.length; i++)
          if ((mask & (1 << i)) != 0) _candidates[i],
      ];
      final included = <int>[..._terminals, ...extra];
      final result = _kruskal(included.toSet());
      final selected = result.$1;
      final weight = result.$2;
      if (selected == null) {
        frames.add(
          SteinerFrame(
            included: included,
            selectedEdges: const <int>[],
            weight: null,
            bestWeight: bestWeight >= (1 << 30) ? null : bestWeight,
            bestEdges: List<int>.of(bestEdges),
            connected: false,
            codeLine: 4,
            note:
                'Steiner 顶点取 {${extra.isEmpty ? '∅' : extra.join(', ')}}：诱导子图不连通，无法形成包含所有终端与这些顶点的树。',
          ),
        );
        continue;
      }
      final improved = weight < bestWeight;
      if (improved) {
        bestWeight = weight;
        bestEdges = selected;
        bestIncluded = included;
      }
      frames.add(
        SteinerFrame(
          included: included,
          selectedEdges: List<int>.of(selected),
          weight: weight,
          bestWeight: bestWeight,
          bestEdges: List<int>.of(bestEdges),
          connected: true,
          codeLine: 5,
          note:
              'Steiner 顶点取 {${extra.isEmpty ? '∅' : extra.join(', ')}}：MST 边为 ${selected.map((e) => '${_edges[e].$1}-${_edges[e].$2}(${_edges[e].$3})').join('、')}，总权 $weight${improved ? '，更新最优' : '，不优于当前最优 $bestWeight'}。',
        ),
      );
    }
    final bestExtra = bestIncluded
        .where((v) => !_terminals.contains(v))
        .toList();
    frames.add(
      SteinerFrame(
        included: bestIncluded,
        selectedEdges: bestEdges,
        weight: bestWeight,
        bestWeight: bestWeight,
        bestEdges: bestEdges,
        connected: true,
        codeLine: 6,
        note:
            '枚举结束：最优 Steiner 树使用 Steiner 顶点 {${bestExtra.join(', ')}}，边为 ${bestEdges.map((e) => '${_edges[e].$1}-${_edges[e].$2}(${_edges[e].$3})').join('、')}，最小总权 = $bestWeight。',
      ),
    );
    return frames;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final includedSet = frame.included.toSet();
        final selectedSet =
            (frame.codeLine == 6 ? frame.bestEdges : frame.selectedEdges)
                .toSet();
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: '$i',
              border: _terminals.contains(i)
                  ? AppColors.primary
                  : includedSet.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: _terminals.contains(i)
                  ? AppColors.primary.withValues(alpha: 0.22)
                  : includedSet.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.16)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (var e = 0; e < _edges.length; e++)
            LabEdge(
              from: _edges[e].$1,
              to: _edges[e].$2,
              label: '${_edges[e].$3}',
              color: selectedSet.contains(e)
                  ? AppColors.tertiary
                  : AppColors.outline,
              width: selectedSet.contains(e) ? 3.0 : 1.0,
              dashed: !selectedSet.contains(e),
            ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.steiner-tree', 'Steiner 树'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_outlined,
              trailing: DemoText(
                '终端 {0, 1, 2}',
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
                      (AppColors.primary, '终端顶点'),
                      (AppColors.tertiary, '当前选中的 Steiner 顶点 / 树边'),
                      (AppColors.outline, '未使用的边'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('终端数', '${_terminals.length}'),
                      ('候选 Steiner 顶点', _candidates.join(', ')),
                      (
                        '当前子集权值',
                        frame.weight == null ? '不连通' : '${frame.weight}',
                      ),
                      (
                        '当前最优权值',
                        frame.bestWeight == null ? '—' : '${frame.bestWeight}',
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
              title: S.aboutTitle(
                S.content('demo.name.steiner-tree', 'Steiner 树'),
              ),
              text: 'Steiner 树要求在允许使用额外 Steiner 顶点的条件下，用最小总边权连通所有终端。一般图上的 Steiner 树问题是 NP-hard 的；小规模实例可以通过枚举 Steiner 顶点子集并对每个子图求最小生成树来精确求解。',
            ),
          ],
        );
      },
    );
  }
}
