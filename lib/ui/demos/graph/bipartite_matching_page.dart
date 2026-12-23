import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class MatchingFrame {
  const MatchingFrame({
    required this.matchL,
    required this.matchR,
    required this.activeLeft,
    required this.activeRight,
    required this.activeEdge,
    required this.visitedRight,
    required this.codeLine,
    required this.note,
  });

  final List<int?> matchL;
  final List<int?> matchR;
  final int? activeLeft;
  final int? activeRight;
  final int? activeEdge;
  final Set<int> visitedRight;
  final int codeLine;
  final String note;
}

/// 二分图最大匹配演示：Kuhn 增广路算法。
class BipartiteMatchingPage extends StatefulWidget {
  const BipartiteMatchingPage({super.key});

  @override
  State<BipartiteMatchingPage> createState() => _BipartiteMatchingPageState();
}

class _BipartiteMatchingPageState extends State<BipartiteMatchingPage>
    with AppAppearanceAware {
  static const int _leftCount = 4;
  static const int _rightCount = 4;
  static const List<(int, int)> _edges = <(int, int)>[
    (0, 0),
    (0, 1),
    (1, 0),
    (1, 2),
    (2, 1),
    (2, 3),
    (3, 2),
  ];
  static const List<Offset> _positions = <Offset>[
    Offset(0.16, 0.12),
    Offset(0.16, 0.37),
    Offset(0.16, 0.63),
    Offset(0.16, 0.88),
    Offset(0.84, 0.12),
    Offset(0.84, 0.37),
    Offset(0.84, 0.63),
    Offset(0.84, 0.88),
  ];
  static const _pseudo = <String>[
    'matchL[] = null; matchR[] = null     // 初始无匹配',
    'for u in 左部所有顶点:',
    '  visitedR.clear()                   // 新一轮增广搜索',
    '  dfs(u):',
    '    for 每个邻接右顶点 v:',
    '      if v in visitedR: continue',
    '      visitedR.add(v)',
    '      if matchR[v] == null or dfs(matchR[v]):',
    '        matchL[u] = v; matchR[v] = u; return true',
    '    return false',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('Kuhn 算法', 'O(V · E)'),
      ComplexityEntry('Hopcroft-Karp', 'O(E · √V)'),
      ComplexityEntry('空间', 'O(V + E)'),
      ComplexityEntry('等价转化', '二分图匹配可化为最大流'),
    ],
    note: '二分图匹配要选出尽量多的不相交边，使每个顶点至多属于一条匹配边。Kuhn 算法依次为每个左部顶点寻找增广路：沿未匹配边走到右部，再沿匹配边回到左部，若最终到达未匹配的右顶点就翻转路径上的匹配状态。',
  );

  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late List<MatchingFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  int _edgeIndex(int l, int r) {
    for (var i = 0; i < _edges.length; i++) {
      if (_edges[i].$1 == l && _edges[i].$2 == r) return i;
    }
    return -1;
  }

  List<MatchingFrame> _buildFrames() {
    final matchL = List<int?>.filled(_leftCount, null);
    final matchR = List<int?>.filled(_rightCount, null);
    final frames = <MatchingFrame>[];
    frames.add(
      MatchingFrame(
        matchL: List<int?>.of(matchL),
        matchR: List<int?>.of(matchR),
        activeLeft: null,
        activeRight: null,
        activeEdge: null,
        visitedRight: const <int>{},
        codeLine: 0,
        note: '初始时匹配为空：4 个左部顶点与 4 个右部顶点都未匹配。',
      ),
    );
    for (var start = 0; start < _leftCount; start++) {
      final visitedR = <int>{};
      frames.add(
        MatchingFrame(
          matchL: List<int?>.of(matchL),
          matchR: List<int?>.of(matchR),
          activeLeft: start,
          activeRight: null,
          activeEdge: null,
          visitedRight: const <int>{},
          codeLine: 2,
          note: '为左部顶点 L$start 寻找增广路，清空本轮 visitedR 访问标记。',
        ),
      );

      bool dfs(int u) {
        for (final (l, r) in _edges) {
          if (l != u) continue;
          final edgeIdx = _edgeIndex(l, r);
          if (visitedR.contains(r)) {
            frames.add(
              MatchingFrame(
                matchL: List<int?>.of(matchL),
                matchR: List<int?>.of(matchR),
                activeLeft: u,
                activeRight: r,
                activeEdge: edgeIdx,
                visitedRight: Set<int>.of(visitedR),
                codeLine: 5,
                note: 'L$u 考虑边 L$u-R$r，但 R$r 本轮已经访问过，跳过避免重复搜索。',
              ),
            );
            continue;
          }
          visitedR.add(r);
          frames.add(
            MatchingFrame(
              matchL: List<int?>.of(matchL),
              matchR: List<int?>.of(matchR),
              activeLeft: u,
              activeRight: r,
              activeEdge: edgeIdx,
              visitedRight: Set<int>.of(visitedR),
              codeLine: 6,
              note: matchR[r] == null
                  ? 'L$u 沿未匹配边尝试 R$r：R$r 当前空闲，可以立即匹配。'
                  : 'L$u 沿未匹配边尝试 R$r：R$r 已与 L${matchR[r]} 匹配，尝试让 L${matchR[r]} 换到其他右顶点。',
            ),
          );
          final old = matchR[r];
          if (old == null || dfs(old)) {
            matchL[u] = r;
            matchR[r] = u;
            if (old != null && matchL[old] == r) {
              matchL[old] = null;
            }
            frames.add(
              MatchingFrame(
                matchL: List<int?>.of(matchL),
                matchR: List<int?>.of(matchR),
                activeLeft: u,
                activeRight: r,
                activeEdge: edgeIdx,
                visitedRight: Set<int>.of(visitedR),
                codeLine: 8,
                note: old == null
                    ? '匹配成功：把边 L$u-R$r 加入匹配。'
                    : '找到增广：L$old 已找到新的匹配，现在把 L$u-R$r 加入匹配。',
              ),
            );
            return true;
          }
        }
        frames.add(
          MatchingFrame(
            matchL: List<int?>.of(matchL),
            matchR: List<int?>.of(matchR),
            activeLeft: u,
            activeRight: null,
            activeEdge: null,
            visitedRight: Set<int>.of(visitedR),
            codeLine: 9,
            note: 'L$u 的所有候选右顶点都尝试失败，返回 false。',
          ),
        );
        return false;
      }

      final ok = dfs(start);
      frames.add(
        MatchingFrame(
          matchL: List<int?>.of(matchL),
          matchR: List<int?>.of(matchR),
          activeLeft: null,
          activeRight: null,
          activeEdge: null,
          visitedRight: const <int>{},
          codeLine: 1,
          note: ok
              ? 'L$start 成功匹配到 R${matchL[start]}；当前匹配数为 ${matchL.where((e) => e != null).length}。'
              : '以 L$start 为起点找不到增广路，匹配数保持 ${matchL.where((e) => e != null).length}。',
        ),
      );
    }
    final matched = matchL.where((e) => e != null).length;
    frames.add(
      MatchingFrame(
        matchL: List<int?>.of(matchL),
        matchR: List<int?>.of(matchR),
        activeLeft: null,
        activeRight: null,
        activeEdge: null,
        visitedRight: const <int>{},
        codeLine: 1,
        note:
            '所有左部顶点处理完毕：最大匹配数为 $matched，匹配方案为 ${List<String>.generate(_leftCount, (i) => matchL[i] == null ? 'L$i-∅' : 'L$i-R${matchL[i]}').join(', ')}。',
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
        final matchedLeft = <int>{
          for (var i = 0; i < _leftCount; i++)
            if (frame.matchL[i] != null) i,
        };
        final matchedRight = <int>{
          for (var i = 0; i < _rightCount; i++)
            if (frame.matchR[i] != null) i,
        };
        final nodes = <LabNode>[
          for (var i = 0; i < _leftCount; i++)
            LabNode(
              label: 'L$i',
              border: frame.activeLeft == i
                  ? AppColors.primary
                  : matchedLeft.contains(i)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: frame.activeLeft == i
                  ? AppColors.primary.withValues(alpha: 0.24)
                  : matchedLeft.contains(i)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : AppColors.surfaceHigh,
            ),
          for (var j = 0; j < _rightCount; j++)
            LabNode(
              label: 'R$j',
              border: frame.activeRight == j
                  ? AppColors.orange
                  : matchedRight.contains(j)
                  ? AppColors.tertiary
                  : AppColors.outline,
              fill: frame.activeRight == j
                  ? AppColors.orange.withValues(alpha: 0.22)
                  : matchedRight.contains(j)
                  ? AppColors.tertiary.withValues(alpha: 0.18)
                  : AppColors.surfaceHigh,
            ),
        ];
        final edges = <LabEdge>[];
        for (var i = 0; i < _edges.length; i++) {
          final (l, r) = _edges[i];
          final isMatched = frame.matchL[l] == r;
          final isActive = frame.activeEdge == i;
          final isVisitedPath =
              frame.activeRight == r && frame.visitedRight.contains(r);
          edges.add(
            LabEdge(
              from: l,
              to: _leftCount + r,
              color: isActive
                  ? AppColors.primary
                  : isMatched
                  ? AppColors.tertiary
                  : isVisitedPath
                  ? AppColors.orange
                  : AppColors.outline,
              width: isActive
                  ? 3
                  : isMatched
                  ? 3
                  : isVisitedPath
                  ? 1.8
                  : 1.2,
              dashed: !isMatched && !isActive,
            ),
          );
        }
        final matchedCount = frame.matchL.where((e) => e != null).length;
        return DemoPageScaffold(
          title: S.content('demo.name.bipartite-matching', '二分图匹配'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.hub_rounded,
              trailing: DemoText(
                '匹配数 = $matchedCount / 4',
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
                    height: 300,
                    nodeRadius: 17,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.tertiary, '已匹配边'),
                      (AppColors.primary, '正在检查的边'),
                      (AppColors.orange, '本轮已访问的右顶点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('已匹配边数', '$matchedCount'),
                      ('左部顶点', '$_leftCount'),
                      ('右部顶点', '$_rightCount'),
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
                S.content('demo.name.bipartite-matching', '二分图匹配'),
              ),
              text: '二分图匹配把左部与右部顶点两两配对，每个顶点最多使用一次。Kuhn 算法对每个左部顶点做一次增广路 DFS，通过不断翻转路径上的匹配边扩大匹配集合；也可以用最大流算法求解。',
            ),
          ],
        );
      },
    );
  }
}
