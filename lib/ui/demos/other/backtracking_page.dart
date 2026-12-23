import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/frame_demo_view.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum BacktrackingMode {
  knightTour('knight-tour', "骑士巡游", "Knight's Tour", '在棋盘上以日字走遍每个格子恰好一次'),
  sudokuSolver('sudoku-solver', '数独求解', 'Sudoku Solver', '回溯填数，按行、列、宫约束剪枝'),
  maximumIndependentSet(
    'maximum-independent-set',
    '最大独立集',
    'Maximum Independent Set',
    '选出差集内部两两不相邻的最大顶点集合',
  ),
  subsetSum('subset-sum', '子集和', 'Subset Sum', '回溯选择元素，判断是否存在和为目标值的子集'),
  sumOfSubsets(
    'sum-of-subsets',
    '子集和问题的所有解',
    'Sum of Subsets',
    '找到所有和等于目标值的子集',
  );

  const BacktrackingMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class BacktrackingFrame {
  const BacktrackingFrame({
    required this.codeLine,
    required this.note,
    required this.result,
    this.boardSize = 0,
    this.board = const [],
    this.given = const {},
    this.active = const {},
    this.selected = const {},
    this.done = const {},
    this.danger = const {},
    this.values = const [],
    this.labels = const [],
    this.activeStrip = const {},
    this.selectedStrip = const {},
    this.doneStrip = const {},
    this.graphSelected = const {},
    this.graphExcluded = const {},
    this.graphActive = -1,
    this.extra = const [],
  });

  final int codeLine;
  final String note;
  final String result;
  final int boardSize;
  final List<String> board;
  final Set<int> given;
  final Set<int> active;
  final Set<int> selected;
  final Set<int> done;
  final Set<int> danger;
  final List<String> values;
  final List<String> labels;
  final Set<int> activeStrip;
  final Set<int> selectedStrip;
  final Set<int> doneStrip;
  final Set<int> graphSelected;
  final Set<int> graphExcluded;
  final int graphActive;
  final List<(String, String)> extra;
}

/// 回溯 + 剪枝：骑士巡游、数独求解、最大独立集、子集和。
class BacktrackingPage extends StatefulWidget {
  const BacktrackingPage({super.key, required this.initialMode});

  final BacktrackingMode initialMode;

  @override
  State<BacktrackingPage> createState() => _BacktrackingPageState();
}

class _BacktrackingPageState extends State<BacktrackingPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late BacktrackingMode _mode;
  late List<BacktrackingFrame> _frames;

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

  List<BacktrackingFrame> _buildFrames(BacktrackingMode mode) {
    switch (mode) {
      case BacktrackingMode.knightTour:
        return _knightTourFrames();
      case BacktrackingMode.sudokuSolver:
        return _sudokuFrames();
      case BacktrackingMode.maximumIndependentSet:
        return _misFrames();
      case BacktrackingMode.subsetSum:
        return _subsetFrames(allSolutions: false);
      case BacktrackingMode.sumOfSubsets:
        return _subsetFrames(allSolutions: true);
    }
  }

  List<BacktrackingFrame> _knightTourFrames() {
    const n = 5;
    const dr = [1, 2, -1, -2, 1, 2, -1, -2];
    const dc = [2, 1, 2, 1, -2, -1, -2, -1];
    final board = List<int>.filled(n * n, 0);
    final frames = <BacktrackingFrame>[];
    board[0] = 1;

    List<String> cells() => [for (final v in board) v == 0 ? '·' : '$v'];

    int degree(int r, int c) {
      var count = 0;
      for (var k = 0; k < 8; k++) {
        final nr = r + dr[k];
        final nc = c + dc[k];
        if (nr >= 0 && nr < n && nc >= 0 && nc < n && board[nr * n + nc] == 0) {
          count++;
        }
      }
      return count;
    }

    frames.add(
      BacktrackingFrame(
        boardSize: n,
        board: cells(),
        active: const {0},
        done: const {0},
        codeLine: 0,
        note: '从左上角 (0, 0) 出发，每次按国际象棋“日”字移动，每个格子只能访问一次。',
        result: '已走 1 / ${n * n}',
      ),
    );

    var cap = 4800;
    bool dfs(int r, int c, int count) {
      if (count == n * n) return true;
      final options = <(int, int, int)>[];
      for (var k = 0; k < 8; k++) {
        final nr = r + dr[k];
        final nc = c + dc[k];
        if (nr < 0 || nr >= n || nc < 0 || nc >= n) continue;
        if (board[nr * n + nc] != 0) continue;
        options.add((degree(nr, nc), nr, nc));
      }
      options.sort((a, b) => a.$1.compareTo(b.$1));
      for (final option in options) {
        final nr = option.$2;
        final nc = option.$3;
        board[nr * n + nc] = count + 1;
        if (cap > 0) {
          cap--;
          frames.add(
            BacktrackingFrame(
              boardSize: n,
              board: cells(),
              active: {nr * n + nc},
              selected: {nr * n + nc},
              done: {
                for (var i = 0; i < board.length; i++)
                  if (board[i] > 0 && i != nr * n + nc) i,
              },
              codeLine: 2,
              note:
                  '尝试第 ${count + 1} 步：($r, $c) → ($nr, $nc)，Warnsdorff 启发式优先走出口更少的格子。',
              result: '已走 ${count + 1} / ${n * n}',
            ),
          );
        }
        if (dfs(nr, nc, count + 1)) return true;
        board[nr * n + nc] = 0;
        if (cap > 0) {
          cap--;
          frames.add(
            BacktrackingFrame(
              boardSize: n,
              board: cells(),
              active: {r * n + c},
              selected: {nr * n + nc},
              danger: {nr * n + nc},
              done: {
                for (var i = 0; i < board.length; i++)
                  if (board[i] > 0 && i != r * n + c) i,
              },
              codeLine: 3,
              note: '从 ($nr, $nc) 无法完成巡游，回溯并撤销这一步，尝试下一个候选。',
              result: '已回溯到第 $count 步',
            ),
          );
        }
      }
      return false;
    }

    final solved = dfs(0, 0, 1);
    frames.add(
      BacktrackingFrame(
        boardSize: n,
        board: cells(),
        active: const {},
        done: {for (var i = 0; i < n * n; i++) i},
        codeLine: 4,
        note: solved
            ? '找到一条遍历全部 ${n * n} 个格子的完整路线；Warnsdorff 排序极大减少了无效搜索。'
            : '当前起点无法完成巡游，可以尝试换一个起点。',
        result: solved ? '已找到完整巡游路线' : '未找到完整路线',
      ),
    );
    return frames;
  }

  List<BacktrackingFrame> _sudokuFrames() {
    const puzzle = <List<int>>[
      [0, 3, 4, 0, 0, 8, 9, 1, 2],
      [0, 7, 2, 1, 9, 0, 0, 4, 8],
      [1, 9, 0, 3, 4, 2, 0, 0, 0],
      [0, 5, 0, 7, 0, 0, 0, 0, 3],
      [0, 2, 6, 0, 5, 3, 0, 0, 0],
      [0, 1, 0, 0, 0, 4, 8, 5, 6],
      [0, 6, 0, 0, 0, 0, 2, 8, 0],
      [0, 0, 7, 4, 0, 0, 0, 3, 5],
      [0, 0, 0, 2, 0, 0, 1, 7, 0],
    ];
    final grid = [for (final row in puzzle) List<int>.of(row)];
    final given = <int>{
      for (var r = 0; r < 9; r++)
        for (var c = 0; c < 9; c++)
          if (puzzle[r][c] != 0) r * 9 + c,
    };
    final frames = <BacktrackingFrame>[];
    var cap = 4800;

    List<String> cells() => [
      for (final row in grid) ...row.map((v) => v == 0 ? '' : '$v'),
    ];

    bool valid(int r, int c, int v) {
      for (var i = 0; i < 9; i++) {
        if (grid[r][i] == v || grid[i][c] == v) return false;
      }
      final br = (r ~/ 3) * 3;
      final bc = (c ~/ 3) * 3;
      for (var i = br; i < br + 3; i++) {
        for (var j = bc; j < bc + 3; j++) {
          if (grid[i][j] == v) return false;
        }
      }
      return true;
    }

    frames.add(
      BacktrackingFrame(
        boardSize: 9,
        board: cells(),
        given: given,
        active: const {},
        codeLine: 0,
        note: '数独规则：每行、每列、每个 3×3 宫内都恰好出现 1~9。从第一个空格开始回溯。',
        result: '已有 ${given.length} 个提示数',
      ),
    );

    void record(int r, int c, int line, String note, {bool backtrack = false}) {
      if (cap <= 0) return;
      cap--;
      frames.add(
        BacktrackingFrame(
          boardSize: 9,
          board: cells(),
          given: given,
          active: {r * 9 + c},
          selected: {r * 9 + c},
          danger: backtrack ? {r * 9 + c} : const {},
          done: given,
          codeLine: line,
          note: note,
          result:
              '已填入 ${81 - grid.fold<int>(0, (sum, row) => sum + row.where((v) => v == 0).length)} 个格子',
        ),
      );
    }

    bool solve() {
      for (var r = 0; r < 9; r++) {
        for (var c = 0; c < 9; c++) {
          if (grid[r][c] != 0) continue;
          for (var v = 1; v <= 9; v++) {
            if (!valid(r, c, v)) continue;
            grid[r][c] = v;
            record(r, c, 2, '在 ($r, $c) 尝试填入 $v，当前行、列、宫均不冲突。');
            if (solve()) return true;
            grid[r][c] = 0;
            record(
              r,
              c,
              3,
              '在 ($r, $c) 填入 $v 后导致后续无解，撤销并尝试下一个数字。',
              backtrack: true,
            );
          }
          return false;
        }
      }
      return true;
    }

    final solved = solve();
    frames.add(
      BacktrackingFrame(
        boardSize: 9,
        board: cells(),
        given: given,
        active: const {},
        done: {for (var i = 0; i < 81; i++) i},
        codeLine: 4,
        note: solved ? '所有格子都满足行、列、宫唯一性约束，数独求解完成。' : '当前数独无解。',
        result: solved ? '求解完成' : '无解',
      ),
    );
    return frames;
  }

  List<BacktrackingFrame> _misFrames() {
    const n = 6;
    const edges = <(int, int)>[
      (0, 1),
      (1, 2),
      (2, 3),
      (3, 4),
      (4, 5),
      (5, 0),
      (0, 3),
    ];
    final adj = List<int>.generate(n, (_) => 0);
    for (final e in edges) {
      adj[e.$1] |= 1 << e.$2;
      adj[e.$2] |= 1 << e.$1;
    }
    final frames = <BacktrackingFrame>[];
    var bestMask = 0;
    var bestCount = 0;

    void record(int line, String note, int index, int selectedMask) {
      if (frames.length > 4800) return;
      frames.add(
        BacktrackingFrame(
          codeLine: line,
          note: note,
          result: '当前最大独立集大小 = $bestCount',
          graphSelected: {
            for (var i = 0; i < n; i++)
              if ((selectedMask & (1 << i)) != 0) i,
          },
          graphActive: index,
          values: List<String>.generate(n, (i) => 'v$i'),
          labels: List<String>.generate(n, (i) => '$i'),
          selectedStrip: {
            for (var i = 0; i < n; i++)
              if ((selectedMask & (1 << i)) != 0) i,
          },
          activeStrip: index >= 0 ? {index} : const {},
          extra: [
            ('当前已选', '${_popcount(selectedMask)}'),
            ('最优解', '$bestCount'),
          ],
        ),
      );
    }

    // 逐步选择 / 跳过枚举所有独立集。
    record(0, '最大独立集：从图中选出尽量多的顶点，使任意两个被选顶点之间都没有边。', -1, 0);

    void search(int index, int selectedMask) {
      if (frames.length > 4800) return;
      if (index == n) {
        final size = _popcount(selectedMask);
        if (size > bestCount) {
          bestCount = size;
          bestMask = selectedMask;
          record(3, '到达叶节点：当前独立集大小 $size，更新最优解。', -1, selectedMask);
        } else {
          record(3, '到达叶节点：当前独立集大小 $size，不优于最优解 $bestCount。', -1, selectedMask);
        }
        return;
      }
      // 只考虑剩余顶点是否还能超过当前最优（简单剪枝）。
      if (_popcount(selectedMask) + (n - index) <= bestCount) {
        record(
          4,
          '剪枝：即使把剩余 ${n - index} 个顶点全部选入，也无法超过当前最优解。',
          index,
          selectedMask,
        );
        return;
      }
      if ((selectedMask & adj[index]) == 0) {
        final next = selectedMask | (1 << index);
        record(1, '尝试把顶点 v$index 选入独立集：它不与已选顶点相邻。', index, next);
        search(index + 1, next);
      } else {
        record(2, '顶点 v$index 与已选顶点相邻，不能选入，跳过该分支。', index, selectedMask);
      }
      record(2, '不选择顶点 v$index，继续搜索下一个顶点。', index, selectedMask);
      search(index + 1, selectedMask);
    }

    search(0, 0);
    frames.add(
      BacktrackingFrame(
        codeLine: 5,
        note: '搜索完成，找到的最大独立集大小为 $bestCount；补集即为最小顶点覆盖。',
        result: '最大独立集大小 = $bestCount',
        graphSelected: {
          for (var i = 0; i < n; i++)
            if ((bestMask & (1 << i)) != 0) i,
        },
        values: List<String>.generate(n, (i) => 'v$i'),
        labels: List<String>.generate(n, (i) => '$i'),
        selectedStrip: {
          for (var i = 0; i < n; i++)
            if ((bestMask & (1 << i)) != 0) i,
        },
        extra: [
          ('最优解', '$bestCount'),
          (
            '是否包含',
            [
              for (var i = 0; i < n; i++)
                if ((bestMask & (1 << i)) != 0) 'v$i',
            ].join(', '),
          ),
        ],
      ),
    );
    return frames;
  }

  List<BacktrackingFrame> _subsetFrames({required bool allSolutions}) {
    final values = <int>[3, 34, 4, 12, 5, 2];
    const target = 9;
    final n = values.length;
    final frames = <BacktrackingFrame>[];
    final chosen = <int>{};
    var sum = 0;
    var solutionCount = 0;

    void record(
      int line,
      String note,
      int index, {
      Set<int> danger = const {},
    }) {
      if (frames.length > 4800) return;
      frames.add(
        BacktrackingFrame(
          codeLine: line,
          note: note,
          result: '当前和 = $sum / 目标 $target，已找到 $solutionCount 个解',
          values: values.map((v) => '$v').toList(),
          labels: List<String>.generate(n, (i) => '$i'),
          activeStrip: index >= 0 && index < n ? {index} : const {},
          selectedStrip: Set<int>.of(chosen),
          doneStrip: {
            for (var i = 0; i < n; i++)
              if (!chosen.contains(i) && i < index) i,
          },
          danger: danger,
          extra: [
            ('当前和', '$sum'),
            (
              '已选下标',
              chosen.isEmpty ? '∅' : chosen.map((i) => 'a[$i]').join(' + '),
            ),
          ],
        ),
      );
    }

    record(0, '目标是选出若干元素，使它们的和等于 $target；每个元素有“选 / 不选”两种决策。', -1);

    bool dfs(int index) {
      if (frames.length > 4800) return true;
      if (sum == target) {
        solutionCount++;
        record(
          2,
          '找到一个解：{${chosen.map((i) => values[i]).join(', ')}}，结束当前分支。',
          index,
        );
        return !allSolutions;
      }
      if (index == n || sum > target) {
        if (sum > target) {
          record(
            3,
            '当前和 $sum 已超过目标 $target，剪枝并回溯。',
            index,
            danger: {index - 1},
          );
        }
        return false;
      }
      // 选当前元素。
      chosen.add(index);
      sum += values[index];
      record(1, '选择 a[$index] = ${values[index]}，当前和为 $sum。', index);
      final stop = dfs(index + 1);
      if (stop) return true;
      // 不选当前元素。
      chosen.remove(index);
      sum -= values[index];
      record(1, '不选择 a[$index] = ${values[index]}，回溯后当前和为 $sum。', index);
      final stop2 = dfs(index + 1);
      if (stop2) return true;
      return false;
    }

    dfs(0);
    frames.add(
      BacktrackingFrame(
        codeLine: 4,
        note: allSolutions
            ? '所有分支搜索完成，共找到 $solutionCount 个和为目标值的子集。'
            : '搜索结束，共找到 $solutionCount 个解。',
        result: '解的数量 = $solutionCount',
        values: values.map((v) => '$v').toList(),
        labels: List<String>.generate(n, (i) => '$i'),
        doneStrip: {for (var i = 0; i < n; i++) i},
        extra: [('目标', '$target'), ('解的数量', '$solutionCount')],
      ),
    );
    return frames;
  }

  int _popcount(int x) {
    var count = 0;
    var value = x;
    while (value != 0) {
      value &= value - 1;
      count++;
    }
    return count;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case BacktrackingMode.knightTour:
        return const [
          '从起点 (0,0) 开始，标记已访问',
          'while 存在未访问格子:',
          '  生成所有合法下一步，按出口数排序',
          '  标记并走到下一格',
          '  若无法继续则取消标记并回溯',
          '返回完整路径或失败',
        ];
      case BacktrackingMode.sudokuSolver:
        return const [
          '找到下一个空格 (r, c)',
          'for v = 1 到 9:',
          '  if 行、列、宫都不冲突:',
          '    填入 v 并递归求解',
          '    若失败则撤销并尝试下一个 v',
          '返回 false',
        ];
      case BacktrackingMode.maximumIndependentSet:
        return const [
          'dfs(v, selected):',
          '  若 v == n: 更新最优解',
          '  若 v 与 selected 相邻: 跳过选 v 分支',
          '  否则: 选 v → dfs(v+1, selected ∪ {v})',
          '  不选 v → dfs(v+1, selected)',
          '返回最优解',
        ];
      case BacktrackingMode.subsetSum:
      case BacktrackingMode.sumOfSubsets:
        return const [
          'dfs(i, sum):',
          '  if sum == target: 记录一个解',
          '  if i == n 或 sum > target: 返回',
          '  选 a[i]: dfs(i+1, sum + a[i])',
          '  不选 a[i]: dfs(i+1, sum)',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case BacktrackingMode.knightTour:
        return const ComplexityInfo([
          ComplexityEntry('最坏时间', 'O(8^(n²))'),
          ComplexityEntry('空间', 'O(n²)'),
        ], note: 'Warnsdorff 启发式优先走度数小的格子，在多数棋盘上接近线性时间找到解。');
      case BacktrackingMode.sudokuSolver:
        return const ComplexityInfo([
          ComplexityEntry('最坏时间', 'O(9^(空格数))'),
          ComplexityEntry('空间', 'O(81)'),
        ], note: '逐格尝试 1~9 并用行、列、宫约束剪枝；本题有 39 个提示数，搜索规模很小。');
      case BacktrackingMode.maximumIndependentSet:
        return const ComplexityInfo([
          ComplexityEntry('最坏时间', 'O(2^V · (V + E))'),
          ComplexityEntry('空间', 'O(V)'),
        ], note: '最大独立集是 NP-hard；分支限界剪掉无法超过当前最优解的分支。');
      case BacktrackingMode.subsetSum:
      case BacktrackingMode.sumOfSubsets:
        return ComplexityInfo([
          const ComplexityEntry('最坏时间', 'O(2^n)'),
          const ComplexityEntry('空间', 'O(n)'),
        ], note: allSolutionsNote(_mode));
    }
  }

  String allSolutionsNote(BacktrackingMode mode) {
    if (mode == BacktrackingMode.sumOfSubsets) {
      return '求所有解时不能找到第一个解就返回；正数数组可以在 sum > target 时提前剪枝。';
    }
    return '本问题可视为 0/1 背包判定版；若元素均为正数，sum > target 时可立即剪枝。';
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<BacktrackingFrame>(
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
      header: LabChoiceBar<BacktrackingMode>(
        label: '算法',
        value: _mode,
        options: [
          for (final mode in BacktrackingMode.values) (mode, mode.label),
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
        (AppColors.primary, '当前选择'),
        (AppColors.orange, '当前步骤'),
        (AppColors.error, '冲突 / 回溯'),
      ],
      visualization: (context, frame, index) {
        return DemoCard(
          title: S.visualization,
          icon: Icons.account_tree_rounded,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (frame.boardSize > 0)
                Center(child: _BacktrackingBoard(frame: frame))
              else if (_mode == BacktrackingMode.maximumIndependentSet) ...[
                _MisGraph(frame: frame),
              ],
              if (frame.values.isNotEmpty) ...[
                const SizedBox(height: 8),
                LabDataStrip(
                  values: frame.values,
                  labels: frame.labels,
                  active: frame.activeStrip,
                  selected: frame.selectedStrip,
                  done: frame.doneStrip,
                  danger: frame.danger,
                  cellWidth: 42,
                ),
              ],
              const SizedBox(height: 10),
              DemoNoteBox(text: frame.note),
              const SizedBox(height: 8),
              StatWrap(items: [('状态', frame.result), ...frame.extra]),
            ],
          ),
        );
      },
    );
  }
}

class _BacktrackingBoard extends StatelessWidget {
  const _BacktrackingBoard({required this.frame});

  final BacktrackingFrame frame;

  @override
  Widget build(BuildContext context) {
    final n = frame.boardSize;
    final cell = n == 9 ? 31.0 : 42.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var r = 0; r < n; r++)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var c = 0; c < n; c++)
                Builder(
                  builder: (context) {
                    final i = r * n + c;
                    final isActive = frame.active.contains(i);
                    final isSelected = frame.selected.contains(i);
                    final isDone = frame.done.contains(i);
                    final isDanger = frame.danger.contains(i);
                    final isGiven = frame.given.contains(i);
                    final bg = isDanger
                        ? AppColors.error.withValues(alpha: 0.18)
                        : isActive
                        ? AppColors.primary.withValues(alpha: 0.20)
                        : isSelected
                        ? AppColors.orange.withValues(alpha: 0.16)
                        : isDone || isGiven
                        ? AppColors.surfaceHigh.withValues(alpha: 0.7)
                        : AppColors.surface;
                    final fg = isDanger
                        ? AppColors.error
                        : isActive
                        ? AppColors.primary
                        : isSelected
                        ? AppColors.orange
                        : isGiven
                        ? AppColors.textPrimary
                        : AppColors.tertiary;
                    return Container(
                      width: cell,
                      height: cell,
                      margin: const EdgeInsets.all(1),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isActive
                              ? AppColors.primary
                              : AppColors.outline.withValues(alpha: 0.7),
                          width: isActive ? 1.5 : 0.8,
                        ),
                      ),
                      child: DemoText(
                        frame.board[i],
                        style: TextStyle(
                          color: fg,
                          fontSize: n == 9 ? 12 : 11,
                          fontWeight: isGiven || isActive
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
      ],
    );
  }
}

class _MisGraph extends StatelessWidget {
  const _MisGraph({required this.frame});

  final BacktrackingFrame frame;

  static const _positions = <Offset>[
    Offset(0.18, 0.2),
    Offset(0.5, 0.08),
    Offset(0.82, 0.2),
    Offset(0.84, 0.78),
    Offset(0.5, 0.92),
    Offset(0.16, 0.78),
  ];

  static const _edges = <(int, int)>[
    (0, 1),
    (1, 2),
    (2, 3),
    (3, 4),
    (4, 5),
    (5, 0),
    (0, 3),
  ];

  @override
  Widget build(BuildContext context) {
    final nodes = [
      for (var i = 0; i < _positions.length; i++)
        LabNode(
          label: 'v$i',
          border: frame.graphSelected.contains(i)
              ? AppColors.primary
              : i == frame.graphActive
              ? AppColors.orange
              : AppColors.outline,
          fill: frame.graphSelected.contains(i)
              ? AppColors.primary.withValues(alpha: 0.2)
              : i == frame.graphActive
              ? AppColors.orange.withValues(alpha: 0.18)
              : AppColors.surfaceHigh,
        ),
    ];
    final edges = [
      for (final e in _edges)
        LabEdge(
          from: e.$1,
          to: e.$2,
          color:
              frame.graphSelected.contains(e.$1) &&
                  frame.graphSelected.contains(e.$2)
              ? AppColors.error
              : AppColors.outline,
          width: 1.6,
        ),
    ];
    return LabGraphView(
      positions: _positions,
      nodes: nodes,
      edges: edges,
      height: 220,
      nodeRadius: 17,
    );
  }
}
