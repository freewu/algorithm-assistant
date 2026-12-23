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

enum TableDpMode {
  lcs('lcs', '最长公共子序列', 'Longest Common Subsequence', '二维 DP 比较两串前缀'),
  lps(
    'longest-palindromic-subsequence',
    '最长回文子序列',
    'Longest Palindromic Subsequence',
    '按区间长度递推回文子序列',
  ),
  editDistance(
    'edit-distance',
    '编辑距离',
    'Levenshtein Edit Distance',
    '插入 / 删除 / 替换的最少操作数',
  ),
  scs(
    'shortest-common-supersequence',
    '最短公共超序列',
    'Shortest Common Supersequence',
    '借助 LCS 长度求最短公共超序列',
  );

  const TableDpMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class TableDpFrame {
  const TableDpFrame({
    required this.table,
    required this.rowHeaders,
    required this.colHeaders,
    required this.row,
    required this.col,
    required this.codeLine,
    required this.note,
    required this.result,
    required this.first,
    required this.second,
  });

  final List<List<int>> table;
  final List<String> rowHeaders;
  final List<String> colHeaders;
  final int? row;
  final int? col;
  final int codeLine;
  final String note;
  final String result;
  final String first;
  final String second;
}

/// 二维表格型动态规划：LCS、最长回文子序列、编辑距离、最短公共超序列。
class TableDpPage extends StatefulWidget {
  const TableDpPage({super.key, required this.initialMode});

  final TableDpMode initialMode;

  @override
  State<TableDpPage> createState() => _TableDpPageState();
}

class _TableDpPageState extends State<TableDpPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late TableDpMode _mode;
  late List<TableDpFrame> _frames;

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

  List<TableDpFrame> _buildFrames(TableDpMode mode) {
    switch (mode) {
      case TableDpMode.lcs:
        return _lcsFrames('ABCBDAB', 'BDCABA');
      case TableDpMode.lps:
        return _lpsFrames('BANANA');
      case TableDpMode.editDistance:
        return _editDistanceFrames('kitten', 'sitting');
      case TableDpMode.scs:
        return _scsFrames('ABCBDAB', 'BDCABA');
    }
  }

  TableDpFrame _frame({
    required List<List<int>> table,
    required List<String> rowHeaders,
    required List<String> colHeaders,
    required int? row,
    required int? col,
    required int codeLine,
    required String note,
    required String result,
    required String first,
    required String second,
  }) {
    return TableDpFrame(
      table: table.map((r) => List<int>.of(r)).toList(),
      rowHeaders: List<String>.of(rowHeaders),
      colHeaders: List<String>.of(colHeaders),
      row: row,
      col: col,
      codeLine: codeLine,
      note: note,
      result: result,
      first: first,
      second: second,
    );
  }

  List<TableDpFrame> _lcsFrames(String a, String b) {
    final n = a.length;
    final m = b.length;
    final dp = List<List<int>>.generate(
      n + 1,
      (_) => List<int>.filled(m + 1, 0),
    );
    final rowHeaders = <String>['', ...a.split('')];
    final colHeaders = <String>['', ...b.split('')];
    final frames = <TableDpFrame>[
      _frame(
        table: dp,
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        row: 0,
        col: 0,
        codeLine: 0,
        note: '初始化：空串与任何串的 LCS 长度都为 0。',
        result: 'dp[$n][$m] = 0',
        first: a,
        second: b,
      ),
    ];
    for (var i = 1; i <= n; i++) {
      for (var j = 1; j <= m; j++) {
        if (a[i - 1] == b[j - 1]) {
          dp[i][j] = dp[i - 1][j - 1] + 1;
          frames.add(
            _frame(
              table: dp,
              rowHeaders: rowHeaders,
              colHeaders: colHeaders,
              row: i,
              col: j,
              codeLine: 2,
              note:
                  'a[${i - 1}] = b[${j - 1}] = "${a[i - 1]}"，dp[$i][$j] = dp[${i - 1}][${j - 1}] + 1 = ${dp[i][j]}',
              result: 'dp[$i][$j] = ${dp[i][j]}',
              first: a,
              second: b,
            ),
          );
        } else {
          dp[i][j] = math.max(dp[i - 1][j], dp[i][j - 1]);
          frames.add(
            _frame(
              table: dp,
              rowHeaders: rowHeaders,
              colHeaders: colHeaders,
              row: i,
              col: j,
              codeLine: 3,
              note:
                  '字符不同：dp[$i][$j] = max(dp[${i - 1}][$j], dp[$i][${j - 1}]) = max(${dp[i - 1][j]}, ${dp[i][j - 1]}) = ${dp[i][j]}',
              result: 'dp[$i][$j] = ${dp[i][j]}',
              first: a,
              second: b,
            ),
          );
        }
      }
    }
    frames.add(
      _frame(
        table: dp,
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        row: n,
        col: m,
        codeLine: 4,
        note: '右下角 dp[$n][$m] 就是两串的最长公共子序列长度。',
        result: 'LCS 长度 = ${dp[n][m]}',
        first: a,
        second: b,
      ),
    );
    return frames;
  }

  List<TableDpFrame> _lpsFrames(String s) {
    final n = s.length;
    final dp = List<List<int>>.generate(n, (_) => List<int>.filled(n, 0));
    final chars = s.split('');
    final frames = <TableDpFrame>[
      _frame(
        table: dp,
        rowHeaders: chars,
        colHeaders: chars,
        row: null,
        col: null,
        codeLine: 0,
        note: '初始化区间 DP 表，准备从长度 1 的回文开始。',
        result: 'dp[0][${n - 1}] = 0',
        first: s,
        second: s,
      ),
    ];
    for (var i = 0; i < n; i++) {
      dp[i][i] = 1;
    }
    frames.add(
      _frame(
        table: dp,
        rowHeaders: chars,
        colHeaders: chars,
        row: 0,
        col: 0,
        codeLine: 1,
        note: '长度为 1 的区间一定是回文，dp[i][i] = 1。',
        result: '已填充所有长度 1 区间',
        first: s,
        second: s,
      ),
    );
    for (var len = 2; len <= n; len++) {
      for (var i = 0; i + len <= n; i++) {
        final j = i + len - 1;
        if (s[i] == s[j]) {
          dp[i][j] = (len == 2 ? 0 : dp[i + 1][j - 1]) + 2;
          frames.add(
            _frame(
              table: dp,
              rowHeaders: chars,
              colHeaders: chars,
              row: i,
              col: j,
              codeLine: 3,
              note:
                  's[$i] = s[$j] = "${s[i]}"，dp[$i][$j] = 2 + dp[${i + 1}][${j - 1}] = ${dp[i][j]}',
              result: 'dp[$i][$j] = ${dp[i][j]}',
              first: s,
              second: s,
            ),
          );
        } else {
          dp[i][j] = math.max(dp[i + 1][j], dp[i][j - 1]);
          frames.add(
            _frame(
              table: dp,
              rowHeaders: chars,
              colHeaders: chars,
              row: i,
              col: j,
              codeLine: 4,
              note:
                  's[$i] ≠ s[$j]，去掉左端或右端：dp[$i][$j] = max(dp[${i + 1}][$j], dp[$i][${j - 1}]) = ${dp[i][j]}',
              result: 'dp[$i][$j] = ${dp[i][j]}',
              first: s,
              second: s,
            ),
          );
        }
      }
    }
    frames.add(
      _frame(
        table: dp,
        rowHeaders: chars,
        colHeaders: chars,
        row: 0,
        col: n - 1,
        codeLine: 5,
        note: '整个区间 [0, ${n - 1}] 的最长回文子序列长度为 ${dp[0][n - 1]}。',
        result: 'LPS 长度 = ${dp[0][n - 1]}',
        first: s,
        second: s,
      ),
    );
    return frames;
  }

  List<TableDpFrame> _editDistanceFrames(String a, String b) {
    final n = a.length;
    final m = b.length;
    final dp = List<List<int>>.generate(
      n + 1,
      (_) => List<int>.filled(m + 1, 0),
    );
    for (var i = 0; i <= n; i++) {
      dp[i][0] = i;
    }
    for (var j = 0; j <= m; j++) {
      dp[0][j] = j;
    }
    final rowHeaders = <String>['', ...a.split('')];
    final colHeaders = <String>['', ...b.split('')];
    final frames = <TableDpFrame>[
      _frame(
        table: dp,
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        row: 0,
        col: 0,
        codeLine: 0,
        note: '边界：把 a 的前 i 个字符删空需要 i 次，把空串变成 b 的前 j 个字符需要 j 次插入。',
        result: 'dp[$n][$m] = ${dp[n][m]}',
        first: a,
        second: b,
      ),
    ];
    for (var i = 1; i <= n; i++) {
      for (var j = 1; j <= m; j++) {
        if (a[i - 1] == b[j - 1]) {
          dp[i][j] = dp[i - 1][j - 1];
          frames.add(
            _frame(
              table: dp,
              rowHeaders: rowHeaders,
              colHeaders: colHeaders,
              row: i,
              col: j,
              codeLine: 2,
              note:
                  '字符相同 "${a[i - 1]}"，不需要新操作：dp[$i][$j] = dp[${i - 1}][${j - 1}] = ${dp[i][j]}',
              result: 'dp[$i][$j] = ${dp[i][j]}',
              first: a,
              second: b,
            ),
          );
        } else {
          final best = math.min(
            math.min(dp[i - 1][j], dp[i][j - 1]),
            dp[i - 1][j - 1],
          );
          dp[i][j] = best + 1;
          frames.add(
            _frame(
              table: dp,
              rowHeaders: rowHeaders,
              colHeaders: colHeaders,
              row: i,
              col: j,
              codeLine: 3,
              note:
                  '删除 dp[${i - 1}][$j]、插入 dp[$i][${j - 1}]、替换 dp[${i - 1}][${j - 1}] 取最小再加 1 → ${dp[i][j]}',
              result: 'dp[$i][$j] = ${dp[i][j]}',
              first: a,
              second: b,
            ),
          );
        }
      }
    }
    frames.add(
      _frame(
        table: dp,
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        row: n,
        col: m,
        codeLine: 4,
        note: '把 "$a" 变成 "$b" 的最少编辑操作数是 ${dp[n][m]}。',
        result: '编辑距离 = ${dp[n][m]}',
        first: a,
        second: b,
      ),
    );
    return frames;
  }

  List<TableDpFrame> _scsFrames(String a, String b) {
    final n = a.length;
    final m = b.length;
    final dp = List<List<int>>.generate(
      n + 1,
      (_) => List<int>.filled(m + 1, 0),
    );
    final rowHeaders = <String>['', ...a.split('')];
    final colHeaders = <String>['', ...b.split('')];
    final frames = <TableDpFrame>[
      _frame(
        table: dp,
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        row: 0,
        col: 0,
        codeLine: 0,
        note: '先计算两串的 LCS 长度，再用 len(a)+len(b)-LCS 得到最短公共超序列长度。',
        result: 'dp[$n][$m] = 0',
        first: a,
        second: b,
      ),
    ];
    for (var i = 1; i <= n; i++) {
      for (var j = 1; j <= m; j++) {
        if (a[i - 1] == b[j - 1]) {
          dp[i][j] = dp[i - 1][j - 1] + 1;
          frames.add(
            _frame(
              table: dp,
              rowHeaders: rowHeaders,
              colHeaders: colHeaders,
              row: i,
              col: j,
              codeLine: 2,
              note: '公共字符 "${a[i - 1]}" 只写一次，dp[$i][$j] = ${dp[i][j]}',
              result: 'LCS = ${dp[i][j]}',
              first: a,
              second: b,
            ),
          );
        } else {
          dp[i][j] = math.max(dp[i - 1][j], dp[i][j - 1]);
          frames.add(
            _frame(
              table: dp,
              rowHeaders: rowHeaders,
              colHeaders: colHeaders,
              row: i,
              col: j,
              codeLine: 3,
              note: '字符不同，取上方与左方的较大值：dp[$i][$j] = ${dp[i][j]}',
              result: 'LCS = ${dp[i][j]}',
              first: a,
              second: b,
            ),
          );
        }
      }
    }
    frames.add(
      _frame(
        table: dp,
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        row: n,
        col: m,
        codeLine: 4,
        note:
            'LCS 长度是 ${dp[n][m]}，因此最短公共超序列长度为 ${n + m} - ${dp[n][m]} = ${n + m - dp[n][m]}。',
        result: 'SCS 长度 = ${n + m - dp[n][m]}',
        first: a,
        second: b,
      ),
    );
    return frames;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case TableDpMode.lcs:
        return const [
          'dp[i][j] 表示 a 前 i 个与 b 前 j 个的 LCS 长度',
          '初始 dp[0][*] = dp[*][0] = 0',
          '若 a[i-1] == b[j-1]: dp[i][j] = dp[i-1][j-1] + 1',
          '否则: dp[i][j] = max(dp[i-1][j], dp[i][j-1])',
          '返回 dp[n][m]',
        ];
      case TableDpMode.lps:
        return const [
          'dp[i][i] = 1',
          '按区间长度 len 从小到大枚举 (i, j)',
          '若 s[i] == s[j]: dp[i][j] = 2 + dp[i+1][j-1]',
          '否则: dp[i][j] = max(dp[i+1][j], dp[i][j-1])',
          '返回 dp[0][n-1]',
        ];
      case TableDpMode.editDistance:
        return const [
          'dp[i][0] = i; dp[0][j] = j',
          '若 a[i-1] == b[j-1]: dp[i][j] = dp[i-1][j-1]',
          '否则: dp[i][j] = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])',
          '返回 dp[n][m]',
        ];
      case TableDpMode.scs:
        return const [
          '计算 LCS 表 dp[i][j]',
          '若 a[i-1] == b[j-1]: dp[i][j] = dp[i-1][j-1] + 1',
          '否则: dp[i][j] = max(dp[i-1][j], dp[i][j-1])',
          '返回 len(a) + len(b) - dp[n][m]',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case TableDpMode.lcs:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n·m)'),
          ComplexityEntry('空间', 'O(n·m)'),
        ], note: '滚动数组可以压缩到 O(min(n,m))，但回溯具体子序列时需要保存方向或整张表。');
      case TableDpMode.lps:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n²)'),
          ComplexityEntry('空间', 'O(n²)'),
        ], note: '也可以把字符串与它的反转求 LCS，结果同样是最长回文子序列长度。');
      case TableDpMode.editDistance:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n·m)'),
          ComplexityEntry('空间', 'O(n·m)'),
        ], note: '插入、删除、替换代价可以按需加权；只求距离时空间可以压缩为一维。');
      case TableDpMode.scs:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n·m)'),
          ComplexityEntry('空间', 'O(n·m)'),
        ], note: '最短公共超序列长度 = |a| + |b| - |LCS(a,b)|，构造时按 LCS 表回溯合并。');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<TableDpFrame>(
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
      header: LabChoiceBar<TableDpMode>(
        label: '算法',
        value: _mode,
        options: [for (final mode in TableDpMode.values) (mode, mode.label)],
        onChanged: (mode) {
          if (mode == _mode) return;
          setState(() {
            _mode = mode;
            _rebuild();
          });
        },
      ),
      legend: [
        (AppColors.primary, '当前格'),
        (AppColors.warning, '依赖格'),
        (AppColors.outline, '未计算'),
      ],
      visualization: (context, frame, index) {
        return DemoCard(
          title: S.visualization,
          icon: Icons.grid_on_rounded,
          trailing: DemoText(
            '${frame.table.length} × ${frame.table.isEmpty ? 0 : frame.table.first.length}',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11.5,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DemoText(
                'a = "${frame.first}"   b = "${frame.second}"',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _tableRow(
                      cells: ['', ...frame.colHeaders],
                      header: true,
                      activeCol: frame.col,
                    ),
                    for (var r = 0; r < frame.table.length; r++)
                      _tableRow(
                        cells: [
                          frame.rowHeaders[r],
                          ...frame.table[r].map((v) => '$v'),
                        ],
                        header: r == 0,
                        rowIndex: r - 1,
                        activeRow: frame.row == null ? null : frame.row! - 1,
                        activeCol: frame.col == null ? null : frame.col! - 1,
                        currentRow: frame.row,
                        currentCol: frame.col,
                        rowFeature: frame.rowHeaders,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              DemoNoteBox(text: frame.note),
              const SizedBox(height: 8),
              StatWrap(
                items: [
                  (frame.result, ''),
                  (
                    '当前格',
                    frame.row == null ? '—' : '(${frame.row}, ${frame.col})',
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _tableRow({
    required List<String> cells,
    bool header = false,
    int? rowIndex,
    int? activeRow,
    int? activeCol,
    int? currentRow,
    int? currentCol,
    List<String>? rowFeature,
    Set<int>? activeCols,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var c = 0; c < cells.length; c++)
          Builder(
            builder: (context) {
              final isHeader = header || c == 0;
              final dataRow = rowIndex;
              final dataCol = c - 1;
              final isCurrent =
                  currentRow != null &&
                  currentCol != null &&
                  dataRow == currentRow - 1 &&
                  dataCol == currentCol - 1;
              final isHorizontal =
                  currentRow != null && dataRow == currentRow - 1 && !isCurrent;
              final isVertical =
                  currentCol != null && dataCol == currentCol - 1 && !isCurrent;
              final isDep = activeCols?.contains(dataCol) ?? false;
              final bg = isCurrent
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : isDep
                  ? AppColors.warning.withValues(alpha: 0.20)
                  : isHorizontal || isVertical
                  ? AppColors.warning.withValues(alpha: 0.10)
                  : isHeader
                  ? AppColors.surfaceHigh
                  : AppColors.surface;
              final border = isCurrent
                  ? AppColors.primary
                  : isDep
                  ? AppColors.warning
                  : AppColors.outline;
              return Container(
                width: isHeader ? 28 : 36,
                height: 28,
                margin: const EdgeInsets.all(1),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: border,
                    width: isCurrent ? 1.5 : 0.8,
                  ),
                ),
                child: DemoText(
                  cells[c],
                  style: TextStyle(
                    color: isHeader
                        ? AppColors.textSecondary
                        : isCurrent
                        ? AppColors.primary
                        : AppColors.textPrimary,
                    fontSize: 11,
                    fontWeight: isCurrent || isHeader
                        ? FontWeight.w700
                        : FontWeight.w500,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
