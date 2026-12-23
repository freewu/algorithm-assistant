import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum MstMode { kruskal, prim }

class MstFrame {
  const MstFrame({
    required this.selectedEdges,
    required this.visited,
    required this.activeEdge,
    required this.activeRejected,
    required this.totalWeight,
    required this.codeLine,
    required this.note,
  });

  final Set<int> selectedEdges;
  final Set<int> visited;
  final int? activeEdge;
  final bool activeRejected;
  final int totalWeight;
  final int codeLine;
  final String note;
}

class _MstEdge {
  const _MstEdge(this.u, this.v, this.w);
  final int u;
  final int v;
  final int w;
}

/// 最小生成树演示：Kruskal 与 Prim 两种算法。
class MstPage extends StatefulWidget {
  const MstPage({super.key});

  @override
  State<MstPage> createState() => _MstPageState();
}

class _MstPageState extends State<MstPage> with AppAppearanceAware {
  static const int _n = 7;
  static const List<_MstEdge> _edges = <_MstEdge>[
    _MstEdge(0, 1, 7),
    _MstEdge(0, 5, 8),
    _MstEdge(1, 2, 6),
    _MstEdge(1, 6, 5),
    _MstEdge(2, 3, 9),
    _MstEdge(2, 6, 11),
    _MstEdge(3, 4, 10),
    _MstEdge(3, 6, 14),
    _MstEdge(4, 5, 12),
    _MstEdge(4, 6, 13),
    _MstEdge(5, 6, 4),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.1, 0.35),
    Offset(0.36, 0.1),
    Offset(0.82, 0.16),
    Offset(0.92, 0.56),
    Offset(0.66, 0.88),
    Offset(0.22, 0.82),
    Offset(0.5, 0.5),
  ];
  static const _pseudo = <String>[
    '// Kruskal',
    'edges = sort(all edges by weight)',
    'dsu = UnionFind(vertices)',
    'for e in edges:',
    '  if find(e.u) != find(e.v):   // 不会成环',
    '    select e; union(e.u, e.v)',
    '// Prim',
    'visited = {start}',
    'repeat: 选连接 visited 与未访问点的最小权边 e',
    '  select e; visited.add(新顶点)',
    '直到选了 V - 1 条边',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('Kruskal 时间', 'O(E log E)'),
      ComplexityEntry('Kruskal 空间', 'O(V + E)'),
      ComplexityEntry('Prim（堆优化）', 'O(E log V)'),
      ComplexityEntry('Prim（邻接矩阵）', 'O(V²)'),
      ComplexityEntry('性质', '贪心，得到总权值和最小的生成树'),
    ],
    note: 'Kruskal 按边权从小到大排序，借助并查集跳过会形成环的边；Prim 从任意起点出发，每次选连接已访问集合与未访问顶点的最小边并扩张一个顶点。两者都是贪心算法，在连通带权无向图上都能找到最小生成树。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  MstMode _mode = MstMode.kruskal;
  late List<MstFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  List<MstFrame> _buildFrames() {
    return _mode == MstMode.kruskal ? _kruskalFrames() : _primFrames();
  }

  List<MstFrame> _kruskalFrames() {
    final frames = <MstFrame>[
      const MstFrame(
        selectedEdges: <int>{},
        visited: <int>{},
        activeEdge: null,
        activeRejected: false,
        totalWeight: 0,
        codeLine: 0,
        note: 'Kruskal：先把全部 11 条边按权值从小到大排序，再用并查集判断每条边是否成环。',
      ),
    ];
    final order = List<int>.generate(_edges.length, (i) => i)
      ..sort((a, b) => _edges[a].w.compareTo(_edges[b].w));
    final parent = List<int>.generate(_n, (i) => i);
    int find(int x) {
      var r = x;
      while (parent[r] != r) {
        r = parent[r];
      }
      return r;
    }

    final selected = <int>{};
    final visited = <int>{};
    var total = 0;
    for (final idx in order) {
      final e = _edges[idx];
      final ru = find(e.u);
      final rv = find(e.v);
      if (ru != rv) {
        parent[ru] = rv;
        selected.add(idx);
        visited.addAll(<int>{e.u, e.v});
        total += e.w;
        frames.add(
          MstFrame(
            selectedEdges: Set<int>.of(selected),
            visited: Set<int>.of(visited),
            activeEdge: idx,
            activeRejected: false,
            totalWeight: total,
            codeLine: 5,
            note:
                '扫描边 ($idx: ${e.u}-${e.v}, 权 ${e.w})：两端属于不同集合，选中加入生成森林；当前总权重 $total。',
          ),
        );
      } else {
        frames.add(
          MstFrame(
            selectedEdges: Set<int>.of(selected),
            visited: Set<int>.of(visited),
            activeEdge: idx,
            activeRejected: true,
            totalWeight: total,
            codeLine: 4,
            note: '扫描边 ($idx: ${e.u}-${e.v}, 权 ${e.w})：两端已在同一集合，加入会形成环，跳过。',
          ),
        );
      }
      if (selected.length == _n - 1) break;
    }
    frames.add(
      MstFrame(
        selectedEdges: Set<int>.of(selected),
        visited: Set<int>.of(visited),
        activeEdge: null,
        activeRejected: false,
        totalWeight: total,
        codeLine: 5,
        note: '已选满 ${_n - 1} 条边，生成树完成：最小生成树总权重 = $total。',
      ),
    );
    return frames;
  }

  List<MstFrame> _primFrames() {
    final visited = <int>{0};
    final selected = <int>{};
    var total = 0;
    final frames = <MstFrame>[
      const MstFrame(
        selectedEdges: <int>{},
        visited: <int>{0},
        activeEdge: null,
        activeRejected: false,
        totalWeight: 0,
        codeLine: 7,
        note: 'Prim：任选起点 0 加入集合，之后每次选择连接集合内外的最小权边。',
      ),
    ];
    while (selected.length < _n - 1) {
      int? bestEdge;
      int? nextVertex;
      for (var i = 0; i < _edges.length; i++) {
        if (selected.contains(i)) continue;
        final e = _edges[i];
        final uIn = visited.contains(e.u);
        final vIn = visited.contains(e.v);
        if (uIn == vIn) continue;
        if (bestEdge == null || e.w < _edges[bestEdge].w) {
          bestEdge = i;
          nextVertex = uIn ? e.v : e.u;
        }
      }
      if (bestEdge == null || nextVertex == null) break;
      final e = _edges[bestEdge];
      selected.add(bestEdge);
      visited.add(nextVertex);
      total += e.w;
      frames.add(
        MstFrame(
          selectedEdges: Set<int>.of(selected),
          visited: Set<int>.of(visited),
          activeEdge: bestEdge,
          activeRejected: false,
          totalWeight: total,
          codeLine: 9,
          note:
              '选择最小割边 (${e.u}-${e.v}, 权 ${e.w})，把顶点 $nextVertex 加入生成树；当前总权重 $total。',
        ),
      );
    }
    frames.add(
      MstFrame(
        selectedEdges: Set<int>.of(selected),
        visited: Set<int>.of(visited),
        activeEdge: null,
        activeRejected: false,
        totalWeight: total,
        codeLine: 10,
        note: '已加入全部 $_n 个顶点，生成树完成：最小生成树总权重 = $total。',
      ),
    );
    return frames;
  }

  void _setMode(MstMode mode) {
    setState(() {
      _mode = mode;
      _frames = _buildFrames();
    });
    _player.load(_frames.length);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: '$i',
              border: frame.visited.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: frame.visited.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.2)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (var i = 0; i < _edges.length; i++)
            LabEdge(
              from: _edges[i].u,
              to: _edges[i].v,
              label: '${_edges[i].w}',
              color: i == frame.activeEdge
                  ? (frame.activeRejected ? AppColors.error : AppColors.primary)
                  : frame.selectedEdges.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              width: frame.selectedEdges.contains(i) || i == frame.activeEdge
                  ? 3
                  : 1.4,
              dashed: i == frame.activeEdge && frame.activeRejected,
            ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.mst', '最小生成树'),
          children: [
            DemoCard(
              title: '选择算法',
              icon: Icons.touch_app_rounded,
              child: LabChoiceBar<MstMode>(
                value: _mode,
                options: const [
                  (MstMode.kruskal, 'Kruskal（按边排序 + 并查集）'),
                  (MstMode.prim, 'Prim（从顶点扩张）'),
                ],
                onChanged: _setMode,
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_outlined,
              trailing: DemoText(
                'V = $_n, E = ${_edges.length}',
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
                    positions: _positions,
                    nodes: nodes,
                    edges: edges,
                    height: 290,
                    nodeRadius: 17,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.tertiary, '已选入生成树的边 / 顶点'),
                      (AppColors.primary, '当前考察的边'),
                      (AppColors.error, '被跳过的成环边'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('已选边数', '${frame.selectedEdges.length} / ${_n - 1}'),
                      ('当前总权重', '${frame.totalWeight}'),
                      ('已访问顶点', '${frame.visited.length} / $_n'),
                      ('当前步', '$index / ${_player.totalSteps}'),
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
              title: S.aboutTitle(S.content('demo.name.mst', '最小生成树')),
              text: '最小生成树（MST）是连通无向带权图中总权重最小的生成树。Kruskal 按边权升序加边并用并查集避免成环；Prim 从起点不断扩张，每次取跨越已选集合的最小边。',
            ),
          ],
        );
      },
    );
  }
}
