import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class BitmaskFrame {
  const BitmaskFrame({
    required this.mask,
    required this.activeBit,
    required this.codeLine,
    required this.note,
  });

  final int mask;
  final int? activeBit;
  final int codeLine;
  final String note;
}

/// 位掩码（Bitmask）演示：设置、清除、翻转、lowbit 与 popcount。
class BitmaskPage extends StatefulWidget {
  const BitmaskPage({super.key});

  @override
  State<BitmaskPage> createState() => _BitmaskPageState();
}

class _BitmaskPageState extends State<BitmaskPage> with AppAppearanceAware {
  static const int _bits = 8;
  static const _pseudo = <String>[
    'mask = 0                           // 8 位位掩码',
    'mask |= (1 << j)                   // 设置第 j 位为 1',
    'mask &= ~(1 << j)                  // 清除第 j 位为 0',
    'mask ^= (1 << j)                   // 翻转第 j 位',
    'lowbit = mask & (-mask)            // 取出最低位的 1',
    'popcount(mask):',
    '  count = 0',
    '  while mask != 0:',
    '    mask &= mask - 1; count += 1   // 每次消去一个 1',
    '  return count',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('设置 / 清除 / 翻转某位', 'O(1)'),
      ComplexityEntry('取最低位 1（lowbit）', 'O(1)'),
      ComplexityEntry('统计 1 的个数', 'O(popcount)'),
      ComplexityEntry('枚举所有子集', 'O(2^k)'),
      ComplexityEntry('空间', 'O(1)'),
    ],
    note: '位掩码把集合或布尔状态压缩到一个整数的各个二进制位中：第 j 位为 1 表示元素 j 存在。它常用于子集枚举、状态压缩 DP（如 TSP、棋盘覆盖），以及树状数组的 lowbit 运算。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _bitController = TextEditingController(text: '3');
  late List<BitmaskFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = const <BitmaskFrame>[
      BitmaskFrame(
        mask: 0,
        activeBit: null,
        codeLine: 0,
        note: '初始 mask = 0，8 个二进制位全为 0。',
      ),
    ];
    _player.load(1);
  }

  @override
  void dispose() {
    _player.dispose();
    _bitController.dispose();
    super.dispose();
  }

  BitmaskFrame get _current => _frames[_frames.length - 1];

  void _appendAll(List<BitmaskFrame> next) {
    if (next.isEmpty) return;
    if (_player.index < _frames.length - 1) {
      setState(() => _frames = <BitmaskFrame>[_current, ...next]);
      _player.load(_frames.length);
    } else {
      final oldTotal = _frames.length;
      setState(() => _frames = <BitmaskFrame>[..._frames, ...next]);
      _player.appendFrom(oldTotal, _frames.length);
    }
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  int? _readBit() {
    final bit = int.tryParse(_bitController.text.trim());
    if (bit == null || bit < 0 || bit >= _bits) {
      _message('位下标必须在 0 ~ ${_bits - 1} 之间');
      return null;
    }
    return bit;
  }

  String _binary(int mask) => List<String>.generate(
    _bits,
    (i) => '${(mask >> (_bits - 1 - i)) & 1}',
  ).join();

  void _setBit(bool value) {
    final bit = _readBit();
    if (bit == null) return;
    final base = _current;
    final next = value ? (base.mask | (1 << bit)) : (base.mask & ~(1 << bit));
    _appendAll(<BitmaskFrame>[
      BitmaskFrame(
        mask: next,
        activeBit: bit,
        codeLine: value ? 1 : 2,
        note: value
            ? 'mask |= 1 << $bit：把第 $bit 位设为 1，mask 从 ${_binary(base.mask)} 变为 ${_binary(next)}（十进制 $next）。'
            : 'mask &= ~(1 << $bit)：把第 $bit 位清为 0，mask 从 ${_binary(base.mask)} 变为 ${_binary(next)}（十进制 $next）。',
      ),
    ]);
  }

  void _toggleBit() {
    final bit = _readBit();
    if (bit == null) return;
    final base = _current;
    final next = base.mask ^ (1 << bit);
    _appendAll(<BitmaskFrame>[
      BitmaskFrame(
        mask: next,
        activeBit: bit,
        codeLine: 3,
        note:
            'mask ^= 1 << $bit：翻转第 $bit 位，mask 从 ${_binary(base.mask)} 变为 ${_binary(next)}（十进制 $next）。',
      ),
    ]);
  }

  void _showLowbit() {
    final base = _current;
    final lowbit = base.mask & (-base.mask);
    final bit = lowbit == 0 ? null : lowbit.bitLength - 1;
    _appendAll(<BitmaskFrame>[
      BitmaskFrame(
        mask: base.mask,
        activeBit: bit,
        codeLine: 4,
        note: lowbit == 0
            ? 'mask = 0，没有最低位的 1，lowbit = 0。'
            : 'lowbit = mask & (-mask) = ${_binary(base.mask)} & ${_binary(-base.mask)} = ${_binary(lowbit)}（十进制 $lowbit），对应第 $bit 位，也就是最低位的 1。',
      ),
    ]);
  }

  void _popcount() {
    final base = _current;
    final frames = <BitmaskFrame>[];
    var remaining = base.mask;
    var count = 0;
    frames.add(
      BitmaskFrame(
        mask: base.mask,
        activeBit: null,
        codeLine: 6,
        note: '开始统计 ${_binary(base.mask)} 中 1 的个数：count = 0，令 m = mask。',
      ),
    );
    while (remaining != 0) {
      final lowbit = remaining & (-remaining);
      final bit = lowbit.bitLength - 1;
      remaining &= remaining - 1;
      count++;
      frames.add(
        BitmaskFrame(
          mask: base.mask,
          activeBit: bit,
          codeLine: 8,
          note:
              '消去最低位的 1（第 $bit 位）：m &= m - 1 后剩余二进制 ${_binary(remaining)}，count = $count。',
        ),
      );
    }
    frames.add(
      BitmaskFrame(
        mask: base.mask,
        activeBit: null,
        codeLine: 9,
        note: 'm = 0，循环结束：mask 中共有 $count 个 1。',
      ),
    );
    _appendAll(frames);
  }

  void _reset() {
    setState(() {
      _frames = const <BitmaskFrame>[
        BitmaskFrame(
          mask: 0,
          activeBit: null,
          codeLine: 0,
          note: '已重置：mask = 0，8 个二进制位全为 0。',
        ),
      ];
    });
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final bitsHighToLow = List<String>.generate(
          _bits,
          (i) => '${(frame.mask >> (_bits - 1 - i)) & 1}',
        );
        final labelsHighToLow = List<String>.generate(
          _bits,
          (i) => '${_bits - 1 - i}',
        );
        final lowbit = frame.mask == 0 ? 0 : frame.mask & (-frame.mask);
        final ones = frame.mask.toRadixString(2).replaceAll('0', '').length;
        return DemoPageScaffold(
          title: S.content('demo.name.bitmask', '位掩码'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.grid_on_rounded,
              trailing: DemoText(
                'mask = ${frame.mask}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DemoText(
                    '8 位二进制（从高位 bit7 到低位 bit0）',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LabDataStrip(
                    values: bitsHighToLow,
                    labels: labelsHighToLow,
                    active: frame.activeBit == null
                        ? const <int>{}
                        : <int>{_bits - 1 - frame.activeBit!},
                    done: {
                      for (var i = 0; i < _bits; i++)
                        if (bitsHighToLow[i] == '1') i,
                    },
                    cellWidth: 48,
                    cellHeight: 46,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.tertiary, '值为 1 的位'),
                      (AppColors.primary, '当前操作的位'),
                      (AppColors.textSecondary, '值为 0 的位'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('十进制 mask', '${frame.mask}'),
                      (
                        '十六进制',
                        '0x${frame.mask.toRadixString(16).toUpperCase().padLeft(2, '0')}',
                      ),
                      ('lowbit', lowbit == 0 ? '0' : '$lowbit'),
                      ('1 的个数', '$ones'),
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
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 110,
                        child: TextField(
                          controller: _bitController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: S.demo('位下标 j (0~7)'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '设置位',
                        icon: Icons.add_rounded,
                        filled: true,
                        onPressed: () => _setBit(true),
                      ),
                      DemoActionButton(
                        label: '清除位',
                        icon: Icons.remove_rounded,
                        onPressed: () => _setBit(false),
                      ),
                      DemoActionButton(
                        label: '翻转位',
                        icon: Icons.swap_vert_rounded,
                        onPressed: _toggleBit,
                      ),
                      DemoActionButton(
                        label: 'lowbit',
                        icon: Icons.arrow_downward_rounded,
                        onPressed: _showLowbit,
                      ),
                      DemoActionButton(
                        label: '统计 1 个数',
                        icon: Icons.numbers_rounded,
                        onPressed: _popcount,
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
                    onReset: _reset,
                    onRandom: null,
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
              title: S.aboutTitle(S.content('demo.name.bitmask', '位掩码')),
              text: '位掩码用一个整数的二进制位表示集合或状态：| 设置、& ~ 清除、^ 翻转；lowbit 取最低位 1；m &= m - 1 可以逐个消去 1。它是状态压缩动态规划与子集枚举的核心技巧。',
            ),
          ],
        );
      },
    );
  }
}
