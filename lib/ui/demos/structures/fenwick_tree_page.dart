import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class FenwickFrame {
  const FenwickFrame({
    required this.values,
    required this.tree,
    required this.active,
    required this.accrued,
    required this.codeLine,
    required this.note,
    required this.sum,
  });

  final List<int> values;
  final List<int> tree;
  final Set<int> active;
  final Set<int> accrued;
  final int codeLine;
  final String note;
  final int? sum;
}

/// 树状数组（Fenwick Tree / Binary Indexed Tree）演示。
class FenwickTreePage extends StatefulWidget {
  const FenwickTreePage({super.key});

  @override
  State<FenwickTreePage> createState() => _FenwickTreePageState();
}

class _FenwickTreePageState extends State<FenwickTreePage>
    with AppAppearanceAware {
  static const int _n = 8;
  static const List<int> _initial = <int>[3, 2, 5, 1, 4, 6, 2, 3];
  static const _pseudo = <String>[
    'lowbit(i) = i & (-i)                 // 二进制最低位的 1',
    'build: for i = 1..n:',
    '  tree[i] += a[i]; j = i + lowbit(i)',
    '  if j <= n: tree[j] += tree[i]',
    'query(i):            // 前缀和 a[1..i]',
    '  sum = 0',
    '  while i > 0:',
    '    sum += tree[i]',
    '    i -= lowbit(i)',
    '  return sum',
    'update(i, delta):    // 单点加 delta',
    '  a[i] += delta',
    '  while i <= n:',
    '    tree[i] += delta',
    '    i += lowbit(i)',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('前缀和查询', 'O(log n)'),
      ComplexityEntry('单点更新', 'O(log n)'),
      ComplexityEntry('建树', 'O(n)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: '树状数组用 tree[i] 保存区间 (i - lowbit(i), i] 的和，查询与更新都沿着 lowbit 跳跃，复杂度 O(log n)。支持单点更新 + 前缀和查询，但不支持任意区间最值。',
  );

  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _indexController = TextEditingController(
    text: '6',
  );
  final TextEditingController _deltaController = TextEditingController(
    text: '2',
  );
  late List<FenwickFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = <FenwickFrame>[_initialFrame()];
    _player.load(1);
  }

  List<int> _buildTree(List<int> values) {
    final tree = List<int>.filled(_n + 1, 0);
    for (var i = 1; i <= _n; i++) {
      tree[i] += values[i - 1];
      final j = i + (i & -i);
      if (j <= _n) tree[j] += tree[i];
    }
    return tree;
  }

  FenwickFrame _initialFrame() {
    return FenwickFrame(
      values: List<int>.of(_initial),
      tree: _buildTree(_initial),
      active: const <int>{},
      accrued: const <int>{},
      codeLine: 0,
      note: '初始数组 a = ${_initial.join(', ')}，按 O(n) 建树得到 tree[1..$_n]。',
      sum: null,
    );
  }

  @override
  void dispose() {
    _player.dispose();
    _indexController.dispose();
    _deltaController.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  FenwickFrame get _current => _frames[_frames.length - 1];

  void _appendAll(List<FenwickFrame> next) {
    if (next.isEmpty) return;
    if (_player.index < _frames.length - 1) {
      setState(() => _frames = <FenwickFrame>[_current, ...next]);
      _player.load(_frames.length);
    } else {
      final oldTotal = _frames.length;
      setState(() => _frames = <FenwickFrame>[..._frames, ...next]);
      _player.appendFrom(oldTotal, _frames.length);
    }
  }

  void _query() {
    final input = int.tryParse(_indexController.text.trim());
    if (input == null || input < 1 || input > _n) {
      _message('下标必须在 1 ~ $_n 之间');
      return;
    }
    final base = _current;
    final tree = List<int>.of(base.tree);
    final frames = <FenwickFrame>[];
    var i = input;
    var sum = 0;
    final accrued = <int>{};
    frames.add(
      FenwickFrame(
        values: List<int>.of(base.values),
        tree: tree,
        active: <int>{i},
        accrued: const <int>{},
        codeLine: 5,
        note: 'query($input)：从 i = $input 开始，sum 初始为 0。',
        sum: 0,
      ),
    );
    while (i > 0) {
      sum += tree[i];
      accrued.add(i);
      frames.add(
        FenwickFrame(
          values: List<int>.of(base.values),
          tree: tree,
          active: <int>{i},
          accrued: Set<int>.of(accrued),
          codeLine: 7,
          note:
              'sum += tree[$i]（加上区间 ${i - (i & -i) + 1}~$i 的和 ${tree[i]}）→ sum = $sum。',
          sum: sum,
        ),
      );
      final lowbit = i & -i;
      final next = i - lowbit;
      frames.add(
        FenwickFrame(
          values: List<int>.of(base.values),
          tree: tree,
          active: next > 0 ? <int>{next} : const <int>{},
          accrued: Set<int>.of(accrued),
          codeLine: 8,
          note: 'lowbit($i) = $lowbit，i = $i - $lowbit = $next。',
          sum: sum,
        ),
      );
      i = next;
    }
    frames.add(
      FenwickFrame(
        values: List<int>.of(base.values),
        tree: tree,
        active: const <int>{},
        accrued: Set<int>.of(accrued),
        codeLine: 9,
        note: 'i 已减到 0，循环结束：前缀和 a[1..$input] = $sum。',
        sum: sum,
      ),
    );
    _appendAll(frames);
  }

  void _update() {
    final index = int.tryParse(_indexController.text.trim());
    final delta = int.tryParse(_deltaController.text.trim());
    if (index == null || index < 1 || index > _n) {
      _message('下标必须在 1 ~ $_n 之间');
      return;
    }
    if (delta == null) {
      _message('请输入有效的增量 Δ');
      return;
    }
    final base = _current;
    final values = List<int>.of(base.values);
    final tree = List<int>.of(base.tree);
    final frames = <FenwickFrame>[];
    values[index - 1] += delta;
    frames.add(
      FenwickFrame(
        values: List<int>.of(values),
        tree: List<int>.of(tree),
        active: <int>{index},
        accrued: const <int>{},
        codeLine: 11,
        note:
            '单点更新：a[$index] = ${values[index - 1]}（加上 Δ = $delta），受影响的是所有覆盖下标 $index 的 tree 节点。',
        sum: null,
      ),
    );
    var i = index;
    final touched = <int>{};
    while (i <= _n) {
      tree[i] += delta;
      touched.add(i);
      final lowbit = i & -i;
      final next = i + lowbit;
      frames.add(
        FenwickFrame(
          values: List<int>.of(values),
          tree: List<int>.of(tree),
          active: <int>{i},
          accrued: Set<int>.of(touched),
          codeLine: 13,
          note:
              'tree[$i] += $delta → ${tree[i]}；lowbit($i) = $lowbit，跳到 i = $next。',
          sum: null,
        ),
      );
      i = next;
    }
    frames.add(
      FenwickFrame(
        values: List<int>.of(values),
        tree: List<int>.of(tree),
        active: const <int>{},
        accrued: Set<int>.of(touched),
        codeLine: 14,
        note:
            'i = $i 越界，更新结束：共修改 ${touched.length} 个 tree 节点（${touched.join(', ')}）。',
        sum: null,
      ),
    );
    _appendAll(frames);
  }

  void _reset() {
    setState(() => _frames = <FenwickFrame>[_initialFrame()]);
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final lowbit = frame.active.isEmpty
            ? null
            : (frame.active.first & -frame.active.first);
        return DemoPageScaffold(
          title: S.content('demo.name.fenwick-tree', '树状数组'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.bar_chart_rounded,
              trailing: DemoText(
                'n = $_n',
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
                    '原数组 a[1..$_n]',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LabDataStrip(
                    values: frame.values.map((e) => '$e').toList(),
                    labels: List<String>.generate(_n, (i) => '${i + 1}'),
                    cellWidth: 46,
                    cellHeight: 38,
                  ),
                  const SizedBox(height: 10),
                  DemoText(
                    '树状数组 tree[1..$_n]',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LabDataStrip(
                    values: frame.tree.sublist(1).map((e) => '$e').toList(),
                    labels: List<String>.generate(_n, (i) => '${i + 1}'),
                    active: frame.active,
                    selected: frame.accrued,
                    cellWidth: 46,
                    cellHeight: 42,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前访问的 tree[i]'),
                      (AppColors.orange, '已累计 / 已更新的节点'),
                      (AppColors.textSecondary, '其他节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      (
                        '当前 i',
                        frame.active.isEmpty ? '—' : '${frame.active.first}',
                      ),
                      ('lowbit(i)', lowbit == null ? '—' : '$lowbit'),
                      ('累计和 / 返回值', frame.sum == null ? '—' : '${frame.sum}'),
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
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 110,
                        child: TextField(
                          controller: _indexController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: S.demo('下标 i (1~8)'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: TextField(
                          controller: _deltaController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('增量 Δ'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '前缀和查询',
                        icon: Icons.search_rounded,
                        filled: true,
                        onPressed: _query,
                      ),
                      DemoActionButton(
                        label: '单点更新',
                        icon: Icons.edit_rounded,
                        onPressed: _update,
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
              title: S.aboutTitle(S.content('demo.name.fenwick-tree', '树状数组')),
              text: '树状数组（Fenwick Tree / BIT）在 O(log n) 时间内完成前缀和查询与单点更新。核心是 tree[i] 覆盖长度 lowbit(i) 的区间，并通过 i += lowbit(i) 与 i -= lowbit(i) 在树上跳跃。',
            ),
          ],
        );
      },
    );
  }
}
