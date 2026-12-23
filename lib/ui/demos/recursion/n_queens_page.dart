import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

class QueensFrame {
  const QueensFrame({
    required this.queens,
    required this.note,
    required this.codeLine,
    required this.attempts,
    required this.backtracks,
    required this.solutions,
    this.focusRow,
    this.focusCol,
    this.conflictRows = const <int>{},
    this.placed = false,
    this.backtrack = false,
    this.solution = false,
    this.done = false,
  });

  /// 每行皇后所在列；-1 表示该行尚未放置。
  final List<int> queens;
  final String note;
  final int codeLine;
  final int attempts;
  final int backtracks;
  final int solutions;

  /// 当前尝试 / 放置 / 撤销的格子。
  final int? focusRow;
  final int? focusCol;

  /// 与尝试位置冲突的已放置皇后所在行。
  final Set<int> conflictRows;
  final bool placed;
  final bool backtrack;
  final bool solution;
  final bool done;
}

/// N 皇后可视化：尝试、放置、冲突剪枝与回溯。
class NQueensPage extends StatefulWidget {
  const NQueensPage({super.key});

  @override
  State<NQueensPage> createState() => _NQueensPageState();
}

class _NQueensPageState extends State<NQueensPage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'solve(row):',
    '  if row == n → 找到一个解，计数 +1',
    '  for col = 0 到 n - 1:',
    '    if 位置 (row, col) 不与之前任何皇后冲突:',
    '      queens[row] = col        // 放置皇后',
    '      solve(row + 1)           // 递归下一行',
    '      queens[row] = -1         // 回溯撤销',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('时间复杂度', 'O(n!)'),
      ComplexityEntry('空间（递归栈）', 'O(n)'),
      ComplexityEntry('冲突判定', 'O(n) / 次'),
      ComplexityEntry('可优化', '位运算 / 标记数组'),
    ],
    note: '每行放置一个皇后并向下递归，冲突时立即剪枝。最坏上界为 O(n!)；借助列与两条对角线的布尔标记数组可把单次冲突判定降为 O(1)。经典 8 皇后共有 92 个解。',
  );

  static const _maxFrames = 6000;

  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  int _n = 4;
  late List<QueensFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames(_n);
    _player.load(_frames.length);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  List<QueensFrame> _buildFrames(int n) {
    final frames = <QueensFrame>[];
    final queens = List<int>.filled(n, -1);
    var attempts = 0;
    var backtracks = 0;
    var solutions = 0;
    var truncated = false;

    void add(QueensFrame frame) {
      if (frames.length >= _maxFrames) {
        truncated = true;
        return;
      }
      frames.add(frame);
    }

    Set<int> conflictsFor(int row, int col) {
      final conflicts = <int>{};
      for (var r = 0; r < row; r++) {
        final c = queens[r];
        if (c < 0) continue;
        if (c == col || (c - col).abs() == row - r) {
          conflicts.add(r);
        }
      }
      return conflicts;
    }

    void solve(int row) {
      if (row == n) {
        solutions++;
        add(
          QueensFrame(
            queens: List<int>.of(queens),
            solution: true,
            codeLine: 1,
            attempts: attempts,
            backtracks: backtracks,
            solutions: solutions,
            note:
                '找到第 $solutions 个解！行 1..$n 的皇后列位置分别为 ${queens.map((c) => c + 1).join('、')}',
          ),
        );
        return;
      }
      for (var col = 0; col < n; col++) {
        attempts++;
        final conflicts = conflictsFor(row, col);
        if (conflicts.isNotEmpty) {
          add(
            QueensFrame(
              queens: List<int>.of(queens),
              focusRow: row,
              focusCol: col,
              conflictRows: conflicts,
              codeLine: 3,
              attempts: attempts,
              backtracks: backtracks,
              solutions: solutions,
              note:
                  '尝试第 ${row + 1} 行第 ${col + 1} 列：与第 ${conflicts.map((r) => r + 1).join('、')} 行的皇后同列或同对角线，冲突剪枝',
            ),
          );
          continue;
        }
        queens[row] = col;
        add(
          QueensFrame(
            queens: List<int>.of(queens),
            focusRow: row,
            focusCol: col,
            placed: true,
            codeLine: 4,
            attempts: attempts,
            backtracks: backtracks,
            solutions: solutions,
            note: '第 ${row + 1} 行第 ${col + 1} 列无冲突，放置皇后，递归处理下一行',
          ),
        );
        solve(row + 1);
        queens[row] = -1;
        backtracks++;
        add(
          QueensFrame(
            queens: List<int>.of(queens),
            focusRow: row,
            focusCol: col,
            backtrack: true,
            codeLine: 6,
            attempts: attempts,
            backtracks: backtracks,
            solutions: solutions,
            note: '回溯：撤销第 ${row + 1} 行第 ${col + 1} 列的皇后，回到本行尝试下一列',
          ),
        );
      }
    }

    solve(0);
    frames.add(
      QueensFrame(
        queens: List<int>.filled(n, -1),
        done: true,
        codeLine: 1,
        attempts: attempts,
        backtracks: backtracks,
        solutions: solutions,
        note: truncated
            ? '演示帧数达到上限，搜索已完整执行：$n 皇后共找到 $solutions 个解（累计尝试 $attempts 次，回溯 $backtracks 次）。'
            : '搜索完成：$n 皇后共找到 $solutions 个解，累计尝试 $attempts 次、回溯 $backtracks 次。',
      ),
    );
    return frames;
  }

  void _changeN(int n) {
    final next = n.clamp(4, 8);
    if (next == _n) return;
    setState(() {
      _n = next;
      _frames = _buildFrames(next);
    });
    _player.load(_frames.length);
  }

  void _resetSolution() {
    _player.load(_frames.length);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final placedCount = frame.queens.where((c) => c >= 0).length;
        final accent = frame.solution
            ? AppColors.tertiary
            : frame.backtrack
            ? AppColors.orange
            : frame.conflictRows.isNotEmpty
            ? AppColors.error
            : null;
        return DemoPageScaffold(
          title: S.content('demo.name.n-queens', 'N 皇后可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.grid_on_rounded,
              trailing: DemoText(
                'N = $_n',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _QueensBoard(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty)
                    DemoNoteBox(
                      text: frame.note,
                      accent: accent,
                      icon: frame.solution
                          ? Icons.emoji_events_outlined
                          : frame.backtrack
                          ? Icons.undo_rounded
                          : frame.conflictRows.isNotEmpty
                          ? Icons.block_rounded
                          : Icons.info_outline_rounded,
                    ),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.tertiary, '放置皇后'),
                      (AppColors.error, '冲突剪枝'),
                      (AppColors.orange, '回溯撤销'),
                      (AppColors.primary, '皇后'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('已放置', '$placedCount / $_n'),
                      ('尝试次数', '${frame.attempts}'),
                      ('回溯次数', '${frame.backtracks}'),
                      ('已找到解', '${frame.solutions}'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.controls,
              icon: Icons.tune_rounded,
              child: PlaybackBar(
                isPlaying: _player.isPlaying,
                canPlay: _player.totalFrames > 1,
                canStepForward: _player.canStepForward,
                canStepBack: _player.canStepBack,
                onPlayPause: _player.togglePlay,
                onStepForward: _player.stepForward,
                onStepBack: _player.stepBack,
                onReset: _resetSolution,
                onRandom: null,
                speed: _player.speed,
                onSpeedChanged: _player.setSpeed,
                currentStep: index,
                totalSteps: _player.totalSteps,
                showBack: true,
                extra: LabeledSlider(
                  label: '棋盘 N',
                  value: _n.toDouble(),
                  min: 4,
                  max: 8,
                  divisions: 4,
                  valueText: '$_n',
                  onChanged: (value) => _changeN(value.round()),
                ),
              ),
            ),
            const SizedBox(height: 12),
            PseudoCodeCard(lines: _pseudo, activeLine: frame.codeLine),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.n-queens', 'N 皇后')),
              text: 'N 皇后问题要求在 N×N 的棋盘上放置 N 个皇后，使任意两个皇后都不在同一行、同一列或同一条对角线上。经典解法是逐行放置并回溯：在某行依次尝试每一列，若与已放置的皇后冲突就剪枝，否则放置并递归下一行；当后续行无解时撤销本行选择（回溯），继续尝试下一列。',
            ),
          ],
        );
      },
    );
  }
}

class _QueensBoard extends StatelessWidget {
  const _QueensBoard({required this.frame});

  final QueensFrame frame;

  @override
  Widget build(BuildContext context) {
    final n = frame.queens.length;
    final hasConflict = frame.conflictRows.isNotEmpty;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: frame.solution
              ? AppColors.tertiary.withValues(alpha: 0.85)
              : AppColors.outline.withValues(alpha: 0.6),
          width: frame.solution ? 1.6 : 1,
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: AspectRatio(
            aspectRatio: 1,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cell = constraints.maxWidth / n;
                final queenSize = (cell * 0.66).clamp(16.0, 32.0).toDouble();
                return Stack(
                  children: [
                    Positioned.fill(
                      child: Column(
                        children: [
                          for (var r = 0; r < n; r++)
                            Expanded(
                              child: Row(
                                children: [
                                  for (var c = 0; c < n; c++)
                                    Expanded(
                                      child: _BoardCell(
                                        row: r,
                                        col: c,
                                        frame: frame,
                                        hasConflict: hasConflict,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    for (var r = 0; r < n; r++)
                      if (frame.queens[r] >= 0)
                        Positioned(
                          left: frame.queens[r] * cell + (cell - queenSize) / 2,
                          top: r * cell + (cell - queenSize) / 2,
                          child: _QueenPiece(
                            size: queenSize,
                            highlighted:
                                frame.placed &&
                                frame.focusRow == r &&
                                frame.focusCol == frame.queens[r],
                            conflicting: frame.conflictRows.contains(r),
                            solution: frame.solution,
                          ),
                        ),
                    if (frame.backtrack &&
                        frame.focusRow != null &&
                        frame.focusCol != null)
                      Positioned(
                        left: frame.focusCol! * cell + (cell - queenSize) / 2,
                        top: frame.focusRow! * cell + (cell - queenSize) / 2,
                        child: _QueenPiece(size: queenSize, ghost: true),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _BoardCell extends StatelessWidget {
  const _BoardCell({
    required this.row,
    required this.col,
    required this.frame,
    required this.hasConflict,
  });

  final int row;
  final int col;
  final QueensFrame frame;
  final bool hasConflict;

  @override
  Widget build(BuildContext context) {
    final light = (row + col).isEven;
    var color = light
        ? AppColors.surfaceHigh.withValues(alpha: 0.52)
        : AppColors.surface;
    final focused = frame.focusRow == row && frame.focusCol == col;
    if (focused) {
      if (frame.backtrack) {
        color = AppColors.orange.withValues(alpha: 0.22);
      } else if (hasConflict) {
        color = AppColors.error.withValues(alpha: 0.26);
      } else if (frame.placed) {
        color = AppColors.tertiary.withValues(alpha: 0.24);
      }
    }
    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(
          color: focused
              ? (frame.backtrack
                        ? AppColors.orange
                        : hasConflict
                        ? AppColors.error
                        : AppColors.tertiary)
                    .withValues(alpha: 0.9)
              : Colors.transparent,
          width: focused ? 1.4 : 0,
        ),
      ),
    );
  }
}

class _QueenPiece extends StatelessWidget {
  const _QueenPiece({
    required this.size,
    this.highlighted = false,
    this.conflicting = false,
    this.solution = false,
    this.ghost = false,
  });

  final double size;
  final bool highlighted;
  final bool conflicting;
  final bool solution;
  final bool ghost;

  @override
  Widget build(BuildContext context) {
    final color = ghost
        ? AppColors.orange
        : conflicting
        ? AppColors.error
        : highlighted
        ? AppColors.tertiary
        : solution
        ? AppColors.tertiary
        : AppColors.primary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ghost
            ? AppColors.orange.withValues(alpha: 0.1)
            : color.withValues(alpha: conflicting ? 0.28 : 0.9),
        border: Border.all(
          color: color.withValues(alpha: ghost ? 0.65 : 1),
          width: 1.5,
        ),
        boxShadow: [
          if (!ghost && (highlighted || conflicting || solution))
            BoxShadow(
              color: color.withValues(alpha: 0.5),
              blurRadius: 9,
              spreadRadius: 1,
            ),
        ],
      ),
      child: Icon(
        Icons.workspace_premium_rounded,
        size: size * 0.68,
        color: ghost
            ? AppColors.orange.withValues(alpha: 0.55)
            : conflicting
            ? AppColors.error
            : AppColors.onPrimary,
      ),
    );
  }
}
