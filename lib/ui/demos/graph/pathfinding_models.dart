import 'dart:collection';
import 'dart:math';

import '../widgets/demo_kit.dart';

/// 网格寻路算法类型。
enum PathAlgorithm { bfs, dfs, dijkstra, astar }

/// 寻路演示的一帧。
class PathFrame {
  const PathFrame({
    required this.visited,
    required this.frontier,
    required this.path,
    required this.note,
    required this.codeLine,
    this.current,
    this.found = false,
    this.done = false,
  });

  /// 已经确定访问 / 处理的格子。
  final Set<int> visited;

  /// 开放集：队列 / 栈 / 优先队列中的候选格子。
  final Set<int> frontier;

  /// 找到的最终路径（从起点到终点，包含两端）。
  final List<int> path;

  final String note;
  final int codeLine;
  final int? current;
  final bool found;
  final bool done;
}

/// 寻路算法元数据（伪代码、复杂度、文案）。
class PathAlgorithmSpec {
  const PathAlgorithmSpec({
    required this.algorithm,
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.pseudo,
    required this.complexity,
    required this.frontierLabel,
  });

  final PathAlgorithm algorithm;
  final String id;
  final String name;
  final String tagline;
  final String description;
  final List<String> pseudo;
  final ComplexityInfo complexity;
  final String frontierLabel;
}

Iterable<int> _neighbors(int cell, int rows, int cols) sync* {
  final r = cell ~/ cols;
  final c = cell % cols;
  if (r > 0) yield cell - cols;
  if (c + 1 < cols) yield cell + 1;
  if (r + 1 < rows) yield cell + cols;
  if (c > 0) yield cell - 1;
}

String _cellText(int cell, int cols) =>
    '(${cell ~/ cols}, ${cell % cols})';

List<int> _reconstruct(int start, int end, Map<int, int> parent) {
  final path = <int>[end];
  var cur = end;
  while (cur != start) {
    final prev = parent[cur];
    if (prev == null) break;
    path.add(prev);
    cur = prev;
  }
  return path.reversed.toList();
}

/// 根据当前网格生成寻路演示帧。
List<PathFrame> buildPathFrames({
  required PathAlgorithm algorithm,
  required int rows,
  required int cols,
  required Set<int> walls,
  required int start,
  required int end,
}) {
  switch (algorithm) {
    case PathAlgorithm.bfs:
      return _buildBfs(rows, cols, walls, start, end);
    case PathAlgorithm.dfs:
      return _buildDfs(rows, cols, walls, start, end);
    case PathAlgorithm.dijkstra:
      return _buildDijkstra(rows, cols, walls, start, end);
    case PathAlgorithm.astar:
      return _buildAStar(rows, cols, walls, start, end);
  }
}

List<PathFrame> _buildBfs(
  int rows,
  int cols,
  Set<int> walls,
  int start,
  int end,
) {
  final frames = <PathFrame>[
    PathFrame(
      visited: const <int>{},
      frontier: <int>{start},
      path: const <int>[],
      codeLine: 0,
      note:
          '将起点 ${_cellText(start, cols)} 加入队列（FIFO）。BFS 会按层逐级向外扩展，因此首次到达终点时一定是最短路径。',
    ),
  ];
  final visited = <int>{};
  final frontier = <int>{start};
  final parent = <int, int>{};
  final queue = Queue<int>()..add(start);

  while (queue.isNotEmpty) {
    final cur = queue.removeFirst();
    frontier.remove(cur);
    visited.add(cur);
    if (cur == end) {
      final path = _reconstruct(start, end, parent);
      frames.add(
        PathFrame(
          visited: Set<int>.of(visited),
          frontier: Set<int>.of(frontier),
          path: path,
          current: cur,
          found: true,
          codeLine: 3,
          note:
              '队首取出终点 ${_cellText(end, cols)}：找到最短路径！共 ${path.length - 1} 步，访问 ${visited.length} 个格子。',
        ),
      );
      return frames;
    }
    var added = 0;
    for (final next in _neighbors(cur, rows, cols)) {
      if (walls.contains(next) ||
          visited.contains(next) ||
          frontier.contains(next)) {
        continue;
      }
      parent[next] = cur;
      frontier.add(next);
      queue.add(next);
      added++;
    }
    frames.add(
      PathFrame(
        visited: Set<int>.of(visited),
        frontier: Set<int>.of(frontier),
        path: const <int>[],
        current: cur,
        codeLine: 4,
        note:
            '从队首取出 ${_cellText(cur, cols)} 并标记已访问；把 $added 个未访问的可走邻居加入队尾。',
      ),
    );
  }
  frames.add(
    PathFrame(
      visited: Set<int>.of(visited),
      frontier: const <int>{},
      path: const <int>[],
      codeLine: 1,
      done: true,
      note: '队列已空：所有可达格子都已访问，终点不可达。',
    ),
  );
  return frames;
}

List<PathFrame> _buildDfs(
  int rows,
  int cols,
  Set<int> walls,
  int start,
  int end,
) {
  final frames = <PathFrame>[
    PathFrame(
      visited: const <int>{},
      frontier: <int>{start},
      path: const <int>[],
      codeLine: 0,
      note:
          '将起点 ${_cellText(start, cols)} 压入栈（LIFO）。DFS 会沿着一条路一直走到头，再回退尝试其他分支。',
    ),
  ];
  final visited = <int>{};
  final frontier = <int>{start};
  final parent = <int, int>{};
  final stack = <int>[start];

  while (stack.isNotEmpty) {
    final cur = stack.removeLast();
    frontier.remove(cur);
    visited.add(cur);
    if (cur == end) {
      final path = _reconstruct(start, end, parent);
      frames.add(
        PathFrame(
          visited: Set<int>.of(visited),
          frontier: Set<int>.of(frontier),
          path: path,
          current: cur,
          found: true,
          codeLine: 3,
          note:
              '从栈顶取出终点 ${_cellText(end, cols)}：找到一条路径，共 ${path.length - 1} 步（DFS 不保证最短）。',
        ),
      );
      return frames;
    }
    var added = 0;
    final ordered = _neighbors(cur, rows, cols).toList().reversed;
    for (final next in ordered) {
      if (walls.contains(next) ||
          visited.contains(next) ||
          frontier.contains(next)) {
        continue;
      }
      parent[next] = cur;
      frontier.add(next);
      stack.add(next);
      added++;
    }
    frames.add(
      PathFrame(
        visited: Set<int>.of(visited),
        frontier: Set<int>.of(frontier),
        path: const <int>[],
        current: cur,
        codeLine: 4,
        note:
            '从栈顶弹出 ${_cellText(cur, cols)} 并标记已访问；把 $added 个未访问的可走邻居压入栈顶。',
      ),
    );
  }
  frames.add(
    PathFrame(
      visited: Set<int>.of(visited),
      frontier: const <int>{},
      path: const <int>[],
      codeLine: 1,
      done: true,
      note: '栈已空：所有可达格子都已探索，终点不可达。',
    ),
  );
  return frames;
}

List<PathFrame> _buildDijkstra(
  int rows,
  int cols,
  Set<int> walls,
  int start,
  int end,
) {
  const inf = 1 << 30;
  final total = rows * cols;
  final dist = List<int>.filled(total, inf)..[start] = 0;
  final parent = <int, int>{};
  final visited = <int>{};
  final frontier = <int>{start};
  var comparisons = 0;

  final frames = <PathFrame>[
    PathFrame(
      visited: const <int>{},
      frontier: <int>{start},
      path: const <int>[],
      codeLine: 0,
      note:
          '初始化：dist[start] = 0，其余为 ∞；开放集 open = {start}。每次从 open 中取出距离最小的格子，因此结果保证最短。',
    ),
  ];

  while (frontier.isNotEmpty) {
    int? cur;
    var best = inf;
    for (final cell in frontier) {
      comparisons++;
      final d = dist[cell];
      if (d < best || (d == best && (cur == null || cell < cur))) {
        best = d;
        cur = cell;
      }
    }
    if (cur == null) break;
    frontier.remove(cur);
    visited.add(cur);
    if (cur == end) {
      final path = _reconstruct(start, end, parent);
      frames.add(
        PathFrame(
          visited: Set<int>.of(visited),
          frontier: Set<int>.of(frontier),
          path: path,
          current: cur,
          found: true,
          codeLine: 3,
          note:
              '取出距离最小的终点 ${_cellText(end, cols)}：最短路代价为 ${dist[end]} 步（路径 ${path.length - 1} 步），访问 ${visited.length} 格，选择最小累计比较 $comparisons 次。',
        ),
      );
      return frames;
    }
    var relaxed = 0;
    final nextDist = dist[cur] + 1;
    for (final next in _neighbors(cur, rows, cols)) {
      if (walls.contains(next) || visited.contains(next)) continue;
      comparisons++;
      if (nextDist < dist[next]) {
        dist[next] = nextDist;
        parent[next] = cur;
        if (!frontier.contains(next)) frontier.add(next);
        relaxed++;
      }
    }
    frames.add(
      PathFrame(
        visited: Set<int>.of(visited),
        frontier: Set<int>.of(frontier),
        path: const <int>[],
        current: cur,
        codeLine: 4,
        note:
            '取出 cost 最小的 ${_cellText(cur, cols)}（dist = ${dist[cur]}），松弛邻居 $relaxed 个，当前开放集大小 ${frontier.length}。',
      ),
    );
  }
  frames.add(
    PathFrame(
      visited: Set<int>.of(visited),
      frontier: const <int>{},
      path: const <int>[],
      codeLine: 1,
      done: true,
      note: '开放集已空：终点不可达。',
    ),
  );
  return frames;
}

List<PathFrame> _buildAStar(
  int rows,
  int cols,
  Set<int> walls,
  int start,
  int end,
) {
  const inf = 1 << 30;
  final total = rows * cols;
  final endRow = end ~/ cols;
  final endCol = end % cols;
  int heuristic(int cell) =>
      (cell ~/ cols - endRow).abs() + (cell % cols - endCol).abs();

  final g = List<int>.filled(total, inf)..[start] = 0;
  final parent = <int, int>{};
  final visited = <int>{};
  final frontier = <int>{start};
  var evaluations = 0;

  final frames = <PathFrame>[
    PathFrame(
      visited: const <int>{},
      frontier: <int>{start},
      path: const <int>[],
      codeLine: 0,
      note:
          '初始化：g[start] = 0，h(start) 为曼哈顿距离 ${heuristic(start)}，f = g + h = ${heuristic(start)}。A* 每次扩展 f 最小的格子，更倾向于朝终点方向搜索。',
    ),
  ];

  while (frontier.isNotEmpty) {
    int? cur;
    var bestScore = inf;
    var bestH = inf;
    for (final cell in frontier) {
      evaluations++;
      final h = heuristic(cell);
      final score = g[cell] + h;
      if (score < bestScore ||
          (score == bestScore &&
              (h < bestH || (h == bestH && (cur == null || cell < cur))))) {
        bestScore = score;
        bestH = h;
        cur = cell;
      }
    }
    if (cur == null) break;
    frontier.remove(cur);
    visited.add(cur);
    if (cur == end) {
      final path = _reconstruct(start, end, parent);
      frames.add(
        PathFrame(
          visited: Set<int>.of(visited),
          frontier: Set<int>.of(frontier),
          path: path,
          current: cur,
          found: true,
          codeLine: 3,
          note:
              '取出 f 最小的终点 ${_cellText(end, cols)}：最优路径代价 ${g[end]} 步（路径 ${path.length - 1} 步），访问 ${visited.length} 格，累计评估 $evaluations 次。',
        ),
      );
      return frames;
    }
    var relaxed = 0;
    final nextG = g[cur] + 1;
    for (final next in _neighbors(cur, rows, cols)) {
      if (walls.contains(next) || visited.contains(next)) continue;
      evaluations++;
      if (nextG < g[next]) {
        g[next] = nextG;
        parent[next] = cur;
        frontier.add(next);
        relaxed++;
      }
    }
    frames.add(
      PathFrame(
        visited: Set<int>.of(visited),
        frontier: Set<int>.of(frontier),
        path: const <int>[],
        current: cur,
        codeLine: 4,
        note:
            '扩展 ${_cellText(cur, cols)}：g = ${g[cur]}，h = ${heuristic(cur)}，f = ${g[cur] + heuristic(cur)}；更新 $relaxed 个邻居，开放集大小 ${frontier.length}。',
      ),
    );
  }
  frames.add(
    PathFrame(
      visited: Set<int>.of(visited),
      frontier: const <int>{},
      path: const <int>[],
      codeLine: 1,
      done: true,
      note: '开放集已空：终点不可达。',
    ),
  );
  return frames;
}

/// 用随机 DFS 在网格上生成一个迷宫（墙占据格子，通道位于奇数行列）。
Set<int> generateMaze({
  required int rows,
  required int cols,
  required Random random,
}) {
  final walls = <int>{
    for (var i = 0; i < rows * cols; i++) i,
  };
  // 保证尺寸为奇数（调用方已保证），保护边界。
  final startR = 1;
  final startC = 1;
  final stack = <int>[startR * cols + startC];
  walls.remove(stack.first);
  const dirs = <(int, int)>[(-2, 0), (2, 0), (0, -2), (0, 2)];
  while (stack.isNotEmpty) {
    final cell = stack.last;
    final r = cell ~/ cols;
    final c = cell % cols;
    final options = <(int, int, int)>[];
    for (final (dr, dc) in dirs) {
      final nr = r + dr;
      final nc = c + dc;
      if (nr <= 0 || nr >= rows - 1 || nc <= 0 || nc >= cols - 1) continue;
      final next = nr * cols + nc;
      if (!walls.contains(next)) continue;
      final wallR = r + dr ~/ 2;
      final wallC = c + dc ~/ 2;
      options.add((nr * cols + nc, wallR * cols + wallC, next));
    }
    if (options.isEmpty) {
      stack.removeLast();
      continue;
    }
    final (_, wall, next) = options[random.nextInt(options.length)];
    walls.remove(wall);
    walls.remove(next);
    stack.add(next);
  }
  return walls;
}

final Map<String, PathAlgorithmSpec> kPathSpecs = <String, PathAlgorithmSpec>{
  'dijkstra': const PathAlgorithmSpec(
    algorithm: PathAlgorithm.dijkstra,
    id: 'dijkstra',
    name: '迪杰斯特拉可视化',
    tagline: '每次取当前距离最小的节点扩展',
    description:
        '迪杰斯特拉（Dijkstra）算法用于在非负权图中求单源最短路径。每次从开放集中取出当前距离起点最小的格子进行扩展，并松弛它的邻居。由于按距离从小到大确定访问顺序，首次取出终点时就是最短路径。',
    pseudo: <String>[
      'dist[start] = 0; open = {start}',
      'while open 非空:',
      '  cur = open 中 dist 最小的格子    // 取出最小距离',
      '  if cur == end → 找到最短路',
      '  for 每个相邻格子 next（代价 1）:',
      '    nd = dist[cur] + 1',
      '    if nd < dist[next]: 更新 dist 与 parent，加入 open',
    ],
    complexity: ComplexityInfo(
      [
        ComplexityEntry('时间复杂度', 'O(V²)（线性选最小）'),
        ComplexityEntry('堆优化', 'O(E log V)'),
        ComplexityEntry('空间复杂度', 'O(V)'),
        ComplexityEntry('最短路径', '保证（非负权）'),
      ],
      note: '本演示在网格上每次线性扫描开放集找最小 dist，因此为 O(V²)；使用二叉堆或优先队列可优化为 O(E log V)。V 为格子数，E 为相邻边数。',
    ),
    frontierLabel: '开放集大小',
  ),
  'astar': const PathAlgorithmSpec(
    algorithm: PathAlgorithm.astar,
    id: 'astar',
    name: 'A* 寻路可视化',
    tagline: 'f = g + h，曼哈顿启发式加速寻路',
    description:
        'A* 在 Dijkstra 的基础上加入启发函数 h：每次优先扩展 f = g + h 最小的格子。网格四邻域移动时，曼哈顿距离是可采纳且一致的启发式，因此既保证找到最短路径，又让搜索更集中地朝终点方向推进。',
    pseudo: <String>[
      'g[start] = 0; open = {start}',
      'while open 非空:',
      '  cur = open 中 f = g + h 最小的格子',
      '  if cur == end → 找到最优路径',
      '  for 每个相邻格子 next（代价 1）:',
      '    ng = g[cur] + 1; h = 曼哈顿距离(next, end)',
      '    if ng < g[next]: 更新 g 与 parent，加入 open',
    ],
    complexity: ComplexityInfo(
      [
        ComplexityEntry('最坏时间复杂度', 'O(E log V)'),
        ComplexityEntry('空间复杂度', 'O(V)'),
        ComplexityEntry('启发函数', '曼哈顿距离（可采纳）'),
        ComplexityEntry('最短路径', '保证（可采纳 h）'),
      ],
      note: '曼哈顿距离 h(n) = |Δ行| + |Δ列| 不会高估四邻域网格上的真实代价，因此是可采纳的；启发式越接近真实距离，扩展的节点通常越少。',
    ),
    frontierLabel: '开放集大小',
  ),
  'bfs': const PathAlgorithmSpec(
    algorithm: PathAlgorithm.bfs,
    id: 'bfs',
    name: 'BFS 可视化',
    tagline: '队列逐层扩展，找到无权图最短路',
    description:
        '广度优先搜索（BFS）使用队列按距离起点的层数逐层扩展。在边权相同的网格中，第一次访问到某个格子时走过的步数就是最短距离，因此 BFS 可以找到最短路径。',
    pseudo: <String>[
      'queue.push(start)',
      'while queue 非空:',
      '  cur = queue.pop()          // 取出队首',
      '  if cur == end → 找到最短路',
      '  for 每个相邻格子 next:',
      '    if next 可走且未访问:',
      '      mark visited; parent[next] = cur; queue.push(next)',
    ],
    complexity: ComplexityInfo(
      [
        ComplexityEntry('时间复杂度', 'O(V + E)'),
        ComplexityEntry('空间复杂度', 'O(V)'),
        ComplexityEntry('最短路径', '保证（无权图）'),
        ComplexityEntry('数据结构', '队列（FIFO）'),
      ],
      note: '网格中 V = 行 × 列，每个格子最多有 4 条边，所以 E ≤ 4V，总时间为 O(R·C)。BFS 探索范围呈“水波”逐层向外扩展。',
    ),
    frontierLabel: '队列大小',
  ),
  'dfs': const PathAlgorithmSpec(
    algorithm: PathAlgorithm.dfs,
    id: 'dfs',
    name: 'DFS 可视化',
    tagline: '栈一路深入，再回溯探索分支',
    description:
        '深度优先搜索（DFS）使用栈沿着一条路径尽可能深入，走到死胡同后再回退到最近的分支点继续探索。DFS 能判断连通性并找到一条路径，但在无权图中不保证路径最短。',
    pseudo: <String>[
      'stack.push(start)',
      'while stack 非空:',
      '  cur = stack.pop()          // 取出栈顶',
      '  if cur == end → 找到一条通路',
      '  for 每个相邻格子 next:',
      '    if next 可走且未访问:',
      '      mark visited; parent[next] = cur; stack.push(next)',
    ],
    complexity: ComplexityInfo(
      [
        ComplexityEntry('时间复杂度', 'O(V + E)'),
        ComplexityEntry('空间复杂度', 'O(V)'),
        ComplexityEntry('最短路径', '不保证'),
        ComplexityEntry('数据结构', '栈（LIFO）'),
      ],
      note: 'DFS 通常比 BFS 占用更少的栈空间（取决于图的分支），适合连通性判断、拓扑排序与环检测；但在寻路问题中可能找到一条很绕的路。',
    ),
    frontierLabel: '栈大小',
  ),
};
