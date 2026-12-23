import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum SsspMode { dijkstra, bellmanFord }

class SsspFrame {
  const SsspFrame({
    required this.dist,
    required this.prev,
    required this.settled,
    required this.currentVertex,
    required this.activeEdge,
    required this.improved,
    required this.codeLine,
    required this.note,
  });

  final List<int?> dist;
  final List<int?> prev;
  final Set<int> settled;
  final int? currentVertex;
  final int? activeEdge;
  final bool improved;
  final int codeLine;
  final String note;
}

class _SsspEdge {
  const _SsspEdge(this.u, this.v, this.w);
  final int u;
  final int v;
  final int w;
}

/// 单源最短路径演示：Dijkstra 与 Bellman-Ford。
class SsspPage extends StatefulWidget {
  const SsspPage({super.key});

  @override
  State<SsspPage> createState() => _SsspPageState();
}

class _SsspPageState extends State<SsspPage> with AppAppearanceAware {
  static const int _n = 6;
  static const List<_SsspEdge> _edges = <_SsspEdge>[
    _SsspEdge(0, 1, 5),
    _SsspEdge(0, 2, 2),
    _SsspEdge(1, 3, 4),
    _SsspEdge(2, 1, 1),
    _SsspEdge(2, 3, 7),
    _SsspEdge(2, 4, 9),
    _SsspEdge(3, 4, 3),
    _SsspEdge(4, 5, 2),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.1, 0.48),
    Offset(0.32, 0.14),
    Offset(0.34, 0.78),
    Offset(0.6, 0.2),
    Offset(0.62, 0.72),
    Offset(0.9, 0.46),
  ];
  static const _pseudo = <String>[
    '// Dijkstra（边权非负）',
    'dist[s] = 0; 其余为 ∞',
    'repeat: 取未确定顶点中 dist 最小者 u，settled[u] = true',
    '  对 u 的每条出边 (u,v,w): 若 dist[u]+w < dist[v] 则松弛',
    '// Bellman-Ford（可处理负权）',
    'dist[s] = 0',
    'for pass = 1..V-1:',
    '  for edge (u,v,w): if dist[u]+w < dist[v]: dist[v] = dist[u]+w',
    '第 V 轮仍能松弛说明存在负权环',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('Dijkstra（堆优化）', 'O((V + E) log V)'),
      ComplexityEntry('Dijkstra（朴素）', 'O(V²)'),
      ComplexityEntry('Bellman-Ford', 'O(V · E)'),
      ComplexityEntry('空间', 'O(V + E)'),
      ComplexityEntry('适用', 'Dijkstra 需非负边权；Bellman-Ford 可有负权'),
    ],
    note: 'Dijkstra 每次贪心确定当前距离最小的未访问顶点，并松弛它的所有出边；要求边权非负。Bellman-Ford 对所有边做 V-1 轮松弛，可处理负权边，还能通过第 V 轮检测负权环。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  SsspMode _mode = SsspMode.dijkstra;
  late List<SsspFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  List<SsspFrame> _buildFrames() {
    return _mode == SsspMode.dijkstra ? _dijkstraFrames() : _bellmanFrames();
  }

  List<SsspFrame> _dijkstraFrames() {
    final dist = List<int?>.filled(_n, null);
    final prev = List<int?>.filled(_n, null);
    final settled = <int>{};
    final frames = <SsspFrame>[];
    dist[0] = 0;
    frames.add(
      SsspFrame(
        dist: List<int?>.of(dist),
        prev: List<int?>.of(prev),
        settled: const <int>{},
        currentVertex: null,
        activeEdge: null,
        improved: false,
        codeLine: 1,
        note: 'Dijkstra 从源点 0 开始：dist[0] = 0，其余顶点距离暂为 ∞。',
      ),
    );
    while (settled.length < _n) {
      int? u;
      for (var i = 0; i < _n; i++) {
        if (settled.contains(i) || dist[i] == null) continue;
        if (u == null || dist[i]! < dist[u]!) u = i;
      }
      if (u == null) break;
      settled.add(u);
      frames.add(
        SsspFrame(
          dist: List<int?>.of(dist),
          prev: List<int?>.of(prev),
          settled: Set<int>.of(settled),
          currentVertex: u,
          activeEdge: null,
          improved: false,
          codeLine: 2,
          note:
              '在所有未确定顶点中选择 dist 最小的顶点 $u（dist[$u] = ${dist[u]}），标记为已确定，接下来松弛它的出边。',
        ),
      );
      for (var i = 0; i < _edges.length; i++) {
        final e = _edges[i];
        if (e.u != u) continue;
        final nd = dist[u]! + e.w;
        final old = dist[e.v];
        final improved = old == null || nd < old;
        if (improved) {
          dist[e.v] = nd;
          prev[e.v] = u;
        }
        frames.add(
          SsspFrame(
            dist: List<int?>.of(dist),
            prev: List<int?>.of(prev),
            settled: Set<int>.of(settled),
            currentVertex: u,
            activeEdge: i,
            improved: improved,
            codeLine: 3,
            note: improved
                ? '松弛边 $u → ${e.v}（权 ${e.w}）：dist[$u] + ${e.w} = $nd，比原来的 ${old ?? '∞'} 更小，更新 dist[${e.v}] = $nd，prev[${e.v}] = $u。'
                : '检查边 $u → ${e.v}（权 ${e.w}）：dist[$u] + ${e.w} = $nd，没有让 dist[${e.v}] = $old 更小，不更新。',
          ),
        );
      }
    }
    frames.add(
      SsspFrame(
        dist: List<int?>.of(dist),
        prev: List<int?>.of(prev),
        settled: Set<int>.of(settled),
        currentVertex: null,
        activeEdge: null,
        improved: false,
        codeLine: 2,
        note:
            'Dijkstra 完成：从源点 0 到各顶点的最短距离为 ${List<String>.generate(_n, (i) => '$i:${dist[i] ?? '∞'}').join(', ')}。',
      ),
    );
    return frames;
  }

  List<SsspFrame> _bellmanFrames() {
    final dist = List<int?>.filled(_n, null);
    final prev = List<int?>.filled(_n, null);
    final frames = <SsspFrame>[];
    dist[0] = 0;
    frames.add(
      SsspFrame(
        dist: List<int?>.of(dist),
        prev: List<int?>.of(prev),
        settled: const <int>{},
        currentVertex: null,
        activeEdge: null,
        improved: false,
        codeLine: 5,
        note:
            'Bellman-Ford 初始化：dist[0] = 0，其余为 ∞；接下来对所有边做最多 V-1 = ${_n - 1} 轮松弛。',
      ),
    );
    for (var pass = 1; pass <= _n - 1; pass++) {
      var changed = false;
      for (var i = 0; i < _edges.length; i++) {
        final e = _edges[i];
        if (dist[e.u] == null) continue;
        final nd = dist[e.u]! + e.w;
        final improved = dist[e.v] == null || nd < dist[e.v]!;
        if (!improved) continue;
        final old = dist[e.v];
        dist[e.v] = nd;
        prev[e.v] = e.u;
        changed = true;
        frames.add(
          SsspFrame(
            dist: List<int?>.of(dist),
            prev: List<int?>.of(prev),
            settled: const <int>{},
            currentVertex: e.u,
            activeEdge: i,
            improved: true,
            codeLine: 7,
            note:
                '第 $pass 轮松弛边 ${e.u} → ${e.v}（权 ${e.w}）：dist[${e.v}] 从 ${old ?? '∞'} 更新为 $nd（prev[${e.v}] = ${e.u}）。',
          ),
        );
      }
      if (!changed) {
        frames.add(
          SsspFrame(
            dist: List<int?>.of(dist),
            prev: List<int?>.of(prev),
            settled: const <int>{},
            currentVertex: null,
            activeEdge: null,
            improved: false,
            codeLine: 7,
            note: '第 $pass 轮没有任何边可松弛，提前结束：所有最短距离已收敛。',
          ),
        );
        break;
      }
    }
    frames.add(
      SsspFrame(
        dist: List<int?>.of(dist),
        prev: List<int?>.of(prev),
        settled: const <int>{},
        currentVertex: null,
        activeEdge: null,
        improved: false,
        codeLine: 8,
        note:
            'Bellman-Ford 完成：从源点 0 到各顶点的最短距离为 ${List<String>.generate(_n, (i) => '$i:${dist[i] ?? '∞'}').join(', ')}。',
      ),
    );
    return frames;
  }

  void _setMode(SsspMode mode) {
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
        final activeEdge = frame.activeEdge;
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: '$i',
              border: frame.currentVertex == i
                  ? AppColors.primary
                  : frame.settled.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: frame.currentVertex == i
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : frame.settled.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (var i = 0; i < _edges.length; i++)
            LabEdge(
              from: _edges[i].u,
              to: _edges[i].v,
              directed: true,
              label: '${_edges[i].w}',
              color: i == activeEdge
                  ? (frame.improved ? AppColors.primary : AppColors.error)
                  : AppColors.outline,
              width: i == activeEdge ? 2.6 : 1.4,
              dashed: i == activeEdge && !frame.improved,
            ),
        ];
        final activeVertices = <int>{
          if (frame.currentVertex != null) frame.currentVertex!,
          if (activeEdge != null) _edges[activeEdge].v,
        };
        return DemoPageScaffold(
          title: S.content('demo.name.sssp', '单源最短路径'),
          children: [
            DemoCard(
              title: '选择算法',
              icon: Icons.touch_app_rounded,
              child: LabChoiceBar<SsspMode>(
                value: _mode,
                options: const [
                  (SsspMode.dijkstra, 'Dijkstra（非负边权）'),
                  (SsspMode.bellmanFord, 'Bellman-Ford（可有负权）'),
                ],
                onChanged: _setMode,
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.visualization,
              icon: Icons.route_rounded,
              trailing: DemoText(
                '源点 s = 0',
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
                    nodeRadius: 17,
                  ),
                  const SizedBox(height: 10),
                  LabDataStrip(
                    values: frame.dist
                        .map((e) => e == null ? '∞' : '$e')
                        .toList(),
                    labels: List<String>.generate(_n, (i) => 'dist[$i]'),
                    active: activeVertices,
                    done: frame.settled,
                    cellWidth: 62,
                    cellHeight: 40,
                  ),
                  const SizedBox(height: 8),
                  LabDataStrip(
                    values: frame.prev
                        .map((e) => e == null ? '—' : '$e')
                        .toList(),
                    labels: List<String>.generate(_n, (i) => 'prev[$i]'),
                    cellWidth: 62,
                    cellHeight: 32,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.tertiary, '已确定最短路顶点'),
                      (AppColors.primary, '当前顶点 / 成功松弛的边'),
                      (AppColors.error, '未产生更短距离的边'),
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
              title: S.aboutTitle(S.content('demo.name.sssp', '单源最短路径')),
              text: '单源最短路径（SSSP）求源点到所有其他顶点的最短距离。Dijkstra 适用于非负边权，基于贪心 + 优先队列；Bellman-Ford 通过对所有边反复松弛，支持负权边并能检测负权环。',
            ),
          ],
        );
      },
    );
  }
}
