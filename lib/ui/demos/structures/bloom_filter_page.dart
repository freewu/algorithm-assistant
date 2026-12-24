import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/demo_text.dart';

class BloomFilterFrame {
  const BloomFilterFrame({
    required this.bits,
    required this.probes,
    required this.activeProbe,
    required this.checkedBits,
    required this.currentKey,
    required this.h1,
    required this.h2,
    required this.codeLine,
    required this.note,
    required this.insertedCount,
    required this.queries,
    required this.falsePositives,
  });

  final List<bool> bits;
  final List<int> probes;
  final int? activeProbe;
  final Set<int> checkedBits;
  final int? currentKey;
  final int? h1;
  final int? h2;
  final int codeLine;
  final String note;
  final int insertedCount;
  final int queries;
  final int falsePositives;
}

/// 布隆过滤器演示：位数组、双重哈希探测、插入与查询（含假阳性）。
class BloomFilterPage extends StatefulWidget {
  const BloomFilterPage({super.key});

  @override
  State<BloomFilterPage> createState() => _BloomFilterPageState();
}

class _BloomFilterPageState extends State<BloomFilterPage>
    with AppAppearanceAware {
  static const int _bitCount = 25;
  static const int _hashCount = 3;
  static const List<int> _seedKeys = <int>[12, 25, 37, 48];
  static const int _demoFalsePositiveKey = 70;

  static const List<String> _pseudo = <String>[
    'insert(key):',
    '  h1 = (7 * key + 11) mod m          // 第一个哈希值',
    '  h2 = (13 * key + 3) mod (m - 1) + 1   // 第二个哈希值（步长 ≥ 1）',
    '  for i = 0 to k - 1:',
    '    pos = (h1 + i * h2) mod m        // 双重哈希生成第 i 个探测位',
    '    bits[pos] = 1                    // 置位，位只能置 1 不能清 0',
    'query(key):',
    '  h1 = (7 * key + 11) mod m',
    '  h2 = (13 * key + 3) mod (m - 1) + 1',
    '  for i = 0 to k - 1:',
    '    pos = (h1 + i * h2) mod m',
    '    if bits[pos] == 0:',
    '      return "一定不存在"           // 只要有一位为 0，就一定不存在',
    '  return "可能存在（可能误判）"',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('插入', 'O(k)'),
      ComplexityEntry('查询', 'O(k)'),
      ComplexityEntry('空间', 'O(m)'),
      ComplexityEntry('误判', '仅假阳性，无假阴性'),
    ],
    note: '布隆过滤器用 m 位位数组与 k 个独立哈希函数表示集合：插入时把 k 个位置为 1，查询时只要有一位为 0 就说明元素一定不存在；若 k 位全为 1，则元素可能存在。它不会漏判（无假阴性），但可能把未插入的元素误判为存在（假阳性），误判率约为 (1 - e^(-kn/m))^k。位只能置 1 不能清 0，因此标准布隆过滤器不支持删除。',
  );

  static const _intro =
      '布隆过滤器（Bloom Filter）是一种空间高效的概率数据结构，常用于缓存穿透防护、URL 去重和数据库查询前置过滤。它用 m = 25 个二进制位和 k = 3 个独立哈希函数：插入键 12、25、37、48 后，共有 8 个位被置为 1。查询键 70 时 3 个探测位恰好都是 1，但 70 从未插入，因此产生一次假阳性；而只要任意探测位为 0，就能确定键一定不存在。位只能置 1 不能清 0，所以标准布隆过滤器不支持删除。';

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _keyController = TextEditingController(
    text: '$_demoFalsePositiveKey',
  );
  final Set<int> _insertedKeys = <int>{};
  late List<BloomFilterFrame> _frames;
  int _queries = 0;
  int _falsePositives = 0;

  @override
  void initState() {
    super.initState();
    _resetInternal();
    _player.load(1);
  }

  @override
  void dispose() {
    _player.dispose();
    _keyController.dispose();
    super.dispose();
  }

  static String _fill(String template, List<Object> values) {
    var text = template;
    for (var i = 0; i < values.length; i++) {
      text = text.replaceAll('⟦$i⟧', '${values[i]}');
    }
    return text;
  }

  static int _h1(int key) => (7 * key + 11) % _bitCount;

  static int _h2(int key) => (13 * key + 3) % (_bitCount - 1) + 1;

  static List<int> _probes(int h1, int h2) => <int>[
    for (var i = 0; i < _hashCount; i++) (h1 + i * h2) % _bitCount,
  ];

  BloomFilterFrame _frame({
    required List<bool> bits,
    List<int> probes = const <int>[],
    int? activeProbe,
    Set<int> checkedBits = const <int>{},
    int? currentKey,
    int? h1,
    int? h2,
    required int codeLine,
    required String note,
  }) {
    return BloomFilterFrame(
      bits: List<bool>.unmodifiable(bits),
      probes: List<int>.unmodifiable(probes),
      activeProbe: activeProbe,
      checkedBits: Set<int>.unmodifiable(checkedBits),
      currentKey: currentKey,
      h1: h1,
      h2: h2,
      codeLine: codeLine,
      note: note,
      insertedCount: _insertedKeys.length,
      queries: _queries,
      falsePositives: _falsePositives,
    );
  }

  void _resetInternal() {
    _insertedKeys
      ..clear()
      ..addAll(_seedKeys);
    _queries = 0;
    _falsePositives = 0;
    final bits = List<bool>.filled(_bitCount, false);
    for (final key in _seedKeys) {
      final probes = _probes(_h1(key), _h2(key));
      for (final pos in probes) {
        bits[pos] = true;
      }
    }
    _frames = <BloomFilterFrame>[
      _frame(
        bits: bits,
        codeLine: 6,
        note: _fill(
          '初始位数组已插入键 12、25、37、48，共有 ⟦0⟧ 位被置 1。可以继续插入或查询，试试查询 70 观察假阳性。',
          <Object>[bits.where((bit) => bit).length],
        ),
      ),
    ];
    _keyController.text = '$_demoFalsePositiveKey';
  }

  void _reset() {
    _resetInternal();
    setState(() {});
    _player.load(1);
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  int? _readKey() {
    final key = int.tryParse(_keyController.text.trim());
    if (key == null) {
      _message('请输入有效的整数键');
      return null;
    }
    return key;
  }

  void _commit(List<BloomFilterFrame> frames) {
    if (frames.isEmpty) return;
    setState(() => _frames = frames);
    _player.load(frames.length, autoPlay: true);
  }

  void _insert() {
    final key = _readKey();
    if (key == null) return;

    final current = List<bool>.of(_frames.last.bits);
    final h1 = _h1(key);
    final h2 = _h2(key);
    final probes = _probes(h1, h2);
    final alreadyInserted = _insertedKeys.contains(key);
    _insertedKeys.add(key);

    final frames = <BloomFilterFrame>[
      _frame(
        bits: current,
        probes: probes,
        currentKey: key,
        h1: h1,
        h2: h2,
        codeLine: 1,
        note: _fill(
          '准备插入键 ⟦0⟧：先计算 h1 = ⟦1⟧、h2 = ⟦2⟧，再用双重哈希得到 3 个探测位置。',
          <Object>[key, h1, h2],
        ),
      ),
    ];
    final checked = <int>{};
    for (var i = 0; i < probes.length; i++) {
      final pos = probes[i];
      final wasSet = current[pos];
      current[pos] = true;
      frames.add(
        _frame(
          bits: current,
          probes: probes,
          activeProbe: i,
          checkedBits: checked,
          currentKey: key,
          h1: h1,
          h2: h2,
          codeLine: 5,
          note: _fill(
            wasSet
                ? '第 ⟦0⟧ 个哈希：pos = (⟦1⟧ + ⟦2⟧ × ⟦3⟧) mod 25 = ⟦4⟧，该位已经是 1，保持不变。'
                : '第 ⟦0⟧ 个哈希：pos = (⟦1⟧ + ⟦2⟧ × ⟦3⟧) mod 25 = ⟦4⟧，将 bit[⟦4⟧] 置为 1。',
            <Object>[i + 1, h1, i, h2, pos],
          ),
        ),
      );
      checked.add(pos);
    }
    frames.add(
      _frame(
        bits: current,
        probes: probes,
        checkedBits: probes.toSet(),
        currentKey: key,
        h1: h1,
        h2: h2,
        codeLine: 5,
        note: alreadyInserted
            ? _fill('键 ⟦0⟧ 之前已插入：3 个探测位原本就都是 1，位数组没有变化；布隆过滤器不保存原始键。', <Object>[
                key,
              ])
            : _fill('插入键 ⟦0⟧ 完成：3 个探测位都已置为 1；布隆过滤器只记录位，不保存原始键。', <Object>[key]),
      ),
    );
    _commit(frames);
  }

  void _query() {
    final key = _readKey();
    if (key == null) return;

    _queries++;
    final bits = List<bool>.of(_frames.last.bits);
    final h1 = _h1(key);
    final h2 = _h2(key);
    final probes = _probes(h1, h2);

    final frames = <BloomFilterFrame>[
      _frame(
        bits: bits,
        probes: probes,
        currentKey: key,
        h1: h1,
        h2: h2,
        codeLine: 7,
        note: _fill('准备查询键 ⟦0⟧：先计算 h1 = ⟦1⟧、h2 = ⟦2⟧，再依次检查 3 个探测位。', <Object>[
          key,
          h1,
          h2,
        ]),
      ),
    ];
    final checked = <int>{};
    var foundZero = false;
    for (var i = 0; i < probes.length; i++) {
      final pos = probes[i];
      final isSet = bits[pos];
      frames.add(
        _frame(
          bits: bits,
          probes: probes,
          activeProbe: i,
          checkedBits: checked,
          currentKey: key,
          h1: h1,
          h2: h2,
          codeLine: isSet ? 11 : 12,
          note: isSet
              ? _fill('第 ⟦0⟧ 个哈希落到 bit[⟦1⟧]：该位为 1，继续检查下一个探测位。', <Object>[
                  i + 1,
                  pos,
                ])
              : _fill(
                  '第 ⟦0⟧ 个哈希落到 bit[⟦1⟧]：该位为 0，因此键 ⟦2⟧ 一定不存在（提前结束）。',
                  <Object>[i + 1, pos, key],
                ),
        ),
      );
      if (!isSet) {
        foundZero = true;
        break;
      }
      checked.add(pos);
    }
    if (!foundZero) {
      final actuallyInserted = _insertedKeys.contains(key);
      if (!actuallyInserted) _falsePositives++;
      frames.add(
        _frame(
          bits: bits,
          probes: probes,
          checkedBits: probes.toSet(),
          currentKey: key,
          h1: h1,
          h2: h2,
          codeLine: 13,
          note: actuallyInserted
              ? _fill('3 个探测位都为 1，布隆过滤器返回「可能存在」；键 ⟦0⟧ 确实插入过，这是一次真阳性。', <Object>[
                  key,
                ])
              : _fill(
                  '3 个探测位都为 1，布隆过滤器返回「可能存在」；但键 ⟦0⟧ 从未插入，这是一次假阳性（误判）。',
                  <Object>[key],
                ),
        ),
      );
    }
    _commit(frames);
  }

  void _randomOp() {
    int key;
    if (_random.nextInt(4) == 0 && _insertedKeys.isNotEmpty) {
      final keys = _insertedKeys.toList(growable: false);
      key = keys[_random.nextInt(keys.length)];
    } else if (_random.nextInt(5) == 0) {
      key = _demoFalsePositiveKey;
    } else {
      key = _random.nextInt(99) + 1;
    }
    _keyController.text = '$key';
    if (_random.nextBool()) {
      _insert();
    } else {
      _query();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final setBits = frame.bits.where((bit) => bit).length;
        final activeProbe = frame.activeProbe;
        final activePos =
            activeProbe != null &&
                activeProbe >= 0 &&
                activeProbe < frame.probes.length
            ? frame.probes[activeProbe]
            : null;
        return DemoPageScaffold(
          title: S.content('demo.name.bloom-filter', '布隆过滤器'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.blur_on_rounded,
              trailing: DemoText(
                _fill('m = 25 · k = 3 · 置位 ⟦0⟧ / 25', <Object>[setBits]),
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceHigh.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.outline.withValues(alpha: 0.8),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: const [
                            _FormulaChip(text: 'h1(k) = (7k + 11) mod 25'),
                            _FormulaChip(text: 'h2(k) = (13k + 3) mod 24 + 1'),
                            _FormulaChip(text: 'h_i(k) = (h1 + i·h2) mod 25'),
                          ],
                        ),
                        const SizedBox(height: 9),
                        Wrap(
                          spacing: 12,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            DemoText(
                              _fill('当前键：⟦0⟧', <Object>[
                                frame.currentKey ?? '—',
                              ]),
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            DemoText(
                              'h1 = ${frame.h1 ?? '—'} · h2 = ${frame.h2 ?? '—'}',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 11.5,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        DemoText(
                          '本次探测位置',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 5),
                        if (frame.probes.isEmpty)
                          DemoText(
                            '输入键后点击插入或查询',
                            style: TextStyle(
                              color: AppColors.textSecondary.withValues(
                                alpha: 0.8,
                              ),
                              fontSize: 11,
                            ),
                          )
                        else
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              for (var i = 0; i < frame.probes.length; i++)
                                _ProbeChip(
                                  text:
                                      'h${i + 1}: (${frame.h1} + $i×${frame.h2}) mod 25 = ${frame.probes[i]}',
                                  active: frame.activeProbe == i,
                                  checked: frame.checkedBits.contains(
                                    frame.probes[i],
                                  ),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const gap = 6.0;
                      const columns = 5;
                      final cellWidth =
                          (constraints.maxWidth - gap * (columns - 1)) /
                          columns;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (var pos = 0; pos < _bitCount; pos++)
                            SizedBox(
                              width: cellWidth,
                              height: 44,
                              child: _BitCell(
                                index: pos,
                                value: frame.bits[pos],
                                active: activePos == pos,
                                checked:
                                    activePos != pos &&
                                    frame.checkedBits.contains(pos),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  LegendRow(
                    items: <(Color, String)>[
                      (AppColors.primary, '1 已置位'),
                      (AppColors.textSecondary, '0 未置位'),
                      (AppColors.secondary, '本次已探测'),
                      (AppColors.orange, '当前探测位'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  StatWrap(
                    items: <(String, String)>[
                      ('已置 1 位', '$setBits / $_bitCount'),
                      ('已插入键', '${frame.insertedCount}'),
                      ('查询次数', '${frame.queries}'),
                      ('假阳性次数', '${frame.falsePositives}'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DemoNoteBox(
                    text: frame.note,
                    accent: AppColors.primary,
                    icon: Icons.lightbulb_outline_rounded,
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
                        width: 104,
                        child: TextField(
                          controller: _keyController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          textInputAction: TextInputAction.search,
                          onSubmitted: (_) => _query(),
                          decoration: InputDecoration(
                            labelText: S.demo('键 key'),
                            isDense: true,
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '插入',
                        icon: Icons.add_rounded,
                        filled: true,
                        onPressed: _insert,
                      ),
                      DemoActionButton(
                        label: '查询',
                        icon: Icons.search_rounded,
                        onPressed: _query,
                      ),
                      DemoActionButton(
                        label: '随机操作',
                        icon: Icons.casino_outlined,
                        onPressed: _randomOp,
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
                    onRandom: _randomOp,
                    speed: _player.speed,
                    onSpeedChanged: _player.setSpeed,
                    currentStep: index + 1,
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
              title: S.aboutTitle(S.content('demo.name.bloom-filter', '布隆过滤器')),
              text: _intro,
            ),
          ],
        );
      },
    );
  }
}

class _FormulaChip extends StatelessWidget {
  const _FormulaChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppColors.outline),
      ),
      child: DemoText(
        text,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 10.5,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}

class _ProbeChip extends StatelessWidget {
  const _ProbeChip({
    required this.text,
    required this.active,
    required this.checked,
  });

  final String text;
  final bool active;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    final color = active
        ? AppColors.orange
        : checked
        ? AppColors.secondary
        : AppColors.textSecondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: active || checked ? 0.13 : 0.06),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: color.withValues(alpha: active || checked ? 0.65 : 0.35),
        ),
      ),
      child: DemoText(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10.5,
          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

class _BitCell extends StatelessWidget {
  const _BitCell({
    required this.index,
    required this.value,
    required this.active,
    required this.checked,
  });

  final int index;
  final bool value;
  final bool active;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    final borderColor = active
        ? AppColors.orange
        : checked
        ? AppColors.secondary
        : value
        ? AppColors.primary.withValues(alpha: 0.65)
        : AppColors.outline;
    final fillColor = active
        ? AppColors.orange.withValues(alpha: 0.18)
        : checked
        ? AppColors.secondary.withValues(alpha: 0.14)
        : value
        ? AppColors.primary.withValues(alpha: 0.16)
        : AppColors.surfaceHigh.withValues(alpha: 0.45);
    final textColor = active
        ? AppColors.orange
        : checked
        ? AppColors.secondary
        : value
        ? AppColors.primary
        : AppColors.textSecondary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor, width: active ? 1.8 : 1),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 6,
            top: 4,
            child: DemoText(
              '$index',
              style: TextStyle(
                color: AppColors.textSecondary.withValues(alpha: 0.7),
                fontSize: 8.5,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          Center(
            child: DemoText(
              value ? '1' : '0',
              style: TextStyle(
                color: textColor,
                fontSize: 16,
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
