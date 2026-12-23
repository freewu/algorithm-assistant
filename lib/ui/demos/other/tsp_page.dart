import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class TspFrame {
  const TspFrame({
    required this.mask,
    required this.last,
    required this.nextLast,
    required this.dpRow,
    required this.cost,
    required this.bestTour,
    required this.bestCost,
    required this.codeLine,
    required this.note,
  });

  final int mask;
  final int? last;
  final int? nextLast;
  final List<int> dpRow;
  final int? cost;
  final List<int> bestTour;
  final int? bestCost;
  final int codeLine;
  final String note;
}

/// 旅行商问题（TSP）演示：状态压缩 DP（Held-Karp 算法）。
class TspPage extends StatefulWidget {
  const TspPage({super.key});

  @override
  State<TspPage> createState() => _TspPageState();
}

class _TspPageState extends State<TspPage> with AppAppearanceAware {
  static const int _n = 4;
  static const int _inf = 99999;
  static const List<List<int>> _dist = <List<int>>[
    <int>[0, 4, 8, 9],
    <int>[4, 0, 7, 3],
    <int>[8, 7, 0, 5],
    <int>[9, 3, 5, 0],
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.2, 0.2),
    Offset(0.8, 0.2),
    Offset(0.8, 0.82),
    Offset(0.2, 0.82),
  ];
  static const _pseudo = <String>[
    '// dp[mask][last]：从城市 0 出发，访问过 mask，最后停在 last 的最小花费',
    'dp[1 << 0][0] = 0; 其余为 ∞',
    'for mask in 包含城市 0 的所有子集:',
    '  for last in mask:',
    '    for nxt 不在 mask 中:',
    '      newCost = dp[mask][last] + dist[last][nxt]',
    '      if newCost < dp[mask | (1<<nxt)][nxt]: 更新 dp 与 parent',
    'answer = min over last: dp[ALL][last] + dist[last][0]',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('时间', 'O(n² · 2ⁿ)'),
      ComplexityEntry('空间', 'O(n · 2ⁿ)'),
      ComplexityEntry('状态数', 'n · 2ⁿ'),
      ComplexityEntry('对比', '暴力枚举 O(n!)；本题 n = 4'),
    ],
    note: '旅行商问题求访问所有城市恰好一次并回到起点的最短回路，是经典 NP-hard 问题。Held-Karp 算法用二进制位掩码表示已访问城市集合，把状态压缩为 dp[mask][last]，在 O(n²·2ⁿ) 时间内求解。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 0.8,
  );
  late List<TspFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  List<TspFrame> _buildFrames() {
    final size = 1 << _n;
    final dp = List<List<int>>.generate(
      size,
      (_) => List<int>.filled(_n, _inf),
    );
    final parent = List<List<int>>.generate(
      size,
      (_) => List<int>.filled(_n, -1),
    );
    final frames = <TspFrame>[];
    dp[1][0] = 0;
    frames.add(
      TspFrame(
        mask: 1,
        last: 0,
        nextLast: null,
        dpRow: List<int>.of(dp[1]),
        cost: 0,
        bestTour: const <int>[],
        bestCost: null,
        codeLine: 1,
        note: '初始化：只有城市 0 自身时 dp[0001][0] = 0，其余状态为 ∞。',
      ),
    );
    for (var mask = 1; mask < size; mask++) {
      if ((mask & 1) == 0) continue;
      for (var last = 0; last < _n; last++) {
        if ((mask & (1 << last)) == 0) continue;
        if (dp[mask][last] >= _inf) continue;
        for (var nxt = 1; nxt < _n; nxt++) {
          if ((mask & (1 << nxt)) != 0) continue;
          final newMask = mask | (1 << nxt);
          final newCost = dp[mask][last] + _dist[last][nxt];
          if (newCost < dp[newMask][nxt]) {
            dp[newMask][nxt] = newCost;
            parent[newMask][nxt] = last;
            frames.add(
              TspFrame(
                mask: mask,
                last: last,
                nextLast: nxt,
                dpRow: List<int>.of(dp[mask]),
                cost: newCost,
                bestTour: const <int>[],
                bestCost: null,
                codeLine: 6,
                note:
                    '从状态 mask=${_maskLabel(mask)}, last=$last 出发，尝试访问城市 $nxt：花费 $newCost，更新 dp[${_maskLabel(newMask)}][$nxt] = $newCost。',
              ),
            );
          }
        }
      }
    }
    final full = size - 1;
    var bestCost = _inf;
    var bestLast = 0;
    for (var last = 1; last < _n; last++) {
      final total = dp[full][last] + _dist[last][0];
      if (total < bestCost) {
        bestCost = total;
        bestLast = last;
      }
    }
    final tour = <int>[];
    var curMask = full;
    var curLast = bestLast;
    tour.add(curLast);
    while (curLast != 0) {
      final prev = parent[curMask][curLast];
      if (prev < 0) break;
      curMask ^= 1 << curLast;
      curLast = prev;
      if (curLast != 0) tour.add(curLast);
    }
    final ordered = <int>[0, ...tour.reversed, 0];
    frames.add(
      TspFrame(
        mask: full,
        last: bestLast,
        nextLast: 0,
        dpRow: List<int>.of(dp[full]),
        cost: bestCost,
        bestTour: ordered,
        bestCost: bestCost,
        codeLine: 7,
        note:
            '枚举所有状态完成：最优回路为 ${ordered.map((e) => '城市 $e').join(' → ')}，最短总花费 = $bestCost。',
      ),
    );
    return frames;
  }

  String _maskLabel(int mask) =>
      List<String>.generate(_n, (i) => '${(mask >> (_n - 1 - i)) & 1}').join();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final tourEdges = <(int, int)>{};
        if (frame.bestTour.length > 1) {
          for (var i = 0; i < frame.bestTour.length - 1; i++) {
            final a = frame.bestTour[i];
            final b = frame.bestTour[i + 1];
            tourEdges.add((a < b ? a : b, a < b ? b : a));
          }
        }
        final nodes = <LabNode>[
          for (var i = 0; i < _n; i++)
            LabNode(
              label: '$i',
              border: frame.last == i
                  ? AppColors.primary
                  : frame.bestTour.contains(i)
                  ? AppColors.tertiary
                  : (frame.mask & (1 << i)) != 0
                  ? AppColors.secondary
                  : AppColors.outline,
              fill: frame.last == i
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : frame.bestTour.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : (frame.mask & (1 << i)) != 0
                  ? AppColors.secondary.withValues(alpha: 0.16)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[];
        for (var i = 0; i < _n; i++) {
          for (var j = i + 1; j < _n; j++) {
            final isTour = tourEdges.contains((i, j));
            final isActive =
                (frame.last == i && frame.nextLast == j) ||
                (frame.last == j && frame.nextLast == i);
            edges.add(
              LabEdge(
                from: i,
                to: j,
                label: '${_dist[i][j]}',
                color: isTour
                    ? AppColors.tertiary
                    : isActive
                    ? AppColors.primary
                    : AppColors.outline,
                width: isTour
                    ? 3.2
                    : isActive
                    ? 2.8
                    : 1.1,
                dashed: !isTour && !isActive,
              ),
            );
          }
        }
        final maskBits = List<String>.generate(
          _n,
          (i) => (frame.mask >> (_n - 1 - i)) & 1 == 1 ? '1' : '0',
        );
        return DemoPageScaffold(
          title: S.content('demo.name.tsp', '旅行商问题'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.route_outlined,
              trailing: DemoText(
                'mask = ${_maskLabel(frame.mask)}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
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
                    nodeRadius: 18,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 120,
                        child: LabDataStrip(
                          values: maskBits,
                          labels: const <String>['3', '2', '1', '0'],
                          cellWidth: 26,
                          cellHeight: 34,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: LabDataStrip(
                          values: frame.dpRow
                              .map((e) => e >= _inf ? '∞' : '$e')
                              .toList(),
                          labels: List<String>.generate(_n, (i) => 'dp[·][$i]'),
                          active: frame.last == null
                              ? const <int>{}
                              : <int>{frame.last!},
                          selected: frame.nextLast == null
                              ? const <int>{}
                              : <int>{frame.nextLast!},
                          cellWidth: 52,
                          cellHeight: 38,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.secondary, '当前 mask 已访问城市'),
                      (AppColors.primary, '当前 last / 正在尝试的转移'),
                      (AppColors.tertiary, '最优回路'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('当前状态花费', frame.cost == null ? '—' : '${frame.cost}'),
                      (
                        '最优回路花费',
                        frame.bestCost == null ? '—' : '${frame.bestCost}',
                      ),
                      (
                        '当前 dp[mask]',
                        frame.dpRow
                            .map((e) => e >= _inf ? '∞' : '$e')
                            .join(' / '),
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
              title: S.aboutTitle(S.content('demo.name.tsp', '旅行商问题')),
              text: '旅行商问题（TSP）要在完全图中找一条经过每个城市恰好一次并回到起点的最小权回路。Held-Karp 状态压缩 DP 用 mask 记录已访问城市集合、last 记录当前所在城市，从小集合递推到全集，复杂度 O(n²·2ⁿ)。',
            ),
          ],
        );
      },
    );
  }
}
