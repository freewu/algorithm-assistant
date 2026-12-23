import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum TraversalMode { bfs, dfs }

class GraphTraversalFrame {
  const GraphTraversalFrame({
    required this.visited,
    required this.queueOrStack,
    required this.order,
    required this.current,
    required this.activeFrom,
    required this.activeTo,
    required this.codeLine,
    required this.note,
  });

  final Set<int> visited;
  final List<int> queueOrStack;
  final List<int> order;
  final int? current;
  final int? activeFrom;
  final int? activeTo;
  final int codeLine;
  final String note;
}

/// 图遍历演示：BFS（队列）与 DFS（栈 / 递归），展示访问顺序与遍历树边。
class GraphTraversalPage extends StatefulWidget {
  const GraphTraversalPage({super.key});

  @override
  State<GraphTraversalPage> createState() => _GraphTraversalPageState();
}

class _GraphTraversalPageState extends State<GraphTraversalPage>
    with AppAppearanceAware {
  static const int _n = 6;
  static const List<(int, int)> _edges = <(int, int)>[
    (0, 1),
    (0, 2),
    (1, 2),
    (1, 3),
    (2, 4),
    (3, 4),
    (3, 5),
    (4, 5),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.1, 0.5),
    Offset(0.3, 0.18),
    Offset(0.32, 0.82),
    Offset(0.58, 0.22),
    Offset(0.6, 0.78),
    Offset(0.88, 0.48),
  ];
  static const _pseudo = <String>[
    '// BFS',
    'visited = {s}; queue = [s]',
    'while queue 非空:',
    '  u = queue.dequeue()',
    '  for v in adj[u]:',
    '    if v not in visited:',
    '      visited.add(v); queue.enqueue(v)',
    '// DFS（递归）',
    'dfs(u):',
    '  标记 u 已访问',
    '  for v in adj[u]:',
    '    if v not visited: dfs(v)',
    '  回溯',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('BFS 时间', 'O(V + E)'),
      ComplexityEntry('DFS 时间', 'O(V + E)'),
      ComplexityEntry('空间（队列/栈）', 'O(V)'),
      ComplexityEntry('BFS 性质', '按层扩展，可得无权图最短路'),
      ComplexityEntry('DFS 性质', '沿路深入，适合连通性 / 拓扑 / 环检测'),
    ],
    note: 'BFS 使用队列按层扩展，第一次到达顶点时经过的边数最少；DFS 使用栈（或递归）尽可能深入，再回溯探索其他分支。两者访问每个顶点与每条边一次，复杂度均为 O(V + E)。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  TraversalMode _mode = TraversalMode.bfs;
  late List<GraphTraversalFrame> _frames;

  List<int> _adj(int u) {
    final out = <int>[];
    for (final (a, b) in _edges) {
      if (a == u) out.add(b);
      if (b == u) out.add(a);
    }
    out.sort();
    return out;
  }

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  List<GraphTraversalFrame> _buildFrames() {
    return _mode == TraversalMode.bfs ? _bfsFrames() : _dfsFrames();
  }

  List<GraphTraversalFrame> _bfsFrames() {
    final visited = <int>{0};
    final queue = <int>[0];
    final order = <int>[0];
    final frames = <GraphTraversalFrame>[
      const GraphTraversalFrame(
        visited: <int>{0},
        queueOrStack: <int>[0],
        order: <int>[0],
        current: 0,
        activeFrom: null,
        activeTo: null,
        codeLine: 1,
        note: 'BFS 初始化：起点 0 已访问并入队，队列为 [0]。',
      ),
    ];
    while (queue.isNotEmpty) {
      final u = queue.removeAt(0);
      frames.add(
        GraphTraversalFrame(
          visited: Set<int>.of(visited),
          queueOrStack: List<int>.of(queue),
          order: List<int>.of(order),
          current: u,
          activeFrom: null,
          activeTo: null,
          codeLine: 3,
          note: '队首顶点 $u 出队；接下来检查它的所有邻接点 ${_adj(u).join(', ')}。',
        ),
      );
      for (final v in _adj(u)) {
        if (visited.contains(v)) continue;
        visited.add(v);
        queue.add(v);
        order.add(v);
        frames.add(
          GraphTraversalFrame(
            visited: Set<int>.of(visited),
            queueOrStack: List<int>.of(queue),
            order: List<int>.of(order),
            current: u,
            activeFrom: u,
            activeTo: v,
            codeLine: 6,
            note: '从 $u 沿边发现未访问的顶点 $v：标记访问并加入队尾，队列变为 [${queue.join(', ')}]。',
          ),
        );
      }
    }
    frames.add(
      GraphTraversalFrame(
        visited: Set<int>.of(visited),
        queueOrStack: const <int>[],
        order: List<int>.of(order),
        current: null,
        activeFrom: null,
        activeTo: null,
        codeLine: 2,
        note: '队列为空，BFS 结束。按层访问顺序：${order.join(' → ')}。',
      ),
    );
    return frames;
  }

  List<GraphTraversalFrame> _dfsFrames() {
    final visited = <int>{0};
    final stack = <int>[0];
    final order = <int>[0];
    final frames = <GraphTraversalFrame>[
      const GraphTraversalFrame(
        visited: <int>{0},
        queueOrStack: <int>[0],
        order: <int>[0],
        current: 0,
        activeFrom: null,
        activeTo: null,
        codeLine: 9,
        note: 'DFS 从起点 0 开始：标记 0 已访问并压栈。',
      ),
    ];
    void dfs(int u) {
      for (final v in _adj(u)) {
        if (visited.contains(v)) continue;
        visited.add(v);
        order.add(v);
        stack.add(v);
        frames.add(
          GraphTraversalFrame(
            visited: Set<int>.of(visited),
            queueOrStack: List<int>.of(stack),
            order: List<int>.of(order),
            current: v,
            activeFrom: u,
            activeTo: v,
            codeLine: 11,
            note: '从 $u 沿边发现未访问的顶点 $v：标记访问、入栈并继续从 $v 深入。',
          ),
        );
        dfs(v);
        stack.removeLast();
        frames.add(
          GraphTraversalFrame(
            visited: Set<int>.of(visited),
            queueOrStack: List<int>.of(stack),
            order: List<int>.of(order),
            current: stack.isEmpty ? null : stack.last,
            activeFrom: u,
            activeTo: v,
            codeLine: 12,
            note:
                '顶点 $v 的邻接点已全部探索完毕，回溯到 ${stack.isEmpty ? '空栈' : '顶点 ${stack.last}'}。',
          ),
        );
      }
    }

    dfs(0);
    frames.add(
      GraphTraversalFrame(
        visited: Set<int>.of(visited),
        queueOrStack: List<int>.of(stack),
        order: List<int>.of(order),
        current: null,
        activeFrom: null,
        activeTo: null,
        codeLine: 12,
        note: 'DFS 结束。深度优先访问顺序：${order.join(' → ')}。',
      ),
    );
    return frames;
  }

  void _setMode(TraversalMode mode) {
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
              border: frame.current == i
                  ? AppColors.primary
                  : frame.visited.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: frame.current == i
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : frame.visited.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[
          for (final (a, b) in _edges)
            LabEdge(
              from: a,
              to: b,
              color:
                  frame.activeFrom != null &&
                      ((frame.activeFrom == a && frame.activeTo == b) ||
                          (frame.activeFrom == b && frame.activeTo == a))
                  ? AppColors.primary
                  : AppColors.outline,
              width:
                  frame.activeFrom != null &&
                      ((frame.activeFrom == a && frame.activeTo == b) ||
                          (frame.activeFrom == b && frame.activeTo == a))
                  ? 2.6
                  : 1.4,
            ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.graph-traversal', '图遍历'),
          children: [
            DemoCard(
              title: '选择遍历方式',
              icon: Icons.touch_app_rounded,
              child: LabChoiceBar<TraversalMode>(
                value: _mode,
                options: const [
                  (TraversalMode.bfs, 'BFS 广度优先（队列）'),
                  (TraversalMode.dfs, 'DFS 深度优先（栈 / 递归）'),
                ],
                onChanged: _setMode,
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.visualization,
              icon: Icons.explore_outlined,
              trailing: DemoText(
                '起点 s = 0',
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
                    height: 240,
                    nodeRadius: 17,
                  ),
                  const SizedBox(height: 10),
                  DemoText(
                    _mode == TraversalMode.bfs ? '队列（队首在左）' : '递归栈（栈顶在右）',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (frame.queueOrStack.isEmpty)
                    DemoText(
                      _mode == TraversalMode.bfs ? '队列为空' : '栈为空',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                      ),
                    )
                  else
                    LabDataStrip(
                      values: frame.queueOrStack.map((e) => '$e').toList(),
                      labels: List<String>.generate(
                        frame.queueOrStack.length,
                        (i) => _mode == TraversalMode.bfs
                            ? (i == 0
                                  ? 'front'
                                  : i == frame.queueOrStack.length - 1
                                  ? 'rear'
                                  : '')
                            : (i == frame.queueOrStack.length - 1 ? 'top' : ''),
                      ),
                      cellWidth: 44,
                      cellHeight: 34,
                    ),
                  const SizedBox(height: 10),
                  DemoText(
                    '访问顺序',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LabDataStrip(
                    values: frame.order.map((e) => '$e').toList(),
                    labels: List<String>.generate(
                      frame.order.length,
                      (i) => '${i + 1}',
                    ),
                    done: frame.order.length > 1
                        ? {for (var i = 0; i < frame.order.length - 1; i++) i}
                        : const <int>{},
                    selected: frame.order.isEmpty
                        ? const <int>{}
                        : <int>{frame.order.length - 1},
                    cellWidth: 42,
                    cellHeight: 34,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前顶点 / 正在经过的边'),
                      (AppColors.tertiary, '已访问顶点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('已访问', '${frame.visited.length} / $_n'),
                      (
                        '当前顶点',
                        frame.current == null ? '—' : '${frame.current}',
                      ),
                      (
                        _mode == TraversalMode.bfs ? '队列长度' : '栈深度',
                        '${frame.queueOrStack.length}',
                      ),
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
                S.content('demo.name.graph-traversal', '图遍历'),
              ),
              text: 'BFS 从起点按距离层次逐层扩展，队列保证先发现先访问，可用于无权图最短路与连通分量；DFS 沿一条路走到底再回溯，适合环检测、拓扑排序、割点与连通性分析。',
            ),
          ],
        );
      },
    );
  }
}
