import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/frame_demo_view.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum AdvancedGraphMode {
  topologicalSort(
    'topological-sort',
    '拓扑排序',
    'Topological Sort',
    'Kahn 算法不断取出入度为 0 的顶点',
  ),
  bipartiteTest(
    'bipartiteness-test',
    '二分图判定',
    'Bipartiteness Test',
    'BFS 二染色判断是否存在奇环',
  ),
  floydWarshall(
    'floyd-warshall',
    'Floyd-Warshall 全源最短路',
    'Floyd-Warshall Algorithm',
    '动态规划枚举中间顶点求任意两点间最短路',
  ),
  stronglyConnectedComponents(
    'tarjan-scc',
    '强连通分量',
    'Tarjan Strongly Connected Components',
    'DFS 栈与 low 值找出有向图的所有强连通分量',
  ),
  bridgesAndArticulation(
    'bridges-articulation-points',
    '桥与割点',
    'Bridges and Articulation Points',
    '利用 low 值找出删除后使图不连通的边和点',
  ),
  lowestCommonAncestor(
    'lowest-common-ancestor',
    '最近公共祖先',
    'Lowest Common Ancestor',
    '逐层向上移动深度较大的节点直到两者相遇',
  ),
  pageRank('page-rank', 'PageRank', 'PageRank', '按入链数量与来源权重迭代更新网页排名');

  const AdvancedGraphMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class AdvancedGraphFrame {
  const AdvancedGraphFrame({
    required this.codeLine,
    required this.note,
    required this.result,
    this.positions = const [],
    this.nodes = const [],
    this.edges = const [],
    this.values = const [],
    this.labels,
    this.active = const {},
    this.selected = const {},
    this.done = const {},
    this.matrix,
    this.matrixLabels,
    this.activeRow,
    this.activeCol,
    this.activeCell,
    this.treeHighlighted = const {},
    this.treeActive = const {},
    this.treeBadges = const {},
    this.extra = const [],
  });

  final int codeLine;
  final String note;
  final String result;
  final List<Offset> positions;
  final List<LabNode> nodes;
  final List<LabEdge> edges;
  final List<String> values;
  final List<String>? labels;
  final Set<int> active;
  final Set<int> selected;
  final Set<int> done;
  final List<List<String>>? matrix;
  final List<String>? matrixLabels;
  final int? activeRow;
  final int? activeCol;
  final int? activeCell;
  final Set<int> treeHighlighted;
  final Set<int> treeActive;
  final Map<int, String> treeBadges;
  final List<(String, String)> extra;
}

/// 进阶图论：拓扑排序、二分图、Floyd-Warshall、Tarjan SCC、桥与割点、LCA、PageRank。
class AdvancedGraphPage extends StatefulWidget {
  const AdvancedGraphPage({super.key, required this.initialMode});

  final AdvancedGraphMode initialMode;

  @override
  State<AdvancedGraphPage> createState() => _AdvancedGraphPageState();
}

class _AdvancedGraphPageState extends State<AdvancedGraphPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late AdvancedGraphMode _mode;
  late List<AdvancedGraphFrame> _frames;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
    _rebuild();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _rebuild() {
    _frames = _buildFrames(_mode);
    _player.load(_frames.length);
  }

  List<AdvancedGraphFrame> _buildFrames(AdvancedGraphMode mode) {
    switch (mode) {
      case AdvancedGraphMode.topologicalSort:
        return _topologicalFrames();
      case AdvancedGraphMode.bipartiteTest:
        return _bipartiteFrames();
      case AdvancedGraphMode.floydWarshall:
        return _floydFrames();
      case AdvancedGraphMode.stronglyConnectedComponents:
        return _sccFrames();
      case AdvancedGraphMode.bridgesAndArticulation:
        return _bridgeFrames();
      case AdvancedGraphMode.lowestCommonAncestor:
        return _lcaFrames();
      case AdvancedGraphMode.pageRank:
        return _pageRankFrames();
    }
  }

  List<Offset> _circle(int n, {double yScale = 0.86}) {
    final result = <Offset>[];
    for (var i = 0; i < n; i++) {
      final angle = -math.pi / 2 + 2 * math.pi * i / n;
      result.add(
        Offset(
          0.5 + 0.38 * math.cos(angle),
          0.5 + 0.38 * yScale * math.sin(angle),
        ),
      );
    }
    return result;
  }

  List<AdvancedGraphFrame> _topologicalFrames() {
    const n = 6;
    final edges = <(int, int)>[
      (0, 1),
      (0, 2),
      (1, 3),
      (2, 3),
      (3, 4),
      (2, 5),
      (4, 5),
    ];
    final indeg = List<int>.filled(n, 0);
    final adj = List<List<int>>.generate(n, (_) => []);
    for (final e in edges) {
      adj[e.$1].add(e.$2);
      indeg[e.$2]++;
    }
    final positions = _circle(n);
    final queue = <int>[];
    for (var i = 0; i < n; i++) {
      if (indeg[i] == 0) queue.add(i);
    }
    final order = <int>[];
    final frames = <AdvancedGraphFrame>[];

    AdvancedGraphFrame frame({
      required int line,
      required String note,
      Set<int> activeSet = const {},
      Set<int> doneSet = const {},
      int? activeEdgeFrom,
    }) {
      return AdvancedGraphFrame(
        codeLine: line,
        note: note,
        result:
            '拓扑序：${order.isEmpty ? '（空）' : order.map((v) => 'v$v').join(' → ')}',
        positions: positions,
        nodes: [
          for (var i = 0; i < n; i++)
            LabNode(
              label: 'v$i',
              border: activeSet.contains(i)
                  ? AppColors.primary
                  : doneSet.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: activeSet.contains(i)
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : doneSet.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.16)
                  : AppColors.surfaceHigh,
            ),
        ],
        edges: [
          for (final e in edges)
            LabEdge(
              from: e.$1,
              to: e.$2,
              directed: true,
              color: activeEdgeFrom == e.$1
                  ? AppColors.primary
                  : doneSet.contains(e.$1)
                  ? AppColors.tertiary.withValues(alpha: 0.6)
                  : AppColors.outline,
              width: activeEdgeFrom == e.$1 ? 2.2 : 1.4,
            ),
        ],
        values: order.map((v) => 'v$v').toList(),
        labels: order.isEmpty
            ? null
            : List<String>.generate(order.length, (i) => '#${i + 1}'),
        done: {for (var i = 0; i < order.length; i++) i},
        extra: [
          ('队列', queue.isEmpty ? '空' : queue.map((v) => 'v$v').join(' → ')),
          ('入度', List<String>.generate(n, (i) => 'v$i:${indeg[i]}').join('  ')),
        ],
      );
    }

    frames.add(frame(line: 0, note: '统计每个顶点的入度，把所有入度为 0 的顶点加入队列。'));
    while (queue.isNotEmpty) {
      final u = queue.removeAt(0);
      order.add(u);
      frames.add(
        frame(
          line: 1,
          note: '取出队首 v$u 加入拓扑序，并准备删除它的所有出边。',
          activeSet: {u},
          doneSet: {for (var i = 0; i < order.length - 1; i++) order[i]},
          activeEdgeFrom: u,
        ),
      );
      for (final v in adj[u]) {
        indeg[v]--;
        if (indeg[v] == 0) queue.add(v);
        frames.add(
          frame(
            line: 2,
            note:
                '删除边 v$u → v$v，v$v 的入度变为 ${indeg[v]}${indeg[v] == 0 ? '，加入队列。' : '。'}',
            activeSet: {v},
            doneSet: {for (var i = 0; i < order.length; i++) order[i]},
            activeEdgeFrom: u,
          ),
        );
      }
    }
    frames.add(
      frame(
        line: 3,
        note: order.length == n
            ? '所有顶点都已输出，且输出顺序满足每条有向边都从前指向后，拓扑排序完成。'
            : '图中存在环，无法完成拓扑排序。',
        doneSet: {for (var i = 0; i < n; i++) i},
      ),
    );
    return frames;
  }

  List<AdvancedGraphFrame> _bipartiteFrames() {
    const n = 6;
    final edges = <(int, int)>[
      (0, 1),
      (1, 2),
      (2, 3),
      (3, 4),
      (4, 5),
      (5, 0),
      (0, 3),
    ];
    final adj = List<List<int>>.generate(n, (_) => []);
    for (final e in edges) {
      adj[e.$1].add(e.$2);
      adj[e.$2].add(e.$1);
    }
    final positions = _circle(n);
    final color = List<int>.filled(n, -1);
    final queue = <int>[0];
    color[0] = 0;
    final frames = <AdvancedGraphFrame>[];
    var conflict = false;

    List<LabNode> nodes() => [
      for (var i = 0; i < n; i++)
        LabNode(
          label: 'v$i',
          badge: color[i] < 0 ? null : '${color[i] + 1}',
          border: color[i] == 0
              ? AppColors.primary
              : color[i] == 1
              ? AppColors.tertiary
              : AppColors.outline,
          fill: color[i] == 0
              ? AppColors.primary.withValues(alpha: 0.18)
              : color[i] == 1
              ? AppColors.tertiary.withValues(alpha: 0.18)
              : AppColors.surfaceHigh,
        ),
    ];

    List<LabEdge> edgesView({int? activeFrom, int? activeTo}) => [
      for (final e in edges)
        LabEdge(
          from: e.$1,
          to: e.$2,
          color:
              (e.$1 == activeFrom && e.$2 == activeTo) ||
                  (e.$2 == activeFrom && e.$1 == activeTo)
              ? AppColors.orange
              : AppColors.outline,
          width:
              (e.$1 == activeFrom && e.$2 == activeTo) ||
                  (e.$2 == activeFrom && e.$1 == activeTo)
              ? 2.2
              : 1.4,
        ),
    ];

    frames.add(
      AdvancedGraphFrame(
        codeLine: 0,
        note: '对每个未染色顶点做 BFS 二染色：相邻顶点必须染成相反颜色。',
        result: '染色数：0 / $n',
        positions: positions,
        nodes: nodes(),
        edges: edgesView(),
        values: List<String>.generate(
          n,
          (i) => color[i] < 0 ? '未染' : '${color[i] + 1}',
        ),
        labels: List<String>.generate(n, (i) => 'v$i'),
      ),
    );

    while (queue.isNotEmpty) {
      final u = queue.removeAt(0);
      frames.add(
        AdvancedGraphFrame(
          codeLine: 1,
          note: '取出队首 v$u，它已染成颜色 ${color[u] + 1}，检查它的所有邻居。',
          result: conflict ? '二分图：否' : '二分图：是（进行中）',
          positions: positions,
          nodes: nodes(),
          edges: edgesView(activeFrom: u),
          values: List<String>.generate(
            n,
            (i) => color[i] < 0 ? '未染' : '${color[i] + 1}',
          ),
          labels: List<String>.generate(n, (i) => 'v$i'),
          active: {u},
          extra: [
            ('队列', queue.isEmpty ? '空' : queue.map((v) => 'v$v').join(' → ')),
          ],
        ),
      );
      for (final v in adj[u]) {
        if (color[v] < 0) {
          color[v] = 1 - color[u];
          queue.add(v);
          frames.add(
            AdvancedGraphFrame(
              codeLine: 2,
              note: 'v$v 尚未染色，染成与 v$u 相反的颜色 ${color[v] + 1} 并入队。',
              result: '二分图：是（进行中）',
              positions: positions,
              nodes: nodes(),
              edges: edgesView(activeFrom: u, activeTo: v),
              values: List<String>.generate(
                n,
                (i) => color[i] < 0 ? '未染' : '${color[i] + 1}',
              ),
              labels: List<String>.generate(n, (i) => 'v$i'),
              active: {v},
              extra: [
                (
                  '队列',
                  queue.isEmpty ? '空' : queue.map((v) => 'v$v').join(' → '),
                ),
              ],
            ),
          );
        } else if (color[v] == color[u]) {
          conflict = true;
          frames.add(
            AdvancedGraphFrame(
              codeLine: 3,
              note: '边 v$u — v$v 两端颜色相同，说明图中存在奇环，不是二分图。',
              result: '二分图：否',
              positions: positions,
              nodes: nodes(),
              edges: edgesView(activeFrom: u, activeTo: v),
              values: List<String>.generate(
                n,
                (i) => color[i] < 0 ? '未染' : '${color[i] + 1}',
              ),
              labels: List<String>.generate(n, (i) => 'v$i'),
              active: {u, v},
            ),
          );
        }
      }
    }
    frames.add(
      AdvancedGraphFrame(
        codeLine: 4,
        note: conflict
            ? '二染色冲突，因此图不是二分图。'
            : '所有顶点都已染色且没有相邻顶点同色，因此图是二分图；两侧分别为颜色 1 与颜色 2 的顶点集合。',
        result: conflict ? '二分图：否' : '二分图：是',
        positions: positions,
        nodes: nodes(),
        edges: edgesView(),
        values: List<String>.generate(
          n,
          (i) => color[i] < 0 ? '未染' : '${color[i] + 1}',
        ),
        labels: List<String>.generate(n, (i) => 'v$i'),
        selected: {
          for (var i = 0; i < n; i++)
            if (color[i] == 0) i,
        },
        extra: [
          (
            '颜色 1',
            [
              for (var i = 0; i < n; i++)
                if (color[i] == 0) 'v$i',
            ].join(', '),
          ),
          (
            '颜色 2',
            [
              for (var i = 0; i < n; i++)
                if (color[i] == 1) 'v$i',
            ].join(', '),
          ),
        ],
      ),
    );
    return frames;
  }

  List<AdvancedGraphFrame> _floydFrames() {
    const inf = 999;
    const n = 4;
    final dist = <List<int>>[
      [0, 3, inf, 7],
      [8, 0, 2, inf],
      [5, inf, 0, 1],
      [2, inf, inf, 0],
    ];
    final labels = ['0', '1', '2', '3'];
    final frames = <AdvancedGraphFrame>[];

    List<List<String>> matrix() => [
      for (final row in dist) [for (final v in row) v >= inf ? '∞' : '$v'],
    ];

    void add(int line, String note, {int? ar, int? ac, int? cell}) {
      if (frames.length > 2400) return;
      frames.add(
        AdvancedGraphFrame(
          codeLine: line,
          note: note,
          result: '全源最短路：对每个中间顶点逐步松弛',
          matrix: matrix(),
          matrixLabels: labels,
          activeRow: ar,
          activeCol: ac,
          activeCell: cell,
          extra: [
            ('中间顶点 k', ar == null ? '—' : 'v$ar'),
            ('状态行', ar == null ? '—' : '松弛 d[${ac ?? '·'}][$ar]'),
          ],
        ),
      );
    }

    add(0, '初始化距离矩阵：直接相连的边取权值，其余为 ∞，对角线为 0。');
    for (var k = 0; k < n; k++) {
      add(1, '枚举中间顶点 k = v$k，尝试用它更新所有 i → j 的最短路径。', ar: k, ac: k);
      for (var i = 0; i < n; i++) {
        for (var j = 0; j < n; j++) {
          if (dist[i][k] >= inf || dist[k][j] >= inf) continue;
          final candidate = dist[i][k] + dist[k][j];
          if (candidate < dist[i][j]) {
            final old = dist[i][j];
            dist[i][j] = candidate;
            add(
              2,
              'd[$i][$j] 由 ${old >= inf ? '∞' : old} 更新为 d[$i][$k] + d[$k][$j] = ${dist[i][k]} + ${dist[k][j]} = $candidate。',
              ar: k,
              ac: j,
              cell: i * n + j,
            );
          }
        }
      }
      add(3, '完成以 v$k 为中间顶点的全部松弛，继续下一个 k。', ar: k, ac: k);
    }
    frames.add(
      AdvancedGraphFrame(
        codeLine: 4,
        note: '动态规划转移：d[i][j] = min(d[i][j], d[i][k] + d[k][j])。全部 k 枚举完后 d 即为任意两点间最短距离。',
        result: 'Floyd-Warshall 完成',
        matrix: matrix(),
        matrixLabels: labels,
        extra: [('顶点对数', '$n × $n'), ('时间复杂度', 'O(V³) = ${n * n * n}')],
      ),
    );
    return frames;
  }

  List<AdvancedGraphFrame> _sccFrames() {
    const n = 6;
    final edges = <(int, int)>[
      (0, 1),
      (1, 2),
      (2, 0),
      (2, 3),
      (3, 4),
      (4, 5),
      (5, 3),
    ];
    final adj = List<List<int>>.generate(n, (_) => []);
    for (final e in edges) {
      adj[e.$1].add(e.$2);
    }
    final positions = _circle(n);
    final disc = List<int>.filled(n, -1);
    final low = List<int>.filled(n, 0);
    final stack = <int>[];
    final inStack = List<bool>.filled(n, false);
    final component = List<int>.filled(n, -1);
    final frames = <AdvancedGraphFrame>[];
    var timer = 0;
    var componentCount = 0;

    List<LabNode> nodes() => [
      for (var i = 0; i < n; i++)
        LabNode(
          label: 'v$i',
          badge: component[i] >= 0 ? 'C${component[i]}' : null,
          border: component[i] >= 0
              ? _sccColor(component[i])
              : disc[i] >= 0
              ? AppColors.primary
              : AppColors.outline,
          fill: component[i] >= 0
              ? _sccColor(component[i]).withValues(alpha: 0.17)
              : disc[i] >= 0
              ? AppColors.primary.withValues(alpha: 0.12)
              : AppColors.surfaceHigh,
        ),
    ];

    void add(int line, String note, {int? activeNode}) {
      if (frames.length > 2400) return;
      frames.add(
        AdvancedGraphFrame(
          codeLine: line,
          note: note,
          result: '已发现 $componentCount 个强连通分量',
          positions: positions,
          nodes: nodes(),
          edges: [
            for (final e in edges)
              LabEdge(
                from: e.$1,
                to: e.$2,
                directed: true,
                color:
                    component[e.$1] >= 0 && component[e.$1] == component[e.$2]
                    ? _sccColor(component[e.$1])
                    : AppColors.outline,
                width:
                    component[e.$1] >= 0 && component[e.$1] == component[e.$2]
                    ? 2
                    : 1.3,
              ),
          ],
          values: stack.map((v) => 'v$v').toList(),
          labels: stack.isEmpty
              ? null
              : List<String>.generate(stack.length, (i) => '栈 ${i + 1}'),
          active: activeNode == null ? const {} : {activeNode},
          activeCell: activeNode,
          extra: [
            (
              'dfn',
              List<String>.generate(
                n,
                (i) => disc[i] < 0 ? '-' : '${disc[i]}',
              ).join(' '),
            ),
            (
              'low',
              List<String>.generate(
                n,
                (i) => disc[i] < 0 ? '-' : '${low[i]}',
              ).join(' '),
            ),
          ],
        ),
      );
    }

    add(0, 'Tarjan 算法：DFS 访问每个顶点，记录发现时间 dfn 与能到达的最早祖先 low；用栈保存当前路径上的顶点。');

    void dfs(int u) {
      disc[u] = timer;
      low[u] = timer;
      timer++;
      stack.add(u);
      inStack[u] = true;
      add(1, '访问 v$u：dfn[v$u] = low[v$u] = ${disc[u]}，压入栈。', activeNode: u);
      for (final v in adj[u]) {
        if (disc[v] < 0) {
          dfs(v);
          low[u] = math.min(low[u], low[v]);
          add(
            2,
            '从 v$u 回到 v$v，更新 low[v$u] = min(${low[u]}, low[v$v]) = ${low[u]}。',
            activeNode: u,
          );
        } else if (inStack[v]) {
          low[u] = math.min(low[u], disc[v]);
          add(3, '发现指向栈中顶点 v$v 的回边，更新 low[v$u] = ${low[u]}。', activeNode: u);
        }
      }
      if (low[u] == disc[u]) {
        final comp = componentCount;
        final popped = <int>[];
        while (stack.isNotEmpty) {
          final v = stack.removeLast();
          inStack[v] = false;
          component[v] = comp;
          popped.add(v);
          if (v == u) break;
        }
        componentCount++;
        add(
          4,
          'low[v$u] == dfn[v$u]，栈顶到 v$u 的顶点构成强连通分量 C$comp：{${popped.reversed.map((v) => 'v$v').join(', ')}}。',
          activeNode: u,
        );
      }
    }

    for (var i = 0; i < n; i++) {
      if (disc[i] < 0) {
        add(0, '从尚未访问的顶点 v$i 开始新一轮 DFS。', activeNode: i);
        dfs(i);
      }
    }
    frames.add(
      AdvancedGraphFrame(
        codeLine: 5,
        note: '所有顶点处理完毕，共得到 $componentCount 个强连通分量。',
        result: '强连通分量数量 = $componentCount',
        positions: positions,
        nodes: nodes(),
        edges: [
          for (final e in edges)
            LabEdge(
              from: e.$1,
              to: e.$2,
              directed: true,
              color: component[e.$1] == component[e.$2]
                  ? _sccColor(component[e.$1])
                  : AppColors.outline,
              width: component[e.$1] == component[e.$2] ? 2 : 1.3,
            ),
        ],
        extra: [
          (
            '分量',
            [
              for (var c = 0; c < componentCount; c++)
                'C$c={${[for (var i = 0; i < n; i++)
                  if (component[i] == c) 'v$i'].join(',')}}',
            ].join('  '),
          ),
        ],
      ),
    );
    return frames;
  }

  Color _sccColor(int component) {
    final colors = [
      AppColors.primary,
      AppColors.tertiary,
      AppColors.orange,
      AppColors.warning,
    ];
    return colors[component % colors.length];
  }

  List<AdvancedGraphFrame> _bridgeFrames() {
    const n = 6;
    final edges = <(int, int)>[
      (0, 1),
      (1, 2),
      (2, 0),
      (2, 3),
      (3, 4),
      (4, 5),
      (5, 3),
    ];
    final adj = List<List<int>>.generate(n, (_) => []);
    for (final e in edges) {
      adj[e.$1].add(e.$2);
      adj[e.$2].add(e.$1);
    }
    final positions = _circle(n);
    final tin = List<int>.filled(n, -1);
    final low = List<int>.filled(n, 0);
    final bridges = <(int, int)>{};
    final articulation = <int>{};
    final frames = <AdvancedGraphFrame>[];
    var timer = 0;

    void add(int line, String note, {int? activeNode}) {
      if (frames.length > 2400) return;
      frames.add(
        AdvancedGraphFrame(
          codeLine: line,
          note: note,
          result: '桥 ${bridges.length} 条，割点 ${articulation.length} 个',
          positions: positions,
          nodes: [
            for (var i = 0; i < n; i++)
              LabNode(
                label: 'v$i',
                border: articulation.contains(i)
                    ? AppColors.error
                    : activeNode == i
                    ? AppColors.primary
                    : tin[i] >= 0
                    ? AppColors.tertiary
                    : AppColors.outline,
                fill: articulation.contains(i)
                    ? AppColors.error.withValues(alpha: 0.16)
                    : activeNode == i
                    ? AppColors.primary.withValues(alpha: 0.16)
                    : AppColors.surfaceHigh,
              ),
          ],
          edges: [
            for (final e in edges)
              LabEdge(
                from: e.$1,
                to: e.$2,
                color: _isBridgeEdge(bridges, e)
                    ? AppColors.error
                    : AppColors.outline,
                width: _isBridgeEdge(bridges, e) ? 2.4 : 1.4,
              ),
          ],
          active: activeNode == null ? const {} : {activeNode},
          extra: [
            (
              'tin',
              List<String>.generate(
                n,
                (i) => tin[i] < 0 ? '-' : '${tin[i]}',
              ).join(' '),
            ),
            (
              'low',
              List<String>.generate(
                n,
                (i) => tin[i] < 0 ? '-' : '${low[i]}',
              ).join(' '),
            ),
            (
              '桥',
              bridges.isEmpty
                  ? '无'
                  : bridges.map((e) => '(${e.$1},${e.$2})').join(' '),
            ),
            (
              '割点',
              articulation.isEmpty
                  ? '无'
                  : articulation.map((v) => 'v$v').join(' '),
            ),
          ],
        ),
      );
    }

    add(0, 'DFS 遍历无向图，维护发现时间 tin 与不经过父边能到达的最小祖先时间 low。');

    void dfs(int u, int parent) {
      tin[u] = low[u] = timer++;
      var childCount = 0;
      add(1, '发现 v$u：tin = low = ${tin[u]}。', activeNode: u);
      for (final v in adj[u]) {
        if (v == parent) continue;
        if (tin[v] >= 0) {
          low[u] = math.min(low[u], tin[v]);
          add(
            2,
            'v$u 看到已访问的祖先 v$v，low[v$u] = min(low, tin[v$v]) = ${low[u]}。',
            activeNode: u,
          );
        } else {
          childCount++;
          dfs(v, u);
          low[u] = math.min(low[u], low[v]);
          add(3, '从 v$u 回到 v$v，low[v$u] = ${low[u]}。', activeNode: u);
          if (low[v] > tin[u]) {
            bridges.add((math.min(u, v), math.max(u, v)));
            add(
              4,
              'low[v$v] > tin[v$u]，删除边 ($u, $v) 会使图分成两部分，它是桥。',
              activeNode: u,
            );
          }
          if (parent != -1 && low[v] >= tin[u]) {
            articulation.add(u);
            add(5, 'low[v$v] >= tin[v$u]，v$u 是割点：删除它会使子图不连通。', activeNode: u);
          }
        }
      }
      if (parent == -1 && childCount > 1) {
        articulation.add(u);
        add(5, '根节点 v$u 有两个以上 DFS 子树，因此它也是割点。', activeNode: u);
      }
    }

    dfs(0, -1);
    frames.add(
      AdvancedGraphFrame(
        codeLine: 6,
        note: 'DFS 结束。桥是删除后使连通块数量增加的边，割点是删除后使连通块数量增加的顶点。',
        result:
            '桥 ${bridges.isEmpty ? '无' : bridges.map((e) => '(${e.$1},${e.$2})').join(' ')}；割点 ${articulation.isEmpty ? '无' : articulation.map((v) => 'v$v').join(' ')}',
        positions: positions,
        nodes: [
          for (var i = 0; i < n; i++)
            LabNode(
              label: 'v$i',
              border: articulation.contains(i)
                  ? AppColors.error
                  : AppColors.outline,
              fill: articulation.contains(i)
                  ? AppColors.error.withValues(alpha: 0.16)
                  : AppColors.surfaceHigh,
            ),
        ],
        edges: [
          for (final e in edges)
            LabEdge(
              from: e.$1,
              to: e.$2,
              color: _isBridgeEdge(bridges, e)
                  ? AppColors.error
                  : AppColors.outline,
              width: _isBridgeEdge(bridges, e) ? 2.4 : 1.4,
            ),
        ],
        extra: [
          (
            '桥',
            bridges.isEmpty
                ? '无'
                : bridges.map((e) => '(${e.$1},${e.$2})').join(' '),
          ),
          (
            '割点',
            articulation.isEmpty
                ? '无'
                : articulation.map((v) => 'v$v').join(' '),
          ),
        ],
      ),
    );
    return frames;
  }

  bool _isBridgeEdge(Set<(int, int)> bridges, (int, int) e) {
    final key = (math.min(e.$1, e.$2), math.max(e.$1, e.$2));
    return bridges.contains(key);
  }

  List<AdvancedGraphFrame> _lcaFrames() {
    const parent = [-1, 0, 0, 1, 1, 2, 2];
    const depth = [0, 1, 1, 2, 2, 2, 2];
    const labels = ['A', 'B', 'C', 'D', 'E', 'F', 'G'];
    var u = 3;
    var v = 6;
    final frames = <AdvancedGraphFrame>[];
    final pathU = <int>[u];
    final pathV = <int>[v];

    AdvancedGraphFrame frame({
      required int line,
      required String note,
      required String result,
      Set<int> highlighted = const {},
      Set<int> activeNodes = const {},
    }) {
      return AdvancedGraphFrame(
        codeLine: line,
        note: note,
        result: result,
        treeHighlighted: highlighted,
        treeActive: activeNodes,
        treeBadges: {
          for (var i = 0; i < labels.length; i++) i: labels[i],
          u: 'u',
          v: 'v',
        },
        extra: [
          ('u', '${labels[u]} (深度 ${depth[u]})'),
          ('v', '${labels[v]} (深度 ${depth[v]})'),
          ('u 路径', pathU.map((i) => labels[i]).join(' → ')),
          ('v 路径', pathV.map((i) => labels[i]).join(' → ')),
        ],
      );
    }

    frames.add(
      frame(
        line: 0,
        note: '求树中两个节点 u 与 v 的最近公共祖先；先把两者调整到同一深度，再同步向上移动。',
        result: '待求解：LCA(${labels[u]}, ${labels[v]})',
        highlighted: {u, v},
        activeNodes: {u, v},
      ),
    );

    while (depth[u] > depth[v]) {
      u = parent[u];
      pathU.add(u);
      frames.add(
        frame(
          line: 1,
          note: 'u 的深度较大，让 u 向上走到父节点 ${labels[u]}。',
          result: 'u = ${labels[u]}',
          highlighted: {...pathU, ...pathV},
          activeNodes: {u, v},
        ),
      );
    }
    while (depth[v] > depth[u]) {
      v = parent[v];
      pathV.add(v);
      frames.add(
        frame(
          line: 1,
          note: 'v 的深度较大，让 v 向上走到父节点 ${labels[v]}。',
          result: 'v = ${labels[v]}',
          highlighted: {...pathU, ...pathV},
          activeNodes: {u, v},
        ),
      );
    }
    while (u != v) {
      u = parent[u];
      v = parent[v];
      pathU.add(u);
      pathV.add(v);
      frames.add(
        frame(
          line: 2,
          note: 'u 与 v 不同，两者同时向父节点移动一步：u → ${labels[u]}，v → ${labels[v]}。',
          result: 'u = ${labels[u]}, v = ${labels[v]}',
          highlighted: {...pathU, ...pathV},
          activeNodes: {u, v},
        ),
      );
    }
    frames.add(
      frame(
        line: 3,
        note: 'u 与 v 相遇于 ${labels[u]}，它就是最近公共祖先。',
        result: 'LCA(${labels[3]}, ${labels[6]}) = ${labels[u]}',
        highlighted: {...pathU, ...pathV},
        activeNodes: {u},
      ),
    );
    return frames;
  }

  List<AdvancedGraphFrame> _pageRankFrames() {
    const n = 4;
    const damping = 0.85;
    const edges = <(int, int)>[(0, 1), (0, 2), (1, 2), (2, 0), (3, 0)];
    final positions = [
      const Offset(0.22, 0.25),
      const Offset(0.78, 0.2),
      const Offset(0.78, 0.8),
      const Offset(0.2, 0.8),
    ];
    final out = <int>[0, 0, 0, 0];
    final incoming = List<List<int>>.generate(n, (_) => []);
    for (final e in edges) {
      out[e.$1]++;
      incoming[e.$2].add(e.$1);
    }
    var rank = List<double>.filled(n, 1 / n);
    final frames = <AdvancedGraphFrame>[];

    List<LabNode> nodes() {
      var maxRank = 0.0;
      for (final r in rank) {
        maxRank = math.max(maxRank, r);
      }
      return [
        for (var i = 0; i < n; i++)
          LabNode(
            label: 'v$i',
            badge: rank[i].toStringAsFixed(3),
            border: rank[i] >= maxRank - 0.001
                ? AppColors.primary
                : AppColors.outline,
            fill: rank[i] >= maxRank - 0.001
                ? AppColors.primary.withValues(alpha: 0.18)
                : AppColors.surfaceHigh,
          ),
      ];
    }

    void add(int line, String note, {int iteration = 0}) {
      frames.add(
        AdvancedGraphFrame(
          codeLine: line,
          note: note,
          result: 'PageRank 迭代 $iteration',
          positions: positions,
          nodes: nodes(),
          edges: [
            for (final e in edges)
              LabEdge(
                from: e.$1,
                to: e.$2,
                directed: true,
                color: AppColors.outline,
                width: 1.5,
              ),
          ],
          values: [for (var i = 0; i < n; i++) rank[i].toStringAsFixed(4)],
          labels: [for (var i = 0; i < n; i++) 'v$i'],
          active: {
            for (var i = 0; i < n; i++)
              if (rank[i] >= rank.reduce(math.max) - 0.0001) i,
          },
          extra: [
            ('阻尼系数 d', '$damping'),
            ('总排名和', rank.reduce((a, b) => a + b).toStringAsFixed(4)),
          ],
        ),
      );
    }

    add(
      0,
      '初始时每个节点的 PageRank 均为 1 / N；每轮按 PR(u) = (1-d)/N + d·Σ PR(v)/out(v) 更新。',
    );
    for (var iter = 1; iter <= 4; iter++) {
      final next = List<double>.filled(n, (1 - damping) / n);
      for (var v = 0; v < n; v++) {
        for (final u in incoming[v]) {
          next[v] += damping * rank[u] / out[u];
        }
      }
      rank = next;
      add(
        1,
        '第 $iter 轮迭代完成：将每条入边的贡献 PR(来源)/出度 累加，再乘以阻尼系数 d 并加上随机跳转项 (1-d)/N。',
        iteration: iter,
      );
    }
    frames.add(
      AdvancedGraphFrame(
        codeLine: 2,
        note:
            '迭代趋于收敛：指向节点 v2 的链接较多且来源权重较高，因此 v2 的 PageRank 最大。实际算法会在变化量小于阈值时停止。',
        result:
            '最大 PageRank：v${rank.indexOf(rank.reduce(math.max))} = ${rank.reduce(math.max).toStringAsFixed(4)}',
        positions: positions,
        nodes: nodes(),
        edges: [
          for (final e in edges)
            LabEdge(
              from: e.$1,
              to: e.$2,
              directed: true,
              color: AppColors.outline,
              width: 1.5,
            ),
        ],
        values: [for (var i = 0; i < n; i++) rank[i].toStringAsFixed(4)],
        labels: [for (var i = 0; i < n; i++) 'v$i'],
        extra: [
          ('总排名和', rank.reduce((a, b) => a + b).toStringAsFixed(4)),
          ('阻尼系数 d', '$damping'),
        ],
      ),
    );
    return frames;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case AdvancedGraphMode.topologicalSort:
        return const [
          '计算每个顶点的入度，入度为 0 的入队',
          'while 队列非空:',
          '  u = 队列.pop(); 输出 u',
          '  for 每个 u→v:',
          '    indeg[v]--; 若为 0 则 v 入队',
          '若输出顶点数 < V，则图中有环',
        ];
      case AdvancedGraphMode.bipartiteTest:
        return const [
          '对每个未染色顶点 BFS',
          '起始顶点染成颜色 0',
          'for 每个当前顶点 u 的邻居 v:',
          '  若 v 未染色: 染成 1-color[u] 并入队',
          '  否则若 color[v] == color[u]: 不是二分图',
          '全部染色完成则是二分图',
        ];
      case AdvancedGraphMode.floydWarshall:
        return const [
          'd[i][j] 初始化为边权，对角线为 0',
          'for k = 0 到 V-1:',
          '  for i = 0 到 V-1:',
          '    for j = 0 到 V-1:',
          '      d[i][j] = min(d[i][j], d[i][k] + d[k][j])',
          '返回 d 矩阵',
        ];
      case AdvancedGraphMode.stronglyConnectedComponents:
        return const [
          'dfs(u): dfn[u] = low[u] = ++timer; 入栈',
          'for u→v:',
          '  if v 未访问: dfs(v); low[u] = min(low[u], low[v])',
          '  else if v 在栈中: low[u] = min(low[u], dfn[v])',
          'if low[u] == dfn[u]: 弹出栈直到 u，得到分量',
          '对每个未访问顶点调用 dfs',
        ];
      case AdvancedGraphMode.bridgesAndArticulation:
        return const [
          'dfs(u, parent): tin[u] = low[u] = ++timer',
          'for u-v:',
          '  if v == parent: continue',
          '  if v 已访问: low[u] = min(low[u], tin[v])',
          '  else: dfs(v,u); low[u] = min(low[u], low[v])',
          '    if low[v] > tin[u]: u-v 是桥',
          '    if low[v] >= tin[u]: u 是割点',
        ];
      case AdvancedGraphMode.lowestCommonAncestor:
        return const [
          '将 u、v 调整到相同深度',
          'while depth[u] > depth[v]: u = parent[u]',
          'while depth[v] > depth[u]: v = parent[v]',
          'while u != v: u = parent[u]; v = parent[v]',
          '返回 u',
        ];
      case AdvancedGraphMode.pageRank:
        return const [
          '初始化 PR(v) = 1/N',
          'for 每轮迭代:',
          '  PR_new(v) = (1-d)/N',
          '  for 每条入边 u→v:',
          '    PR_new(v) += d * PR(u) / out(u)',
          'PR = PR_new',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case AdvancedGraphMode.topologicalSort:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(V + E)'),
          ComplexityEntry('空间', 'O(V)'),
        ], note: 'Kahn 算法基于入度队列；若输出顶点少于 V，说明图中存在有向环。');
      case AdvancedGraphMode.bipartiteTest:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(V + E)'),
          ComplexityEntry('空间', 'O(V)'),
        ], note: '二分图等价于图中不存在奇数长度的环；每条边被检查两次（无向图）。');
      case AdvancedGraphMode.floydWarshall:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(V³)'),
          ComplexityEntry('空间', 'O(V²)'),
        ], note: '允许负权边（不能有负权环）；适合稠密图或需要任意两点间最短路的场景。');
      case AdvancedGraphMode.stronglyConnectedComponents:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(V + E)'),
          ComplexityEntry('空间', 'O(V)'),
        ], note: 'Tarjan 只需一次 DFS；Kosaraju 需要两次 DFS 并在反图上遍历，但更易理解。');
      case AdvancedGraphMode.bridgesAndArticulation:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(V + E)'),
          ComplexityEntry('空间', 'O(V)'),
        ], note: '核心是 DFS 的 low 值：low[v] > tin[u] 说明回边无法绕过边 (u,v)，所以它是桥。');
      case AdvancedGraphMode.lowestCommonAncestor:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(h)'),
          ComplexityEntry('空间', 'O(1)'),
        ], note: '逐层上移版本适合小树；对大树可用倍增或欧拉序 + RMQ 将单次查询降到 O(log n) 或 O(1)。');
      case AdvancedGraphMode.pageRank:
        return const ComplexityInfo([
          ComplexityEntry('单轮时间', 'O(V + E)'),
          ComplexityEntry('空间', 'O(V)'),
        ], note: 'PageRank 是迭代算法，实际实现会设置最大迭代次数和收敛阈值，并用阻尼系数处理悬挂节点。');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<AdvancedGraphFrame>(
      title: S.content('demo.name.${_mode.id}', _mode.label),
      player: _player,
      frames: _frames,
      pseudo: _pseudo,
      complexity: _complexity,
      activeLine: (frame) => frame.codeLine,
      onRandom: () {
        setState(() {
          _frames = _buildFrames(_mode);
          _player.load(_frames.length);
        });
      },
      header: LabChoiceBar<AdvancedGraphMode>(
        label: '算法',
        value: _mode,
        options: [
          for (final mode in AdvancedGraphMode.values) (mode, mode.label),
        ],
        onChanged: (mode) {
          if (mode == _mode) return;
          setState(() {
            _mode = mode;
            _rebuild();
          });
        },
      ),
      legend: [
        (AppColors.primary, '当前处理'),
        (AppColors.tertiary, '已完成 / 已访问'),
        (AppColors.error, '桥 / 冲突'),
      ],
      visualization: (context, frame, index) {
        return DemoCard(
          title: S.visualization,
          icon: _mode == AdvancedGraphMode.lowestCommonAncestor
              ? Icons.account_tree_outlined
              : _mode == AdvancedGraphMode.floydWarshall
              ? Icons.grid_on_rounded
              : Icons.hub_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (frame.positions.isNotEmpty)
                LabGraphView(
                  positions: frame.positions,
                  nodes: frame.nodes,
                  edges: frame.edges,
                  height: 250,
                  nodeRadius: 19,
                )
              else if (frame.matrix != null)
                _GraphMatrix(frame: frame)
              else if (_mode == AdvancedGraphMode.lowestCommonAncestor)
                _LcaTreeView(frame: frame),
              if (frame.values.isNotEmpty) ...[
                const SizedBox(height: 10),
                LabDataStrip(
                  values: frame.values,
                  labels: frame.labels,
                  active: frame.active,
                  selected: frame.selected,
                  done: frame.done,
                  cellWidth: frame.values.length > 6 ? 48 : 56,
                ),
              ],
              const SizedBox(height: 8),
              DemoNoteBox(text: frame.note),
              const SizedBox(height: 8),
              StatWrap(items: [('结果', frame.result), ...frame.extra]),
            ],
          ),
        );
      },
    );
  }
}

class _GraphMatrix extends StatelessWidget {
  const _GraphMatrix({required this.frame});

  final AdvancedGraphFrame frame;

  @override
  Widget build(BuildContext context) {
    final matrix = frame.matrix!;
    final labels = frame.matrixLabels ?? const <String>[];
    final n = matrix.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SizedBox(width: 30),
            for (var c = 0; c < n; c++)
              SizedBox(
                width: 46,
                child: DemoText(
                  c < labels.length ? 'v${labels[c]}' : '$c',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        for (var r = 0; r < n; r++)
          Padding(
            padding: const EdgeInsets.only(bottom: 3),
            child: Row(
              children: [
                SizedBox(
                  width: 30,
                  child: DemoText(
                    r < labels.length ? 'v${labels[r]}' : '$r',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                for (var c = 0; c < n; c++)
                  Builder(
                    builder: (context) {
                      final idx = r * n + c;
                      final isCell = frame.activeCell == idx;
                      final isRow = frame.activeRow == r;
                      final isCol = frame.activeCol == c;
                      final isActive = isCell || isRow || isCol;
                      final bg = isCell
                          ? AppColors.primary.withValues(alpha: 0.24)
                          : isActive
                          ? AppColors.orange.withValues(alpha: 0.1)
                          : AppColors.surfaceHigh.withValues(alpha: 0.45);
                      return Container(
                        width: 42,
                        height: 30,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: isCell
                                ? AppColors.primary
                                : AppColors.outline.withValues(alpha: 0.7),
                            width: isCell ? 1.5 : 0.8,
                          ),
                        ),
                        child: DemoText(
                          matrix[r][c],
                          style: TextStyle(
                            color: isCell
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontSize: 11.5,
                            fontWeight: isCell
                                ? FontWeight.w700
                                : FontWeight.w600,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _LcaTreeView extends StatelessWidget {
  const _LcaTreeView({required this.frame});

  final AdvancedGraphFrame frame;

  static const _labels = ['A', 'B', 'C', 'D', 'E', 'F', 'G'];

  LabTreeNode _node(int index) {
    final children = switch (index) {
      0 => [1, 2],
      1 => [3, 4],
      2 => [5, 6],
      _ => <int>[],
    };
    return LabTreeNode(
      label: _labels[index],
      highlighted: frame.treeHighlighted.contains(index),
      color: frame.treeActive.contains(index)
          ? AppColors.primary
          : frame.treeHighlighted.contains(index)
          ? AppColors.tertiary
          : null,
      badge: frame.treeBadges[index],
      children: [for (final child in children) _node(child)],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LabTreeView(root: _node(0), nodeWidth: 44, levelHeight: 62);
  }
}
