import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum GraphStoreMode { matrix, adjacency, edgeList }

class GraphStoreFrame {
  const GraphStoreFrame({
    required this.activeEdge,
    required this.codeLine,
    required this.note,
  });

  final int activeEdge;
  final int codeLine;
  final String note;
}

class _Edge {
  const _Edge(this.u, this.v, this.w);
  final int u;
  final int v;
  final int w;
}

/// 图的存储结构演示：邻接矩阵 (AM) / 邻接表 (AL) / 边列表 (EL)。
class GraphStructurePage extends StatefulWidget {
  const GraphStructurePage({super.key});

  @override
  State<GraphStructurePage> createState() => _GraphStructurePageState();
}

class _GraphStructurePageState extends State<GraphStructurePage>
    with AppAppearanceAware {
  static const int _n = 6;
  static const List<_Edge> _edges = <_Edge>[
    _Edge(0, 1, 4),
    _Edge(0, 2, 2),
    _Edge(1, 2, 1),
    _Edge(1, 3, 5),
    _Edge(2, 3, 8),
    _Edge(2, 5, 12),
    _Edge(3, 4, 10),
    _Edge(4, 5, 6),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.12, 0.5),
    Offset(0.32, 0.14),
    Offset(0.34, 0.68),
    Offset(0.58, 0.24),
    Offset(0.64, 0.82),
    Offset(0.88, 0.5),
  ];
  static const _pseudo = <String>[
    '邻接矩阵 AM: matrix[u][v] = w     // 空间 O(V^2)',
    '  查询 (u, v) 是否有边: O(1)',
    '  遍历 u 的所有邻居: O(V)',
    '邻接表 AL: adj[u].add((v, w))      // 空间 O(V + E)',
    '  查询 (u, v): O(deg(u))',
    '  遍历 u 的所有邻居: O(deg(u))',
    '边列表 EL: edges.add((u, v, w))    // 空间 O(E)',
    '  遍历所有边很方便，适合 Kruskal / Bellman-Ford',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('邻接矩阵空间', 'O(V²)'),
      ComplexityEntry('邻接表空间', 'O(V + E)'),
      ComplexityEntry('边列表空间', 'O(E)'),
      ComplexityEntry('矩阵判断邻接', 'O(1)'),
      ComplexityEntry('邻接表遍历邻居', 'O(deg(v))'),
    ],
    note: '稠密图适合邻接矩阵，稀疏图适合邻接表或边列表；邻接矩阵 (u,v) 判断 O(1)，邻接表遍历邻居更快，边列表则适合需要反复扫描所有边的算法。',
  );

  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  GraphStoreMode _mode = GraphStoreMode.matrix;
  late List<GraphStoreFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  List<GraphStoreFrame> _buildFrames() {
    final frames = <GraphStoreFrame>[
      const GraphStoreFrame(
        activeEdge: -1,
        codeLine: 0,
        note: '无向带权图：6 个顶点、8 条边。切换上方存储方式，点击播放逐步扫描各条边。',
      ),
    ];
    for (var i = 0; i < _edges.length; i++) {
      final e = _edges[i];
      final code = switch (_mode) {
        GraphStoreMode.matrix => 0,
        GraphStoreMode.adjacency => 3,
        GraphStoreMode.edgeList => 6,
      };
      frames.add(
        GraphStoreFrame(
          activeEdge: i,
          codeLine: code,
          note: switch (_mode) {
            GraphStoreMode.matrix =>
              '邻接矩阵：matrix[${e.u}][${e.v}] = ${e.w}，同时对称写入 matrix[${e.v}][${e.u}] = ${e.w}（无向图）。',
            GraphStoreMode.adjacency =>
              '邻接表：顶点 ${e.u} 的链表追加 (${e.v}, ${e.w})，顶点 ${e.v} 的链表追加 (${e.u}, ${e.w})。',
            GraphStoreMode.edgeList =>
              '边列表：保存第 ${i + 1} 条边 (${e.u}, ${e.v}, 权值 ${e.w})。',
          },
        ),
      );
    }
    return frames;
  }

  void _setMode(GraphStoreMode mode) {
    setState(() {
      _mode = mode;
      _frames = _buildFrames();
    });
    _player.load(_frames.length);
  }

  int? _weight(int u, int v) {
    for (final e in _edges) {
      if ((e.u == u && e.v == v) || (e.u == v && e.v == u)) return e.w;
    }
    return null;
  }

  List<(int, int)> _neighbors(int u) {
    final out = <(int, int)>[];
    for (final e in _edges) {
      if (e.u == u) out.add((e.v, e.w));
      if (e.v == u) out.add((e.u, e.w));
    }
    out.sort((a, b) => a.$1.compareTo(b.$1));
    return out;
  }

  Widget _chip(String text, {bool active = false, bool muted = false}) {
    return Container(
      width: 38,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active
            ? AppColors.primary.withValues(alpha: 0.2)
            : AppColors.surfaceHigh.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: active
              ? AppColors.primary
              : muted
              ? AppColors.outline.withValues(alpha: 0.35)
              : AppColors.outline,
          width: active ? 1.6 : 1,
        ),
      ),
      child: DemoText(
        text,
        style: TextStyle(
          color: muted
              ? AppColors.textSecondary.withValues(alpha: 0.45)
              : AppColors.textPrimary,
          fontSize: 11,
          fontWeight: active ? FontWeight.w800 : FontWeight.w600,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }

  Widget _matrixView(int activeEdge) {
    final active = activeEdge >= 0 ? _edges[activeEdge] : null;
    final rows = <Widget>[];
    rows.add(
      Row(
        children: [
          const SizedBox(width: 30),
          for (var j = 0; j < _n; j++)
            SizedBox(
              width: 42,
              child: Center(
                child: DemoText(
                  '$j',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
    for (var i = 0; i < _n; i++) {
      rows.add(
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              SizedBox(
                width: 30,
                child: DemoText(
                  '$i',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              for (var j = 0; j < _n; j++)
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: _chip(
                    i == j ? '0' : (_weight(i, j)?.toString() ?? '∞'),
                    active:
                        active != null &&
                        ((active.u == i && active.v == j) ||
                            (active.u == j && active.v == i)),
                    muted: i != j && _weight(i, j) == null,
                  ),
                ),
            ],
          ),
        ),
      );
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(children: rows),
    );
  }

  Widget _adjacencyView(int activeEdge) {
    final active = activeEdge >= 0 ? _edges[activeEdge] : null;
    return Column(
      children: [
        for (var u = 0; u < _n; u++)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 42,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: DemoText(
                      'adj[$u]',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _neighbors(u).isEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: DemoText(
                            '∅',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11,
                            ),
                          ),
                        )
                      : Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final (v, w) in _neighbors(u))
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      active != null &&
                                          ((active.u == u && active.v == v) ||
                                              (active.v == u && active.u == v))
                                      ? AppColors.primary.withValues(alpha: 0.2)
                                      : AppColors.surfaceHigh.withValues(
                                          alpha: 0.45,
                                        ),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color:
                                        active != null &&
                                            ((active.u == u && active.v == v) ||
                                                (active.v == u &&
                                                    active.u == v))
                                        ? AppColors.primary
                                        : AppColors.outline,
                                  ),
                                ),
                                child: DemoText(
                                  '→ $v (w=$w)',
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _edgeListView(int activeEdge) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < _edges.length; i++)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: i == activeEdge
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.surfaceHigh.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: i == activeEdge ? AppColors.primary : AppColors.outline,
                width: i == activeEdge ? 1.6 : 1,
              ),
            ),
            child: DemoText(
              '#$i (${_edges[i].u}, ${_edges[i].v}, w=${_edges[i].w})',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 11,
                fontWeight: i == activeEdge ? FontWeight.w800 : FontWeight.w600,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final activeEdge = frame.activeEdge;
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: '$i',
              border:
                  activeEdge >= 0 &&
                      (_edges[activeEdge].u == i || _edges[activeEdge].v == i)
                  ? AppColors.primary
                  : AppColors.outline,
              fill:
                  activeEdge >= 0 &&
                      (_edges[activeEdge].u == i || _edges[activeEdge].v == i)
                  ? AppColors.primary.withValues(alpha: 0.25)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (var i = 0; i < _edges.length; i++)
            LabEdge(
              from: _edges[i].u,
              to: _edges[i].v,
              label: '${_edges[i].w}',
              color: i == activeEdge ? AppColors.primary : AppColors.outline,
              width: i == activeEdge ? 2.6 : 1.4,
            ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.graph-structure', '图的存储结构'),
          children: [
            DemoCard(
              title: '选择存储方式',
              icon: Icons.storage_rounded,
              child: LabChoiceBar<GraphStoreMode>(
                value: _mode,
                options: const [
                  (GraphStoreMode.matrix, '邻接矩阵 AM'),
                  (GraphStoreMode.adjacency, '邻接表 AL'),
                  (GraphStoreMode.edgeList, '边列表 EL'),
                ],
                onChanged: _setMode,
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.visualization,
              icon: Icons.hub_outlined,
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
                    height: 200,
                  ),
                  const SizedBox(height: 12),
                  if (_mode == GraphStoreMode.matrix) _matrixView(activeEdge),
                  if (_mode == GraphStoreMode.adjacency)
                    _adjacencyView(activeEdge),
                  if (_mode == GraphStoreMode.edgeList)
                    _edgeListView(activeEdge),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('矩阵大小', '$_n × $_n = ${_n * _n}'),
                      ('边表条目', '${_edges.length * 2}（无向图双向保存）'),
                      ('平均度', (_edges.length * 2 / _n).toStringAsFixed(2)),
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
              title: S.aboutTitle(
                S.content('demo.name.graph-structure', '图的存储结构'),
              ),
              text: '图有三种常见存储方式：邻接矩阵用 V×V 数组表示边权，查边 O(1) 但空间 O(V²)；邻接表为每个顶点维护邻居链表，空间 O(V+E)；边列表仅保存边集，适合 Kruskal 等算法。',
            ),
          ],
        );
      },
    );
  }
}
