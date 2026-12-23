import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

class HanoiFrame {
  const HanoiFrame({
    required this.rods,
    required this.moves,
    required this.codeLine,
    required this.note,
    this.disk,
    this.fromRod,
    this.toRod,
  });

  /// 三根柱子上的圆盘，从底到顶排列（值为圆盘大小 1..n）。
  final List<List<int>> rods;
  final int moves;
  final int codeLine;
  final String note;
  final int? disk;
  final int? fromRod;
  final int? toRod;
}

/// 汉诺塔可视化：递归求解 2ⁿ-1 步。
class HanoiPage extends StatefulWidget {
  const HanoiPage({super.key});

  @override
  State<HanoiPage> createState() => _HanoiPageState();
}

class _HanoiPageState extends State<HanoiPage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'hanoi(n, from, to, aux):',
    '  if n == 0: return',
    '  hanoi(n - 1, from, aux, to)      // 先把上面 n-1 个盘移到辅助柱',
    '  move disk n: from → to           // 移动最大的盘到目标柱',
    '  hanoi(n - 1, aux, to, from)      // 再把 n-1 个盘从辅助柱移到目标柱',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('时间复杂度', 'O(2ⁿ)'),
      ComplexityEntry('最少移动次数', '2ⁿ - 1'),
      ComplexityEntry('递归深度', 'O(n)'),
      ComplexityEntry('空间（递归栈）', 'O(n)'),
    ],
    note: '递推关系 T(n) = 2T(n-1) + 1，解得 T(n) = 2ⁿ - 1。n=6 时最少需要 63 步，每增加一个圆盘移动次数几乎翻倍。',
  );

  static const _rodNames = ['A', 'B', 'C'];
  static const _rodRoles = ['起点', '辅助', '目标'];

  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late int _disks;
  late List<HanoiFrame> _frames;

  @override
  void initState() {
    super.initState();
    _disks = 3;
    _frames = _buildFrames(_disks);
    _player.load(_frames.length);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  List<HanoiFrame> _buildFrames(int n) {
    final rods = <List<int>>[
      List<int>.generate(n, (i) => n - i),
      <int>[],
      <int>[],
    ];
    final frames = <HanoiFrame>[
      HanoiFrame(
        rods: rods.map(List<int>.of).toList(),
        moves: 0,
        codeLine: 0,
        note: '初始状态：$n 个圆盘按“小盘在上”叠在 A 柱。目标把它们全部移到 C 柱，最少需要 ${(1 << n) - 1} 步。',
      ),
    ];
    var moves = 0;

    void move(int from, int to) {
      final disk = rods[from].removeLast();
      rods[to].add(disk);
      moves++;
      frames.add(
        HanoiFrame(
          rods: rods.map(List<int>.of).toList(),
          moves: moves,
          disk: disk,
          fromRod: from,
          toRod: to,
          codeLine: 3,
          note:
              '第 $moves 步：把圆盘 $disk 从 ${_rodNames[from]} 柱移到 ${_rodNames[to]} 柱（小盘永远不能压在大盘上）。',
        ),
      );
    }

    void solve(int count, int from, int to, int aux) {
      if (count == 0) return;
      solve(count - 1, from, aux, to);
      move(from, to);
      solve(count - 1, aux, to, from);
    }

    solve(n, 0, 2, 1);
    return frames;
  }

  void _changeDisks(int count) {
    final next = count.clamp(1, 6);
    if (next == _disks) return;
    setState(() {
      _disks = next;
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
        final minMoves = (1 << _disks) - 1;
        return DemoPageScaffold(
          title: S.content('demo.name.hanoi', '汉诺塔可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.layers_outlined,
              trailing: DemoText(
                'n = $_disks',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _HanoiView(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, '本次移动'),
                      (AppColors.primary, '起点 A'),
                      (AppColors.secondary, '辅助 B'),
                      (AppColors.tertiary, '目标 C'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('圆盘数', '$_disks'),
                      ('最少步数', '$minMoves'),
                      ('已移动', '${frame.moves}'),
                      ('当前步', '$index / ${_player.totalSteps}'),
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
                  label: '圆盘数',
                  value: _disks.toDouble(),
                  min: 1,
                  max: 6,
                  divisions: 5,
                  valueText: '$_disks',
                  onChanged: (value) => _changeDisks(value.round()),
                ),
              ),
            ),
            const SizedBox(height: 12),
            PseudoCodeCard(lines: _pseudo, activeLine: frame.codeLine),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.hanoi', '汉诺塔')),
              text: '汉诺塔源于印度古老传说：要把套在 A 柱上的 n 个大小不同的圆盘移到 C 柱，每次只能移动一个圆盘，且任何时候小盘都不能放在大盘之上。递归思路是先把上面 n-1 个盘借助目标柱移到辅助柱，移动最大的盘到目标柱，再把 n-1 个盘移到目标柱。',
            ),
          ],
        );
      },
    );
  }
}

Color _hanoiRodColor(int rod) {
  switch (rod) {
    case 0:
      return AppColors.primary;
    case 1:
      return AppColors.secondary;
    default:
      return AppColors.tertiary;
  }
}

Color _hanoiDiskColor(int disk) {
  final colors = <Color>[
    AppColors.primary,
    AppColors.secondary,
    AppColors.tertiary,
    AppColors.warning,
    AppColors.orange,
    AppColors.violet,
  ];
  return colors[(disk - 1) % colors.length];
}

class _HanoiView extends StatelessWidget {
  const _HanoiView({required this.frame});

  final HanoiFrame frame;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var rod = 0; rod < 3; rod++)
            Expanded(
              child: _HanoiPeg(
                disks: frame.rods[rod],
                rod: rod,
                isFrom: frame.fromRod == rod,
                isTo: frame.toRod == rod,
                movedDisk: frame.disk,
              ),
            ),
        ],
      ),
    );
  }
}

class _HanoiPeg extends StatelessWidget {
  const _HanoiPeg({
    required this.disks,
    required this.rod,
    required this.isFrom,
    required this.isTo,
    required this.movedDisk,
  });

  final List<int> disks;
  final int rod;
  final bool isFrom;
  final bool isTo;
  final int? movedDisk;

  @override
  Widget build(BuildContext context) {
    final color = _hanoiRodColor(rod);
    final active = isFrom || isTo;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      padding: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: active
            ? (isTo ? AppColors.tertiary : AppColors.warning).withValues(
                alpha: 0.08,
              )
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: active
              ? (isTo ? AppColors.tertiary : AppColors.warning).withValues(
                  alpha: 0.5,
                )
              : Colors.transparent,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 176,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  width: 5,
                  height: 154,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  verticalDirection: VerticalDirection.up,
                  children: [
                    for (final disk in disks)
                      _HanoiDisk(
                        disk: disk,
                        maxDisks: 6,
                        highlighted: movedDisk == disk && active,
                      ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 118,
            height: 7,
            decoration: BoxDecoration(
              color: color.withValues(alpha: active ? 0.85 : 0.45),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 6),
          DemoText(
            '${_HanoiPageState._rodNames[rod]} · ${_HanoiPageState._rodRoles[rod]}',
            style: TextStyle(
              color: active ? color : AppColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (disks.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: DemoText(
                '顶盘 ${disks.last}',
                style: TextStyle(
                  color: AppColors.textSecondary.withValues(alpha: 0.85),
                  fontSize: 9.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HanoiDisk extends StatelessWidget {
  const _HanoiDisk({
    required this.disk,
    required this.maxDisks,
    required this.highlighted,
  });

  final int disk;
  final int maxDisks;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final color = _hanoiDiskColor(disk);
    final width = 30.0 + (disk / maxDisks) * 52.0;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: width.clamp(30.0, 84.0).toDouble(),
      height: 17,
      margin: const EdgeInsets.only(top: 1),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: highlighted ? 0.42 : 0.22),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: color.withValues(alpha: highlighted ? 1 : 0.72),
          width: highlighted ? 1.8 : 1,
        ),
        boxShadow: [
          if (highlighted)
            BoxShadow(
              color: AppColors.warning.withValues(alpha: 0.5),
              blurRadius: 9,
              spreadRadius: 1,
            ),
        ],
      ),
      child: DemoText(
        '$disk',
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
