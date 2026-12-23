import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../theme/app_theme.dart';
import '../../templates/code_highlighter.dart';
import 'demo_text.dart';

/// 演示页统一外壳：AppBar + 占满可用宽度的滚动内容区。
class DemoPageScaffold extends StatelessWidget {
  const DemoPageScaffold({
    super.key,
    required this.title,
    required this.children,
    this.actions,
  });

  final String title;
  final List<Widget> children;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DemoText(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        iconTheme: IconThemeData(color: AppColors.textSecondary),
        actions: actions,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }
}

/// 播放控制条：播放 / 暂停、单步、回退、重置、随机、速度与进度。
class PlaybackBar extends StatelessWidget {
  const PlaybackBar({
    super.key,
    required this.isPlaying,
    required this.canPlay,
    required this.canStepForward,
    required this.canStepBack,
    required this.onPlayPause,
    required this.onStepForward,
    required this.onStepBack,
    required this.onReset,
    required this.onRandom,
    required this.speed,
    required this.onSpeedChanged,
    required this.currentStep,
    required this.totalSteps,
    this.showBack = false,
    this.extra,
  });

  final bool isPlaying;
  final bool canPlay;
  final bool canStepForward;
  final bool canStepBack;
  final VoidCallback onPlayPause;
  final VoidCallback onStepForward;
  final VoidCallback onStepBack;
  final VoidCallback onReset;
  final VoidCallback? onRandom;
  final double speed;
  final ValueChanged<double> onSpeedChanged;
  final int currentStep;
  final int totalSteps;
  final bool showBack;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        FilledButton.icon(
          onPressed: canPlay ? onPlayPause : null,
          icon: Icon(
            isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
            size: 18,
          ),
          label: DemoText(isPlaying ? S.pause : S.play),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            visualDensity: VisualDensity.compact,
          ),
        ),
        if (showBack)
          _OutlineButton(
            icon: Icons.skip_previous_rounded,
            label: S.prevStep,
            onPressed: canStepBack ? onStepBack : null,
          ),
        _OutlineButton(
          icon: Icons.skip_next_rounded,
          label: showBack ? S.nextStep : S.step,
          onPressed: canStepForward ? onStepForward : null,
        ),
        _OutlineButton(
          icon: Icons.restart_alt_rounded,
          label: S.reset,
          onPressed: onReset,
        ),
        if (onRandom != null)
          _OutlineButton(
            icon: Icons.shuffle_rounded,
            label: S.random,
            onPressed: onRandom,
          ),
        if (totalSteps > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: DemoText(
              '$currentStep / $totalSteps',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        _SpeedControl(speed: speed, onChanged: onSpeedChanged),
        ?extra,
      ],
    );
  }
}

class _OutlineButton extends StatelessWidget {
  const _OutlineButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: DemoText(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        side: BorderSide(color: AppColors.outline),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
        visualDensity: VisualDensity.compact,
        textStyle: const TextStyle(fontSize: 12),
      ),
    );
  }
}

class _SpeedControl extends StatelessWidget {
  const _SpeedControl({required this.speed, required this.onChanged});

  final double speed;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.speed_rounded, size: 15, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        DemoText(
          _formatSpeed(speed),
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11.5,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        SizedBox(
          width: 110,
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.outline,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.16),
            ),
            child: Slider(
              value: speed.clamp(0.5, 8.0),
              min: 0.5,
              max: 8,
              divisions: 15,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

String _formatSpeed(double value) {
  if ((value - value.roundToDouble()).abs() < 0.001) return '${value.toInt()}×';
  return '${value.toStringAsFixed(1)}×';
}

/// 紧凑的滑杆行（大小 / 数量 / 容量等参数）。
class LabeledSlider extends StatelessWidget {
  const LabeledSlider({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.onChangeEnd,
    this.divisions,
    this.valueText,
    this.width = 170,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeEnd;
  final String? valueText;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DemoText(
          label,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 11.5),
        ),
        const SizedBox(width: 6),
        SizedBox(
          width: width,
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.outline,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.16),
            ),
            child: Slider(
              value: value.clamp(min, max),
              min: min,
              max: max,
              divisions: divisions ?? (max - min).round(),
              onChanged: onChanged,
              onChangeEnd: onChangeEnd,
            ),
          ),
        ),
        SizedBox(
          width: 38,
          child: DemoText(
            valueText ?? value.round().toString(),
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}

/// 伪代码卡片：逐行显示并高亮当前执行行。
class PseudoCodeCard extends StatelessWidget {
  const PseudoCodeCard({
    super.key,
    required this.lines,
    this.activeLine,
    this.title,
  });

  final List<String> lines;
  final int? activeLine;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return DemoCard(
      title: title ?? S.pseudoCode,
      icon: Icons.code_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < lines.length; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 2),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: i == activeLine
                    ? AppColors.primary.withValues(alpha: 0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(7),
                border: i == activeLine
                    ? Border.all(
                        color: AppColors.primary.withValues(alpha: 0.45),
                      )
                    : null,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20,
                    child: DemoText(
                      '${i + 1}',
                      style: TextStyle(
                        color: i == activeLine
                            ? AppColors.primary
                            : AppColors.textSecondary.withValues(alpha: 0.7),
                        fontSize: 11,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  Expanded(
                    child: DemoText.rich(
                      TextSpan(
                        children: highlightCodeSpans(
                          S.demo(lines[i]),
                          'pseudo',
                        ),
                      ),
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        height: 1.45,
                        color: i == activeLine
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontWeight: i == activeLine
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// 复杂度条目。
class ComplexityEntry {
  const ComplexityEntry(this.label, this.value);

  final String label;
  final String value;
}

class ComplexityInfo {
  const ComplexityInfo(this.entries, {this.note = ''});

  final List<ComplexityEntry> entries;
  final String note;
}

/// 复杂度卡片：若干标签 + 说明。
class ComplexityCard extends StatelessWidget {
  const ComplexityCard({super.key, required this.info});

  final ComplexityInfo info;

  @override
  Widget build(BuildContext context) {
    return DemoCard(
      title: S.complexity,
      icon: Icons.speed_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in info.entries)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceHigh,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: AppColors.outline),
                  ),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      DemoText(
                        entry.label,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                      DemoText(
                        entry.value,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          if (info.note.isNotEmpty) ...[
            const SizedBox(height: 10),
            DemoText(
              info.note,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11.5,
                height: 1.55,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 演示页通用卡片容器（与设置卡片同风格，标题更紧凑）。
class DemoCard extends StatelessWidget {
  const DemoCard({
    super.key,
    required this.child,
    this.title,
    this.icon,
    this.trailing,
    this.padding = const EdgeInsets.all(14),
  });

  final Widget child;
  final String? title;
  final IconData? icon;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 15, color: AppColors.textSecondary),
                  const SizedBox(width: 6),
                ],
                Expanded(
                  child: DemoText(
                    title!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 10),
          ],
          child,
        ],
      ),
    );
  }
}

/// 统计数字小标签。
class StatChip extends StatelessWidget {
  const StatChip({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DemoText(
            label,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 10.5),
          ),
          const SizedBox(width: 5),
          Flexible(
            child: DemoText(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 一排统计标签。
class StatWrap extends StatelessWidget {
  const StatWrap({super.key, required this.items});

  final List<(String, String)> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 7,
      runSpacing: 7,
      children: [
        for (final item in items) StatChip(label: item.$1, value: item.$2),
      ],
    );
  }
}

/// 图例：颜色圆点 + 文字。
class LegendRow extends StatelessWidget {
  const LegendRow({super.key, required this.items});

  final List<(Color, String)> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 6,
      children: [
        for (final item in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: item.$1,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 5),
              Flexible(
                child: DemoText(
                  item.$2,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// 底部说明卡片。
class AlgorithmIntroCard extends StatelessWidget {
  const AlgorithmIntroCard({
    super.key,
    required this.title,
    required this.text,
  });

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return DemoCard(
      title: title,
      icon: Icons.info_outline_rounded,
      child: DemoText(
        text,
        style: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          height: 1.65,
        ),
      ),
    );
  }
}

/// 演示页空状态提示。
class DemoEmptyHint extends StatelessWidget {
  const DemoEmptyHint({super.key, required this.text, this.icon});

  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 26),
      child: Column(
        children: [
          Icon(
            icon ?? Icons.inbox_outlined,
            size: 30,
            color: AppColors.textSecondary.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 8),
          DemoText(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

/// 演示页说明条（步骤说明 / 提示信息）。
class DemoNoteBox extends StatelessWidget {
  const DemoNoteBox({super.key, required this.text, this.accent, this.icon});

  final String text;
  final Color? accent;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final color = accent ?? AppColors.secondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: accent == null
            ? AppColors.surfaceHigh
            : color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: accent == null
              ? AppColors.outline.withValues(alpha: 0.8)
              : color.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Icon(icon ?? Icons.info_outline_rounded, size: 14, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: DemoText(
              text,
              style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

/// 演示页操作按钮：主按钮（实心）与普通按钮（描边）共用。
class DemoActionButton extends StatelessWidget {
  const DemoActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.filled = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final style = filled
        ? FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            visualDensity: VisualDensity.compact,
            textStyle: const TextStyle(fontSize: 12.5),
          )
        : OutlinedButton.styleFrom(
            foregroundColor: AppColors.textPrimary,
            side: BorderSide(color: AppColors.outline),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            visualDensity: VisualDensity.compact,
            textStyle: const TextStyle(fontSize: 12.5),
          );
    if (icon == null) {
      return filled
          ? FilledButton(
              onPressed: onPressed,
              style: style,
              child: DemoText(label),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: style,
              child: DemoText(label),
            );
    }
    return filled
        ? FilledButton.icon(
            onPressed: onPressed,
            style: style,
            icon: Icon(icon, size: 17),
            label: DemoText(label),
          )
        : OutlinedButton.icon(
            onPressed: onPressed,
            style: style,
            icon: Icon(icon, size: 16),
            label: DemoText(label),
          );
  }
}
