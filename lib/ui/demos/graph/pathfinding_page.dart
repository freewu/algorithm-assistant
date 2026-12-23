import 'dart:math';

import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import 'pathfinding_models.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

enum _DragMode { none, draw, erase, start, end }

/// 网格寻路演示页：Dijkstra / A* / BFS / DFS 共用。
class PathfindingPage extends StatefulWidget {
  const PathfindingPage({super.key, required this.spec});

  final PathAlgorithmSpec spec;

  @override
  State<PathfindingPage> createState() => _PathfindingPageState();
}

class _PathfindingPageState extends State<PathfindingPage>
    with AppAppearanceAware {
  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );

  int _cols = 25;
  late int _rows;
  late int _start;
  late int _end;
  Set<int> _walls = <int>{};
  late List<PathFrame> _frames;
  bool _framesReady = false;

  bool _handMode = false;
  List<int> _manualPath = <int>[];
  bool _manualSolved = false;

  _DragMode _dragMode = _DragMode.none;

  @override
  void initState() {
    super.initState();
    _rows = _rowsFor(_cols);
    _start = _index(1, 1);
    _end = _index(_rows - 2, _cols - 2);
    _frames = <PathFrame>[_placeholderFrame()];
    _player.load(1);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  int _index(int r, int c) => r * _cols + c;

  static int _rowsFor(int cols) {
    final r = (cols * 0.6).round();
    return r.isOdd ? r : r + 1;
  }

  String _cellText(int cell) => '(${cell ~/ _cols}, ${cell % _cols})';

  PathFrame _placeholderFrame() {
    return PathFrame(
      visited: const <int>{},
      frontier: <int>{_start},
      path: const <int>[],
      codeLine: 0,
      note: '拖动空白格绘制或擦除墙壁，拖动绿色起点 / 红色终点可移动它们；点击“播放”或“下一步”开始搜索，也可以点“自己玩”手动画出路径。',
    );
  }

  List<PathFrame> _buildFrames() {
    return buildPathFrames(
      algorithm: widget.spec.algorithm,
      rows: _rows,
      cols: _cols,
      walls: _walls,
      start: _start,
      end: _end,
    );
  }

  void _resetManual() {
    _manualPath = <int>[_start];
    _manualSolved = false;
  }

  /// 网格状态变化后调用（必须在 setState 内）：重置手解路径并让动画帧失效。
  void _afterGridMutationLocked() {
    if (_handMode) _resetManual();
    _frames = <PathFrame>[_placeholderFrame()];
    _framesReady = false;
  }

  void _setWall(int cell, bool wall) {
    if (cell == _start || cell == _end) return;
    if (_walls.contains(cell) == wall) return;
    setState(() {
      if (wall) {
        _walls.add(cell);
      } else {
        _walls.remove(cell);
      }
      _afterGridMutationLocked();
    });
    _player.load(1);
  }

  void _moveMarker(int cell, {required bool isStart}) {
    final target = isStart ? _start : _end;
    final other = isStart ? _end : _start;
    if (cell == target || cell == other || _walls.contains(cell)) return;
    setState(() {
      if (isStart) {
        _start = cell;
      } else {
        _end = cell;
      }
      _afterGridMutationLocked();
    });
    _player.load(1);
  }

  void _onPanStart(int cell) {
    if (cell == _start) {
      _dragMode = _DragMode.start;
      return;
    }
    if (cell == _end) {
      _dragMode = _DragMode.end;
      return;
    }
    if (_walls.contains(cell)) {
      _dragMode = _DragMode.erase;
      _setWall(cell, false);
    } else {
      _dragMode = _DragMode.draw;
      _setWall(cell, true);
    }
  }

  void _onPanUpdate(int cell) {
    switch (_dragMode) {
      case _DragMode.none:
        return;
      case _DragMode.draw:
        _setWall(cell, true);
      case _DragMode.erase:
        _setWall(cell, false);
      case _DragMode.start:
        _moveMarker(cell, isStart: true);
      case _DragMode.end:
        _moveMarker(cell, isStart: false);
    }
  }

  void _onPanEnd() {
    _dragMode = _DragMode.none;
  }

  void _onTapCell(int cell) {
    if (_handMode) {
      _onManualTap(cell);
      return;
    }
    if (cell == _start || cell == _end) return;
    _setWall(cell, !_walls.contains(cell));
  }

  void _onManualTap(int cell) {
    if (_manualSolved) return;
    if (_walls.contains(cell)) return;
    if (cell == _manualPath.last) return;
    final existing = _manualPath.indexOf(cell);
    if (existing >= 0) {
      setState(() {
        _manualPath = _manualPath.sublist(0, existing + 1);
        _manualSolved = false;
      });
      return;
    }
    final cur = _manualPath.last;
    final distance =
        (cur % _cols - cell % _cols).abs() +
        (cur ~/ _cols - cell ~/ _cols).abs();
    if (distance != 1) return;
    setState(() {
      _manualPath.add(cell);
      if (cell == _end) _manualSolved = true;
    });
  }

  void _changeCols(int cols) {
    if (cols == _cols) return;
    setState(() {
      _cols = cols;
      _rows = _rowsFor(cols);
      _start = _index(1, 1);
      _end = _index(_rows - 2, _cols - 2);
      _walls = <int>{};
      _afterGridMutationLocked();
    });
    _player.load(1);
  }

  void _generateMaze() {
    setState(() {
      final maze = generateMaze(rows: _rows, cols: _cols, random: _random);
      _start = _index(1, 1);
      _end = _index(_rows - 2, _cols - 2);
      maze.remove(_start);
      maze.remove(_end);
      _walls = maze;
      _afterGridMutationLocked();
    });
    _player.load(1);
  }

  void _clearWalls() {
    setState(() {
      _walls = <int>{};
      _afterGridMutationLocked();
    });
    _player.load(1);
  }

  void _toggleHandMode() {
    setState(() {
      _handMode = !_handMode;
      if (_handMode) {
        _resetManual();
      } else {
        _manualPath = <int>[];
        _manualSolved = false;
      }
      _frames = <PathFrame>[_placeholderFrame()];
      _framesReady = false;
    });
    _player.load(1);
  }

  void _manualReset() {
    setState(_resetManual);
  }

  void _preparePlayback() {
    if (_framesReady) return;
    setState(() {
      _frames = _buildFrames();
      _framesReady = _frames.length > 1;
    });
    _player.load(_frames.length);
  }

  void _onPlayPause() {
    if (!_handMode && !_framesReady) {
      _preparePlayback();
    }
    _player.togglePlay();
  }

  void _onStepForward() {
    if (!_framesReady) {
      _preparePlayback();
    }
    _player.stepForward();
  }

  void _onReset() {
    if (_handMode) {
      _manualReset();
    } else {
      _player.reset();
    }
  }

  PathFrame _manualFrame() {
    final solved = _manualSolved;
    return PathFrame(
      visited: _manualPath.toSet(),
      frontier: const <int>{},
      path: solved ? List<int>.of(_manualPath) : const <int>[],
      current: _manualPath.isNotEmpty ? _manualPath.last : _start,
      found: solved,
      codeLine: 0,
      note: _manualNote(),
    );
  }

  String _manualNote() {
    if (_manualSolved) {
      return '到达终点！你用 ${_manualPath.length - 1} 步走通了路径，点击“重置手解”可以再来一次。';
    }
    if (_manualPath.length <= 1) {
      return '手解模式：从绿色起点出发，点击相邻的空格一步步走向红色终点；点击路径上已走过的格子可以回退。拖动仍可绘制墙壁。';
    }
    return '手解模式：已走 ${_manualPath.length - 1} 步，当前位置 ${_cellText(_manualPath.last)}，继续点击相邻空格前进，或点击旧格子回退。';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final frame = _handMode
            ? _manualFrame()
            : _frames[_player.index.clamp(0, _frames.length - 1)];
        final spec = widget.spec;
        final stepsText = frame.path.isNotEmpty
            ? '${frame.path.length - 1} 步'
            : '—';
        final currentText = frame.current == null
            ? '—'
            : _cellText(frame.current!);
        final noteAccent = _handMode
            ? (_manualSolved ? AppColors.tertiary : AppColors.secondary)
            : frame.found
            ? AppColors.tertiary
            : frame.done
            ? AppColors.error
            : null;
        final activeLine = _handMode ? 0 : frame.codeLine;

        return DemoPageScaffold(
          title: S.content('demo.name.${spec.id}', spec.name),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.route_rounded,
              trailing: DemoText(
                _handMode ? '$_rows × $_cols · 手解' : '$_rows × $_cols',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: AppColors.background.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: AppColors.outline.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: AspectRatio(
                          aspectRatio: _cols / _rows,
                          child: _PathGrid(
                            rows: _rows,
                            cols: _cols,
                            walls: _walls,
                            start: _start,
                            end: _end,
                            frame: frame,
                            handMode: _handMode,
                            onTapCell: _onTapCell,
                            onPanStartCell: _onPanStart,
                            onPanUpdateCell: _onPanUpdate,
                            onPanEnd: _onPanEnd,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note, accent: noteAccent),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.tertiary, '起点'),
                      (AppColors.error, '终点'),
                      (AppColors.warning, '边界'),
                      (AppColors.primary, '已访问'),
                      (AppColors.violet, '路径'),
                      (AppColors.textSecondary, '墙'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('已探索', '${frame.visited.length}'),
                      (spec.frontierLabel, '${frame.frontier.length}'),
                      ('路径长度', stepsText),
                      ('当前格', currentText),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.controls,
              icon: Icons.tune_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      DemoActionButton(
                        label: '迷宫',
                        icon: Icons.auto_awesome_mosaic_rounded,
                        onPressed: _generateMaze,
                      ),
                      DemoActionButton(
                        label: '清除',
                        icon: Icons.layers_clear_rounded,
                        onPressed: _clearWalls,
                      ),
                      DemoActionButton(
                        label: _handMode ? '退出自己玩' : '自己玩',
                        icon: Icons.touch_app_rounded,
                        filled: _handMode,
                        onPressed: _toggleHandMode,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (_handMode) ...[
                    DemoNoteBox(
                      text: _manualSolved
                          ? '你已手动画出到达终点的路径，共 ${_manualPath.length - 1} 步。'
                          : '点击与当前位置相邻的空格前进，点击已走过的格子后退；也可以拖动绘制墙壁改变路线。',
                      accent: _manualSolved
                          ? AppColors.tertiary
                          : AppColors.secondary,
                      icon: Icons.touch_app_rounded,
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: DemoActionButton(
                        label: '重置手解',
                        icon: Icons.restart_alt_rounded,
                        onPressed: _manualReset,
                      ),
                    ),
                  ] else
                    PlaybackBar(
                      isPlaying: _player.isPlaying,
                      canPlay: _framesReady ? _player.totalFrames > 1 : true,
                      canStepForward: _framesReady
                          ? _player.canStepForward
                          : true,
                      canStepBack: _player.canStepBack,
                      onPlayPause: _onPlayPause,
                      onStepForward: _onStepForward,
                      onStepBack: _player.stepBack,
                      onReset: _onReset,
                      onRandom: null,
                      speed: _player.speed,
                      onSpeedChanged: _player.setSpeed,
                      currentStep: _framesReady ? _player.index : 0,
                      totalSteps: _framesReady ? _player.totalSteps : 0,
                      showBack: true,
                      extra: LabeledSlider(
                        label: '网格规模',
                        value: _cols.toDouble(),
                        min: 13,
                        max: 31,
                        divisions: 9,
                        valueText: '$_cols 列',
                        width: 150,
                        onChanged: (value) {
                          final next = value.round();
                          if (next != _cols) _changeCols(next);
                        },
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            PseudoCodeCard(lines: spec.pseudo, activeLine: activeLine),
            const SizedBox(height: 12),
            ComplexityCard(info: spec.complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.${spec.id}', spec.name)),
              text: '${spec.tagline}。\n\n${spec.description}',
            ),
          ],
        );
      },
    );
  }
}

class _PathGrid extends StatelessWidget {
  const _PathGrid({
    required this.rows,
    required this.cols,
    required this.walls,
    required this.start,
    required this.end,
    required this.frame,
    required this.handMode,
    required this.onTapCell,
    required this.onPanStartCell,
    required this.onPanUpdateCell,
    required this.onPanEnd,
  });

  final int rows;
  final int cols;
  final Set<int> walls;
  final int start;
  final int end;
  final PathFrame frame;
  final bool handMode;
  final ValueChanged<int> onTapCell;
  final ValueChanged<int> onPanStartCell;
  final ValueChanged<int> onPanUpdateCell;
  final VoidCallback onPanEnd;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellW = constraints.maxWidth / cols;
        final cellH = constraints.maxHeight / rows;
        final cell = min(cellW, cellH);
        final gap = cell * 0.06;

        int cellAt(Offset position) {
          final c = (position.dx / cellW).floor().clamp(0, cols - 1);
          final r = (position.dy / cellH).floor().clamp(0, rows - 1);
          return r * cols + c;
        }

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) => onTapCell(cellAt(details.localPosition)),
          onPanStart: (details) =>
              onPanStartCell(cellAt(details.localPosition)),
          onPanUpdate: (details) =>
              onPanUpdateCell(cellAt(details.localPosition)),
          onPanEnd: (_) => onPanEnd(),
          onPanCancel: onPanEnd,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _PathGridPainter(
                      rows: rows,
                      cols: cols,
                      walls: walls,
                      visited: frame.visited,
                      frontier: frame.frontier,
                      path: frame.path,
                      current: frame.current,
                      found: frame.found,
                    ),
                  ),
                ),
                if (start != end)
                  Positioned(
                    left: (start % cols) * cellW + gap,
                    top: (start ~/ cols) * cellH + gap,
                    width: cellW - gap * 2,
                    height: cellH - gap * 2,
                    child: _PathMarker(
                      color: AppColors.tertiary,
                      iconColor: AppColors.onTertiary,
                      icon: Icons.play_arrow_rounded,
                      cell: cell,
                    ),
                  ),
                if (start != end)
                  Positioned(
                    left: (end % cols) * cellW + gap,
                    top: (end ~/ cols) * cellH + gap,
                    width: cellW - gap * 2,
                    height: cellH - gap * 2,
                    child: _PathMarker(
                      color: AppColors.error,
                      iconColor: AppColors.onError,
                      icon: Icons.flag_rounded,
                      cell: cell,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PathMarker extends StatelessWidget {
  const _PathMarker({
    required this.color,
    required this.iconColor,
    required this.icon,
    required this.cell,
  });

  final Color color;
  final Color iconColor;
  final IconData icon;
  final double cell;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(cell * 0.22),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.45),
            blurRadius: 5,
            spreadRadius: 0.5,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: cell * 0.68, color: iconColor),
    );
  }
}

class _PathGridPainter extends CustomPainter {
  const _PathGridPainter({
    required this.rows,
    required this.cols,
    required this.walls,
    required this.visited,
    required this.frontier,
    required this.path,
    required this.current,
    required this.found,
  });

  final int rows;
  final int cols;
  final Set<int> walls;
  final Set<int> visited;
  final Set<int> frontier;
  final List<int> path;
  final int? current;
  final bool found;

  @override
  void paint(Canvas canvas, Size size) {
    final cellW = size.width / cols;
    final cellH = size.height / rows;
    final cell = min(cellW, cellH);
    final gap = cell * 0.06;
    final radius = Radius.circular(cell * 0.22);
    final pathSet = path.toSet();

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = AppColors.background.withValues(alpha: 0.5),
    );

    final wallColor = AppColors.textSecondary.withValues(alpha: 0.4);
    final checkerColor = AppColors.surfaceHigh.withValues(alpha: 0.45);
    final visitedColor = AppColors.primary.withValues(alpha: 0.3);
    final frontierColor = AppColors.warning.withValues(alpha: 0.42);
    final pathColor = AppColors.violet.withValues(alpha: 0.68);

    // 先画非墙格子（含已访问、边界、路径），再画墙，最后画当前格高亮。
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final index = r * cols + c;
        if (walls.contains(index)) continue;
        Color color;
        if (pathSet.contains(index)) {
          color = pathColor;
        } else if (visited.contains(index)) {
          color = visitedColor;
        } else if (frontier.contains(index)) {
          color = frontierColor;
        } else {
          color = (r + c).isEven ? AppColors.surface : checkerColor;
        }
        final rect = Rect.fromLTWH(
          c * cellW + gap,
          r * cellH + gap,
          cellW - gap * 2,
          cellH - gap * 2,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, radius),
          Paint()..color = color,
        );
      }
    }

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final index = r * cols + c;
        if (!walls.contains(index)) continue;
        final rect = Rect.fromLTWH(
          c * cellW + gap,
          r * cellH + gap,
          cellW - gap * 2,
          cellH - gap * 2,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, radius),
          Paint()..color = wallColor,
        );
      }
    }

    if (current != null && walls.contains(current) == false) {
      final r = current! ~/ cols;
      final c = current! % cols;
      final rect = Rect.fromLTWH(
        c * cellW + gap,
        r * cellH + gap,
        cellW - gap * 2,
        cellH - gap * 2,
      );
      final ringColor = found ? AppColors.tertiary : AppColors.secondary;
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect.deflate(0.8), radius),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..color = ringColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PathGridPainter oldDelegate) => true;
}
