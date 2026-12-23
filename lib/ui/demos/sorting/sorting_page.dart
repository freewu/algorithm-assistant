import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import 'sorting_models.dart';
import '../widgets/demo_text.dart';

/// 排序算法演示页：六种排序算法共用同一套可视化与播放控制。
class SortingPage extends StatefulWidget {
  const SortingPage({super.key, required this.spec});

  final SortSpec spec;

  @override
  State<SortingPage> createState() => _SortingPageState();
}

class _SortingPageState extends State<SortingPage> with AppAppearanceAware {
  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late final TextEditingController _custom = TextEditingController();

  late int _size;
  late List<int> _initialValues;
  late List<SortFrame> _frames;

  @override
  void initState() {
    super.initState();
    _size = (currentSettings?.demoSize ?? SettingsController.defaultDemoSize)
        .clamp(8, 40);
    _loadNewArray(_size);
  }

  @override
  void dispose() {
    _player.dispose();
    _custom.dispose();
    super.dispose();
  }

  void _loadNewArray(int size) {
    _size = size;
    _initialValues = randomSortArray(size, _random);
    _rebuildFrames();
  }

  void _rebuildFrames() {
    _frames = widget.spec.buildFrames(_initialValues);
    _player.load(_frames.length);
  }

  void _randomize() {
    setState(() => _loadNewArray(_size));
  }

  void _resetRun() {
    setState(_rebuildFrames);
  }

  void _changeSize(int size) {
    final next = size.clamp(8, 40);
    if (next == _size && _frames.isNotEmpty) return;
    setState(() => _loadNewArray(next));
  }

  void _applyCustom() {
    final parsed = <int>[];
    for (final token in _custom.text.split(RegExp(r'[\s,，]+'))) {
      if (token.isEmpty) continue;
      final value = int.tryParse(token);
      if (value == null) continue;
      parsed.add(value);
    }
    if (parsed.length < 2 || parsed.length > 40) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: DemoText('请输入 2 ~ 40 个有效整数')));
      return;
    }
    setState(() {
      _size = parsed.length;
      _initialValues = parsed;
      _rebuildFrames();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final totalSteps = _player.totalSteps;
        return DemoPageScaffold(
          title: S.content('demo.name.${widget.spec.id}', widget.spec.name),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.bar_chart_rounded,
              trailing: DemoText(
                'n = ${frame.values.length}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SortBars(frame: frame),
                  if (frame.merge != null) ...[
                    const SizedBox(height: 10),
                    _MergeAuxView(aux: frame.merge!),
                  ],
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceHigh,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.outline.withValues(alpha: 0.8),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 14,
                            color: AppColors.secondary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: DemoText(
                              frame.note,
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  LegendRow(
                    items: [
                      (AppColors.warning, '比较'),
                      (AppColors.orange, '交换 / 写入'),
                      (AppColors.violet, '基准'),
                      (AppColors.tertiary, '已就位'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('比较', '${frame.comparisons}'),
                      ('交换 / 写入', '${frame.writes}'),
                      ('数组访问', '${frame.accesses}'),
                      ('当前步', '$index / $totalSteps'),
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
                  PlaybackBar(
                    isPlaying: _player.isPlaying,
                    canPlay: _player.totalFrames > 1,
                    canStepForward: _player.canStepForward,
                    canStepBack: _player.canStepBack,
                    onPlayPause: _player.togglePlay,
                    onStepForward: _player.stepForward,
                    onStepBack: _player.stepBack,
                    onReset: _resetRun,
                    onRandom: _randomize,
                    speed: _player.speed,
                    onSpeedChanged: _player.setSpeed,
                    currentStep: index,
                    totalSteps: totalSteps,
                    showBack: true,
                    extra: LabeledSlider(
                      label: S.size,
                      value: _size.toDouble(),
                      min: 8,
                      max: 40,
                      onChanged: (value) {
                        setState(() => _size = value.round());
                      },
                      onChangeEnd: (value) => _changeSize(value.round()),
                      valueText: '$_size',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _custom,
                          style: const TextStyle(fontSize: 13),
                          onSubmitted: (_) => _applyCustom(),
                          decoration: InputDecoration(
                            hintText: S.customInput,
                            hintStyle: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: _applyCustom,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          side: BorderSide(color: AppColors.outline),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                        ),
                        child: DemoText(S.apply),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            PseudoCodeCard(
              lines: widget.spec.pseudo,
              activeLine: frame.codeLine,
            ),
            const SizedBox(height: 12),
            ComplexityCard(info: widget.spec.complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(
                S.content('demo.name.${widget.spec.id}', widget.spec.name),
              ),
              text: widget.spec.description,
            ),
          ],
        );
      },
    );
  }
}

class _SortBars extends StatelessWidget {
  const _SortBars({required this.frame});

  final SortFrame frame;

  static const double _height = 230;
  static const double _labelHeight = 16;

  Color _barColor(int index) {
    if (frame.sorted.contains(index)) return AppColors.tertiary;
    if (frame.swapA == index || frame.swapB == index) return AppColors.orange;
    if (frame.compareA == index || frame.compareB == index) {
      return AppColors.warning;
    }
    if (frame.pivot == index) return AppColors.violet;
    final lo = frame.rangeLo;
    final hi = frame.rangeHi;
    final outside = lo != null && hi != null && (index < lo || index > hi);
    return outside
        ? AppColors.primary.withValues(alpha: 0.32)
        : AppColors.primary.withValues(alpha: 0.85);
  }

  @override
  Widget build(BuildContext context) {
    final values = frame.values;
    final maxValue = values.fold<int>(1, max);
    final usableHeight = _height - _labelHeight - 4;
    return SizedBox(
      height: _height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final barWidth = constraints.maxWidth / values.length;
          final showLabel = barWidth >= 13.5;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < values.length; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1.2),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          height:
                              5 + (values[i] / maxValue) * (usableHeight - 5),
                          decoration: BoxDecoration(
                            color: _barColor(i),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4),
                            ),
                            boxShadow: [
                              if (frame.compareA == i ||
                                  frame.compareB == i ||
                                  frame.swapA == i ||
                                  frame.swapB == i)
                                BoxShadow(
                                  color: _barColor(i).withValues(alpha: 0.55),
                                  blurRadius: 7,
                                  spreadRadius: 1,
                                ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: _labelHeight,
                          child: showLabel
                              ? FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: DemoText(
                                      '${values[i]}',
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _MergeAuxView extends StatelessWidget {
  const _MergeAuxView({required this.aux});

  final MergeAux aux;

  @override
  Widget build(BuildContext context) {
    Widget side(String label, List<int> values, int cursor) {
      return Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DemoText(
              label,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 10.5),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                for (var i = 0; i < values.length; i++)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: i == cursor
                          ? AppColors.warning.withValues(alpha: 0.24)
                          : AppColors.surfaceHigh,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: i == cursor
                            ? AppColors.warning
                            : i < cursor
                            ? AppColors.outline.withValues(alpha: 0.5)
                            : AppColors.outline,
                      ),
                    ),
                    child: DemoText(
                      '${values[i]}',
                      style: TextStyle(
                        color: i == cursor
                            ? AppColors.warning
                            : i < cursor
                            ? AppColors.textSecondary.withValues(alpha: 0.5)
                            : AppColors.textPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.call_merge_rounded,
                size: 13,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 5),
              DemoText(
                '辅助数组 · 合并写入 a[${aux.writePos}]',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              side('左半段', aux.left, aux.i),
              const SizedBox(width: 12),
              side('右半段', aux.right, aux.j),
            ],
          ),
        ],
      ),
    );
  }
}
