import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import 'search_models.dart';

/// 查找算法演示页：二分查找与线性搜索共用。
class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.spec});

  final SearchSpec spec;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> with AppAppearanceAware {
  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late final TextEditingController _custom = TextEditingController();
  late final TextEditingController _targetText = TextEditingController();

  late int _size;
  late List<int> _initialValues;
  late int _initialTarget;
  late List<SearchFrame> _frames;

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
    _targetText.dispose();
    super.dispose();
  }

  void _loadNewArray(int size) {
    _size = size;
    _initialValues = randomSearchArray(
      size,
      widget.spec.requiresSorted,
      _random,
    );
    _initialTarget = randomSearchTarget(_initialValues, _random);
    _targetText.text = '$_initialTarget';
    _rebuildFrames();
  }

  void _rebuildFrames() {
    _frames = widget.spec.buildFrames(_initialValues, _initialTarget);
    _player.load(_frames.length);
  }

  void _randomize() {
    setState(() {
      _initialValues = randomSearchArray(
        _size,
        widget.spec.requiresSorted,
        _random,
      );
      _initialTarget = randomSearchTarget(_initialValues, _random);
      _targetText.text = '$_initialTarget';
      _rebuildFrames();
    });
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
      _showMessage('请输入 2 ~ 40 个有效整数');
      return;
    }
    if (widget.spec.requiresSorted) parsed.sort();
    setState(() {
      _initialValues = parsed;
      _size = parsed.length;
      _rebuildFrames();
    });
  }

  void _applyTarget() {
    final value = int.tryParse(_targetText.text.trim());
    if (value == null) {
      _showMessage('请输入有效的整数目标值');
      return;
    }
    setState(() {
      _initialTarget = value;
      _rebuildFrames();
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final range = widget.spec.requiresSorted
            ? (frame.lo! > frame.hi! ? '空' : '${frame.lo} ~ ${frame.hi}')
            : '${frame.scanned.length} / ${frame.values.length}';
        return DemoPageScaffold(
          title: widget.spec.name,
          children: [
            DemoCard(
              title: '可视化',
              icon: Icons.bar_chart_rounded,
              trailing: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  'target = ${frame.target}',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SearchBars(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: frame.found != null
                            ? AppColors.tertiary.withValues(alpha: 0.12)
                            : AppColors.surfaceHigh,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: frame.found != null
                              ? AppColors.tertiary.withValues(alpha: 0.5)
                              : AppColors.outline.withValues(alpha: 0.8),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            frame.found != null
                                ? Icons.check_circle_outline_rounded
                                : Icons.info_outline_rounded,
                            size: 14,
                            color: frame.found != null
                                ? AppColors.tertiary
                                : AppColors.secondary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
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
                      (AppColors.primary, '待查找'),
                      (AppColors.warning, '当前比较'),
                      (
                        AppColors.textSecondary.withValues(alpha: 0.55),
                        widget.spec.requiresSorted ? '已排除' : '已扫描',
                      ),
                      (AppColors.tertiary, '找到'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('比较次数', '${frame.comparisons}'),
                      ('数组访问', '${frame.accesses}'),
                      (
                        widget.spec.requiresSorted ? '搜索范围' : '已扫描',
                        range,
                      ),
                      ('当前步', '$index / ${_player.totalSteps}'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: '控制',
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
                    totalSteps: _player.totalSteps,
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
                      Text(
                        '目标值',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _targetText,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          style: const TextStyle(fontSize: 13),
                          onSubmitted: (_) => _applyTarget(),
                          decoration: const InputDecoration(
                            hintText: '输入目标值',
                            hintStyle: TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: _applyTarget,
                        style: _outlineStyle,
                        child: const Text('应用目标'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _custom,
                          style: const TextStyle(fontSize: 13),
                          onSubmitted: (_) => _applyCustom(),
                          decoration: const InputDecoration(
                            hintText: S.customInput,
                            hintStyle: TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: _applyCustom,
                        style: _outlineStyle,
                        child: const Text(S.apply),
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
              title: '关于${widget.spec.name}',
              text: widget.spec.description,
            ),
          ],
        );
      },
    );
  }

  ButtonStyle get _outlineStyle => OutlinedButton.styleFrom(
    foregroundColor: AppColors.textPrimary,
    side: BorderSide(color: AppColors.outline),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
    textStyle: const TextStyle(fontSize: 12),
  );
}

class _SearchBars extends StatelessWidget {
  const _SearchBars({required this.frame});

  final SearchFrame frame;

  static const double _height = 220;
  static const double _labelHeight = 16;

  Color _barColor(int index) {
    if (frame.found == index) return AppColors.tertiary;
    if (frame.mid == index) return AppColors.warning;
    if (frame.lo != null && frame.hi != null) {
      if (index < frame.lo! || index > frame.hi!) {
        return AppColors.primary.withValues(alpha: 0.26);
      }
      return AppColors.primary.withValues(alpha: 0.86);
    }
    if (frame.scanned.contains(index)) {
      return AppColors.primary.withValues(alpha: 0.26);
    }
    return AppColors.primary.withValues(alpha: 0.86);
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
                              5 +
                              (values[i].clamp(0, 99) / maxValue) *
                                  (usableHeight - 5),
                          decoration: BoxDecoration(
                            color: _barColor(i),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4),
                            ),
                            boxShadow: [
                              if (frame.mid == i || frame.found == i)
                                BoxShadow(
                                  color: _barColor(
                                    i,
                                  ).withValues(alpha: 0.55),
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
                                    child: Text(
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
