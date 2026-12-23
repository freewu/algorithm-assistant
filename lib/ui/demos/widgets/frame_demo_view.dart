import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../core/step_player.dart';
import 'demo_kit.dart';

/// 帧动画演示通用外壳：统一播放控制、伪代码、复杂度与图例。
class FrameDemoView<F> extends StatelessWidget {
  const FrameDemoView({
    super.key,
    required this.title,
    required this.player,
    required this.frames,
    required this.visualization,
    required this.pseudo,
    required this.complexity,
    required this.activeLine,
    this.header,
    this.onRandom,
    this.onReset,
    this.legend,
    this.intro,
    this.footer,
    this.playbackExtra,
  });

  final String title;
  final StepPlayer player;
  final List<F> frames;
  final Widget Function(BuildContext context, F frame, int index) visualization;
  final List<String> pseudo;
  final ComplexityInfo complexity;
  final int Function(F frame) activeLine;
  final Widget? header;
  final VoidCallback? onRandom;
  final VoidCallback? onReset;
  final List<(Color, String)>? legend;
  final AlgorithmIntroCardData? intro;
  final Widget Function(BuildContext context, F frame, int index)? footer;
  final Widget? playbackExtra;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: player,
      builder: (context, _) {
        final index = frames.isEmpty
            ? 0
            : player.index.clamp(0, frames.length - 1);
        final frame = frames.isEmpty ? null : frames[index];
        return DemoPageScaffold(
          title: title,
          children: [
            if (header != null) ...[header!, const SizedBox(height: 12)],
            if (frame != null) visualization(context, frame, index),
            if (frame != null && footer != null) ...[
              const SizedBox(height: 12),
              footer!(context, frame, index),
            ],
            const SizedBox(height: 12),
            DemoCard(
              title: S.controls,
              icon: Icons.tune_rounded,
              child: PlaybackBar(
                isPlaying: player.isPlaying,
                canPlay: frames.length > 1,
                canStepForward: player.canStepForward,
                canStepBack: player.canStepBack,
                onPlayPause: player.togglePlay,
                onStepForward: player.stepForward,
                onStepBack: player.stepBack,
                onReset: () {
                  player.reset();
                  onReset?.call();
                },
                onRandom: onRandom,
                speed: player.speed,
                onSpeedChanged: player.setSpeed,
                currentStep: index,
                totalSteps: player.totalSteps,
                showBack: true,
                extra: playbackExtra,
              ),
            ),
            if (legend != null && legend!.isNotEmpty) ...[
              const SizedBox(height: 12),
              DemoCard(
                title: S.legend,
                icon: Icons.palette_outlined,
                child: LegendRow(items: legend!),
              ),
            ],
            const SizedBox(height: 12),
            PseudoCodeCard(
              lines: pseudo,
              activeLine: frame == null ? null : activeLine(frame),
            ),
            const SizedBox(height: 12),
            ComplexityCard(info: complexity),
            if (intro != null) ...[
              const SizedBox(height: 12),
              AlgorithmIntroCard(title: intro!.title, text: intro!.text),
            ],
          ],
        );
      },
    );
  }
}

/// 说明卡数据，避免每个页面重复构造。
class AlgorithmIntroCardData {
  const AlgorithmIntroCardData(this.title, this.text);

  final String title;
  final String text;
}
