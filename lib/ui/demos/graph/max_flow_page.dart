import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class MaxFlowFrame {
  const MaxFlowFrame({
    required this.flows,
    required this.pathEdges,
    required this.pathVertices,
    required this.bottleneck,
    required this.totalFlow,
    required this.codeLine,
    required this.note,
  });

  final List<int> flows;
  final Set<int> pathEdges;
  final List<int> pathVertices;
  final int bottleneck;
  final int totalFlow;
  final int codeLine;
  final String note;
}

class _FlowEdge {
  const _FlowEdge(this.u, this.v, this.cap);
  final int u;
  final int v;
  final int cap;
}

/// 最大流演示：Edmonds-Karp（BFS 寻找最短增广路）。
class MaxFlowPage extends StatefulWidget {
  const MaxFlowPage({super.key});

  @override
  State<MaxFlowPage> createState() => _MaxFlowPageState();
}

class _MaxFlowPageState extends State<MaxFlowPage> with AppAppearanceAware {
  static const int _n = 6;
  static const _edges = <_FlowEdge>[
    _FlowEdge(0, 1, 10),
    _FlowEdge(0, 2, 8),
    _FlowEdge(1, 2, 4),
    _FlowEdge(1, 3, 9),
    _FlowEdge(2, 3, 7),
    _FlowEdge(2, 4, 5),
    _FlowEdge(3, 5, 8),
    _FlowEdge(4, 5, 7),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.1, 0.5),
    Offset(0.3, 0.16),
    Offset(0.32, 0.84),
    Offset(0.6, 0.2),
    Offset(0.62, 0.8),
    Offset(0.9, 0.5),
  ];
  static const _pseudo = <String>[
    'flow[e] = 0 for all edges',
    'while 残量网络中仍存在 s → t 的增广路径 P:',
    '  bottleneck = min residual(e) for e in P',
    '  沿 P 正向边 flow += bottleneck；反向边 flow -= bottleneck',
    '  totalFlow += bottleneck',
    'return totalFlow',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('Edmonds-Karp', 'O(V · E²)'),
      ComplexityEntry('Ford-Fulkerson（整数容量）', 'O(E · maxFlow)'),
      ComplexityEntry('空间', 'O(V + E)'),
      ComplexityEntry('核心定理', '最大流 = 最小割'),
    ],
    note: '最大流问题求从源点 s 到汇点 t 能输送的最大流量，每条边受容量限制且中间节点流量守恒。Edmonds-Karp 每次用 BFS 找到边数最少的增广路并沿路推流，是 Ford-Fulkerson 的多项式时间实现。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late List<MaxFlowFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  List<MaxFlowFrame> _buildFrames() {
    final flows = List<int>.filled(_edges.length, 0);
    final frames = <MaxFlowFrame>[
      MaxFlowFrame(
        flows: List<int>.of(flows),
        pathEdges: const <int>{},
        pathVertices: const <int>[],
        bottleneck: 0,
        totalFlow: 0,
        codeLine: 0,
        note: '初始所有边的流量都为 0，残量网络就是原图；源点 s = 0，汇点 t = 5。',
      ),
    ];
    var totalFlow = 0;
    var augmentations = 0;
    var guard = 0;
    while (guard++ < 20) {
      final prevNode = List<int?>.filled(_n, null);
      final prevEdge = List<int?>.filled(_n, null);
      final forward = List<bool>.filled(_n, true);
      final visited = List<bool>.filled(_n, false);
      final queue = <int>[0];
      visited[0] = true;
      while (queue.isNotEmpty && !visited[_n - 1]) {
        final u = queue.removeAt(0);
        for (var i = 0; i < _edges.length; i++) {
          final e = _edges[i];
          if (e.u == u && !visited[e.v] && e.cap - flows[i] > 0) {
            visited[e.v] = true;
            prevNode[e.v] = u;
            prevEdge[e.v] = i;
            forward[e.v] = true;
            queue.add(e.v);
          } else if (e.v == u && !visited[e.u] && flows[i] > 0) {
            visited[e.u] = true;
            prevNode[e.u] = u;
            prevEdge[e.u] = i;
            forward[e.u] = false;
            queue.add(e.u);
          }
        }
      }
      if (!visited[_n - 1]) break;
      // 回溯增广路。
      final pathEdges = <int>[];
      final pathVertices = <int>[_n - 1];
      var bottleneck = 1 << 30;
      var cur = _n - 1;
      while (cur != 0) {
        final edgeIdx = prevEdge[cur]!;
        final e = _edges[edgeIdx];
        if (forward[cur]) {
          bottleneck = bottleneck < (e.cap - flows[edgeIdx])
              ? bottleneck
              : e.cap - flows[edgeIdx];
        } else {
          bottleneck = bottleneck < flows[edgeIdx]
              ? bottleneck
              : flows[edgeIdx];
        }
        pathEdges.add(edgeIdx);
        cur = prevNode[cur]!;
        pathVertices.add(cur);
      }
      final pathV = pathVertices.reversed.toList();
      final pathE = pathEdges.reversed.toList();
      frames.add(
        MaxFlowFrame(
          flows: List<int>.of(flows),
          pathEdges: pathE.toSet(),
          pathVertices: pathV,
          bottleneck: bottleneck,
          totalFlow: totalFlow,
          codeLine: 2,
          note: 'BFS 找到增广路 ${pathV.join(' → ')}：路径上最小残余容量（瓶颈）为 $bottleneck。',
        ),
      );
      for (final idx in pathE) {
        final e = _edges[idx];
        // 根据路径方向判断正向还是反向。
        final fromIndex = pathV.indexOf(e.u);
        final toIndex = pathV.indexOf(e.v);
        final isForward = fromIndex >= 0 && toIndex == fromIndex + 1;
        if (isForward) {
          flows[idx] += bottleneck;
        } else {
          flows[idx] -= bottleneck;
        }
      }
      totalFlow += bottleneck;
      augmentations++;
      frames.add(
        MaxFlowFrame(
          flows: List<int>.of(flows),
          pathEdges: pathE.toSet(),
          pathVertices: pathV,
          bottleneck: bottleneck,
          totalFlow: totalFlow,
          codeLine: 4,
          note:
              '沿增广路 ${pathV.join(' → ')} 推送流量 $bottleneck：路径边流量已更新，当前总流量 = $totalFlow。',
        ),
      );
    }
    frames.add(
      MaxFlowFrame(
        flows: List<int>.of(flows),
        pathEdges: const <int>{},
        pathVertices: const <int>[],
        bottleneck: 0,
        totalFlow: totalFlow,
        codeLine: 5,
        note:
            '残量网络中已找不到 s → t 的增广路（共增广 $augmentations 次）。算法结束：最大流 = $totalFlow，也等于最小割容量。',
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
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: i == 0
                  ? 's'
                  : i == _n - 1
                  ? 't'
                  : '$i',
              border: frame.pathVertices.contains(i)
                  ? AppColors.primary
                  : AppColors.outline,
              fill: frame.pathVertices.contains(i)
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (var i = 0; i < _edges.length; i++)
            LabEdge(
              from: _edges[i].u,
              to: _edges[i].v,
              directed: true,
              label: '${frame.flows[i]}/${_edges[i].cap}',
              color: frame.pathEdges.contains(i)
                  ? AppColors.primary
                  : frame.flows[i] > 0
                  ? AppColors.tertiary
                  : AppColors.outline,
              width: frame.pathEdges.contains(i)
                  ? 3
                  : frame.flows[i] > 0
                  ? 2
                  : 1.4,
            ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.max-flow', '最大流'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.water_drop_outlined,
              trailing: DemoText(
                'Edmonds-Karp',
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
                    height: 300,
                    nodeRadius: 17,
                  ),
                  const SizedBox(height: 10),
                  if (frame.pathVertices.isNotEmpty)
                    DemoNoteBox(
                      text:
                          '当前增广路：${frame.pathVertices.join(' → ')}   瓶颈容量：${frame.bottleneck}',
                    ),
                  if (frame.pathVertices.isNotEmpty) const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '本次增广路径'),
                      (AppColors.tertiary, '已有流量的边'),
                      (AppColors.textSecondary, '边标签为 流量/容量'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('当前总流量', '${frame.totalFlow}'),
                      (
                        '增广路瓶颈',
                        frame.bottleneck > 0 ? '${frame.bottleneck}' : '—',
                      ),
                      ('路径边数', '${frame.pathEdges.length}'),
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
              title: S.aboutTitle(S.content('demo.name.max-flow', '最大流')),
              text: '网络流把有向带权图看作管道网络：边权为容量，要求从源点 s 到汇点 t 输送最大流量且每个中间点流入等于流出。Edmonds-Karp 用 BFS 在残量图上反复找增广路，直至不存在 s→t 路径。',
            ),
          ],
        );
      },
    );
  }
}
