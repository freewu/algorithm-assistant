import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class ConvexHullFrame {
  const ConvexHullFrame({
    required this.stack,
    required this.hull,
    required this.active,
    required this.popped,
    required this.upper,
    required this.cross,
    required this.codeLine,
    required this.note,
  });

  final List<int> stack;
  final List<int> hull;
  final int? active;
  final int? popped;
  final bool upper;
  final int? cross;
  final int codeLine;
  final String note;
}

/// 凸包演示：Andrew 单调链算法（按 x 排序后分别求上下凸壳）。
class ConvexHullPage extends StatefulWidget {
  const ConvexHullPage({super.key});

  @override
  State<ConvexHullPage> createState() => _ConvexHullPageState();
}

class _ConvexHullPageState extends State<ConvexHullPage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    '把点按 (x, y) 排序，去除重复点',
    '// 求下凸壳',
    'for p in sorted_points:',
    '  while stack.size >= 2 and cross(stack[-2], stack[-1], p) <= 0:',
    '    stack.pop()',
    '  stack.push(p)',
    '// 求上凸壳：从右往左重复同样的过程',
    '合并上下凸壳并去掉首尾重复点，得到逆时针凸包',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('Andrew 单调链', 'O(n log n)'),
      ComplexityEntry('Jarvis 步进法', 'O(n · h)'),
      ComplexityEntry('空间', 'O(n)'),
      ComplexityEntry('关键操作', '叉积判断转向'),
    ],
    note: '凸包是包含所有点的最小凸多边形。Andrew 单调链先按坐标排序，再用栈分别维护下凸壳与上凸壳：当新点使得栈顶三点叉积 ≤ 0 时弹出栈顶，保证每个拐角都向左转，最后合并得到完整凸包。',
  );

  final Random _random = Random();
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late List<(int, int)> _points;
  late List<ConvexHullFrame> _frames;

  @override
  void initState() {
    super.initState();
    _points = const <(int, int)>[
      (1, 2),
      (3, 1),
      (5, 3),
      (6, 1),
      (8, 4),
      (7, 7),
      (4, 6),
      (2, 5),
      (5, 5),
    ];
    _rebuild();
  }

  int _cross((int, int) a, (int, int) b, (int, int) c) {
    return (b.$1 - a.$1) * (c.$2 - a.$2) - (b.$2 - a.$2) * (c.$1 - a.$1);
  }

  void _rebuild() {
    final sorted = List<int>.generate(_points.length, (i) => i)
      ..sort((a, b) {
        final p = _points[a];
        final q = _points[b];
        return p.$1 != q.$1 ? p.$1.compareTo(q.$1) : p.$2.compareTo(q.$2);
      });
    final frames = <ConvexHullFrame>[
      ConvexHullFrame(
        stack: const <int>[],
        hull: const <int>[],
        active: null,
        popped: null,
        upper: false,
        cross: null,
        codeLine: 0,
        note:
            '把 ${_points.length} 个点按 x 坐标升序（x 相同按 y 升序）排序，得到处理顺序：${sorted.map((i) => 'P$i').join(' → ')}。',
      ),
    ];
    final lower = <int>[];
    for (final p in sorted) {
      while (lower.length >= 2) {
        final a = lower[lower.length - 2];
        final b = lower[lower.length - 1];
        final cr = _cross(_points[a], _points[b], _points[p]);
        if (cr > 0) break;
        lower.removeLast();
        frames.add(
          ConvexHullFrame(
            stack: List<int>.of(lower),
            hull: const <int>[],
            active: p,
            popped: b,
            upper: false,
            cross: cr,
            codeLine: 4,
            note: '加入 P$p：cross(P$a, P$b, P$p) = $cr ≤ 0，不是左转，弹出栈顶 P$b。',
          ),
        );
      }
      lower.add(p);
      frames.add(
        ConvexHullFrame(
          stack: List<int>.of(lower),
          hull: const <int>[],
          active: p,
          popped: null,
          upper: false,
          cross: null,
          codeLine: 5,
          note: '把 P$p 压入下凸壳栈，当前下凸壳为 ${lower.map((i) => 'P$i').join(' → ')}。',
        ),
      );
    }
    // 上凸壳：从右向左重复同样的单调栈过程。
    final upper = <int>[];
    for (final p in sorted.reversed) {
      while (upper.length >= 2) {
        final a = upper[upper.length - 2];
        final b = upper[upper.length - 1];
        final cr = _cross(_points[a], _points[b], _points[p]);
        if (cr > 0) break;
        upper.removeLast();
        frames.add(
          ConvexHullFrame(
            stack: List<int>.of(upper),
            hull: const <int>[],
            active: p,
            popped: b,
            upper: true,
            cross: cr,
            codeLine: 4,
            note: '上凸壳加入 P$p：cross(P$a, P$b, P$p) = $cr ≤ 0，弹出栈顶 P$b。',
          ),
        );
      }
      upper.add(p);
      frames.add(
        ConvexHullFrame(
          stack: List<int>.of(upper),
          hull: const <int>[],
          active: p,
          popped: null,
          upper: true,
          cross: null,
          codeLine: 5,
          note: '把 P$p 压入上凸壳栈，当前上凸壳为 ${upper.map((i) => 'P$i').join(' → ')}。',
        ),
      );
    }
    final hull = <int>[
      ...lower.sublist(0, max(0, lower.length - 1)),
      ...upper.sublist(0, max(0, upper.length - 1)),
    ];
    frames.add(
      ConvexHullFrame(
        stack: const <int>[],
        hull: hull,
        active: null,
        popped: null,
        upper: true,
        cross: null,
        codeLine: 7,
        note:
            '合并上下凸壳并去掉重复端点，得到凸包（逆时针）：${hull.map((i) => 'P$i').join(' → ')}，共 ${hull.length} 个顶点。',
      ),
    );
    _frames = frames;
    _player.load(_frames.length);
  }

  void _randomPoints() {
    final set = <(int, int)>{};
    while (set.length < 8) {
      set.add((_random.nextInt(9) + 1, _random.nextInt(8) + 1));
    }
    _points = set.toList();
    setState(_rebuild);
  }

  void _reset() {
    _points = const <(int, int)>[
      (1, 2),
      (3, 1),
      (5, 3),
      (6, 1),
      (8, 4),
      (7, 7),
      (4, 6),
      (2, 5),
      (5, 5),
    ];
    setState(_rebuild);
  }

  Offset _normalized((int, int) p) =>
      Offset(0.08 + p.$1 / 10 * 0.84, 0.9 - p.$2 / 8 * 0.8);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final chain = frame.stack;
        final hullEdges = <(int, int)>{};
        if (frame.hull.isNotEmpty) {
          for (var i = 0; i < frame.hull.length; i++) {
            final a = frame.hull[i];
            final b = frame.hull[(i + 1) % frame.hull.length];
            hullEdges.add((a < b ? a : b, a < b ? b : a));
          }
        } else {
          for (var i = 0; i + 1 < chain.length; i++) {
            final a = chain[i];
            final b = chain[i + 1];
            hullEdges.add((a < b ? a : b, a < b ? b : a));
          }
        }
        final activeSet = <int>{
          ...chain,
          ...frame.hull,
          if (frame.active != null) frame.active!,
        };
        final nodes = <LabNode>[
          for (var i = 0; i < _points.length; i++)
            LabNode(
              label: '$i',
              border: frame.active == i
                  ? AppColors.primary
                  : frame.popped == i
                  ? AppColors.error
                  : activeSet.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: frame.active == i
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : frame.popped == i
                  ? AppColors.error.withValues(alpha: 0.18)
                  : activeSet.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[];
        for (var i = 0; i < _points.length; i++) {
          for (var j = i + 1; j < _points.length; j++) {
            if (!hullEdges.contains((i, j))) continue;
            edges.add(
              LabEdge(
                from: i,
                to: j,
                color: frame.hull.isNotEmpty
                    ? AppColors.tertiary
                    : AppColors.primary,
                width: frame.hull.isNotEmpty ? 2.8 : 2.2,
              ),
            );
          }
        }
        return DemoPageScaffold(
          title: S.content('demo.name.convex-hull', '凸包'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.pentagon_outlined,
              trailing: DemoText(
                frame.upper ? '上凸壳' : '下凸壳',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabGraphView(
                    positions: _points.map(_normalized).toList(),
                    nodes: nodes,
                    edges: edges,
                    height: 280,
                    nodeRadius: 15,
                  ),
                  const SizedBox(height: 10),
                  if (frame.stack.isNotEmpty)
                    LabDataStrip(
                      values: frame.stack.map((e) => 'P$e').toList(),
                      labels: List<String>.generate(
                        frame.stack.length,
                        (i) => i == frame.stack.length - 1 ? 'top' : '',
                      ),
                      active: frame.active == null
                          ? const <int>{}
                          : <int>{frame.stack.indexOf(frame.active!)},
                      cellWidth: 44,
                      cellHeight: 34,
                    ),
                  if (frame.stack.isNotEmpty) const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前处理 / 弹出的点'),
                      (AppColors.error, '被弹出栈的点'),
                      (AppColors.tertiary, '凸壳上的点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('点的总数', '${_points.length}'),
                      (
                        '栈 / 凸包顶点数',
                        '${frame.hull.isNotEmpty ? frame.hull.length : frame.stack.length}',
                      ),
                      ('叉积', frame.cross == null ? '—' : '${frame.cross}'),
                      ('当前步', '$index / ${_player.totalSteps}'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.operations,
              icon: Icons.touch_app_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      DemoActionButton(
                        label: '随机点集',
                        icon: Icons.casino_outlined,
                        filled: true,
                        onPressed: _randomPoints,
                      ),
                      DemoActionButton(
                        label: '重置',
                        icon: Icons.restart_alt_rounded,
                        onPressed: _reset,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  PlaybackBar(
                    isPlaying: _player.isPlaying,
                    canPlay: _player.totalFrames > 1,
                    canStepForward: _player.canStepForward,
                    canStepBack: _player.canStepBack,
                    onPlayPause: _player.togglePlay,
                    onStepForward: _player.stepForward,
                    onStepBack: _player.stepBack,
                    onReset: () => _player.jumpTo(0),
                    onRandom: _randomPoints,
                    speed: _player.speed,
                    onSpeedChanged: _player.setSpeed,
                    currentStep: index,
                    totalSteps: _player.totalSteps,
                    showBack: true,
                  ),
                ],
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
              title: S.aboutTitle(S.content('demo.name.convex-hull', '凸包')),
              text: '凸包（Convex Hull）是包含给定点集的最小凸多边形。Andrew 单调链先按坐标排序，再分别从左到右、从右到左用叉积维护下凸壳与上凸壳，时间 O(n log n)，是计算几何的基础算法。',
            ),
          ],
        );
      },
    );
  }
}
