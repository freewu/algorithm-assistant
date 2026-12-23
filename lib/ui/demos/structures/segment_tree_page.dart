import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class SegmentTreeFrame {
  const SegmentTreeFrame({
    required this.values,
    required this.tree,
    required this.active,
    required this.selected,
    required this.result,
    required this.codeLine,
    required this.note,
  });

  final List<int> values;
  final List<int> tree;
  final Set<int> active;
  final Set<int> selected;
  final int? result;
  final int codeLine;
  final String note;
}

/// 线段树演示：区间和查询与单点更新，节点布局为二叉递归树。
class SegmentTreePage extends StatefulWidget {
  const SegmentTreePage({super.key});

  @override
  State<SegmentTreePage> createState() => _SegmentTreePageState();
}

class _SegmentTreePageState extends State<SegmentTreePage>
    with AppAppearanceAware {
  static const int _n = 8;
  static const List<int> _initial = <int>[5, 3, 8, 2, 7, 1, 6, 4];
  static const _pseudo = <String>[
    'build(node, l, r):',
    '  if l == r: tree[node] = a[l]',
    '  else: mid = (l + r) / 2',
    '    build(node*2, l, mid)',
    '    build(node*2+1, mid+1, r)',
    '    tree[node] = tree[node*2] + tree[node*2+1]',
    'query(node, l, r, ql, qr):',
    '  if qr < l or r < ql: return 0        // 无交集',
    '  if ql <= l and r <= qr: return tree[node]  // 完全覆盖',
    '  mid = (l + r) / 2',
    '  return query(left) + query(right)',
    'update(node, l, r, pos, val):',
    '  if l == r: tree[node] = val; return',
    '  if pos <= mid: update(left) else update(right)',
    '  tree[node] = tree[left] + tree[right]  // 回溯重算',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('建树', 'O(n)'),
      ComplexityEntry('区间查询', 'O(log n)'),
      ComplexityEntry('单点更新', 'O(log n)'),
      ComplexityEntry('空间', 'O(4n)'),
    ],
    note: '线段树把区间递归二分存放在二叉节点中；任意区间查询会被拆成 O(log n) 个整段节点，单点更新沿一条根到叶的路径回溯重算，因此两种操作都是 O(log n)。',
  );

  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _lController = TextEditingController(text: '2');
  final TextEditingController _rController = TextEditingController(text: '5');
  final TextEditingController _posController = TextEditingController(text: '3');
  final TextEditingController _valController = TextEditingController(text: '9');
  late List<SegmentTreeFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = <SegmentTreeFrame>[_initialFrame()];
    _player.load(1);
  }

  List<int> _buildTree(List<int> values) {
    final tree = List<int>.filled(_n * 4, 0);
    void build(int node, int l, int r) {
      if (l == r) {
        tree[node] = values[l];
        return;
      }
      final mid = (l + r) ~/ 2;
      build(node * 2, l, mid);
      build(node * 2 + 1, mid + 1, r);
      tree[node] = tree[node * 2] + tree[node * 2 + 1];
    }

    build(1, 0, _n - 1);
    return tree;
  }

  SegmentTreeFrame _initialFrame() {
    return SegmentTreeFrame(
      values: List<int>.of(_initial),
      tree: _buildTree(_initial),
      active: const <int>{},
      selected: const <int>{},
      result: null,
      codeLine: 0,
      note: '初始数组 a = ${_initial.join(', ')}，根节点 1 保存整个区间 [0, ${_n - 1}] 的和。',
    );
  }

  @override
  void dispose() {
    _player.dispose();
    _lController.dispose();
    _rController.dispose();
    _posController.dispose();
    _valController.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  SegmentTreeFrame get _current => _frames[_frames.length - 1];

  void _appendAll(List<SegmentTreeFrame> next) {
    if (next.isEmpty) return;
    if (_player.index < _frames.length - 1) {
      setState(() => _frames = <SegmentTreeFrame>[_current, ...next]);
      _player.load(_frames.length);
    } else {
      final oldTotal = _frames.length;
      setState(() => _frames = <SegmentTreeFrame>[..._frames, ...next]);
      _player.appendFrom(oldTotal, _frames.length);
    }
  }

  void _query() {
    final ql = int.tryParse(_lController.text.trim());
    final qr = int.tryParse(_rController.text.trim());
    if (ql == null || qr == null || ql < 0 || qr < ql || qr >= _n) {
      _message('区间需满足 0 ≤ L ≤ R ≤ ${_n - 1}');
      return;
    }
    final base = _current;
    final tree = List<int>.of(base.tree);
    final frames = <SegmentTreeFrame>[];
    final selected = <int>{};
    var sum = 0;

    void query(int node, int l, int r) {
      if (qr < l || r < ql) {
        frames.add(
          SegmentTreeFrame(
            values: List<int>.of(base.values),
            tree: List<int>.of(tree),
            active: <int>{node},
            selected: Set<int>.of(selected),
            result: sum,
            codeLine: 7,
            note: '节点 $node 覆盖 [$l, $r]，与查询区间 [$ql, $qr] 无交集，直接返回 0。',
          ),
        );
        return;
      }
      if (ql <= l && r <= qr) {
        sum += tree[node];
        selected.add(node);
        frames.add(
          SegmentTreeFrame(
            values: List<int>.of(base.values),
            tree: List<int>.of(tree),
            active: <int>{node},
            selected: Set<int>.of(selected),
            result: sum,
            codeLine: 8,
            note:
                '节点 $node 覆盖 [$l, $r]，被 [$ql, $qr] 完全包含：累加 tree[$node] = ${tree[node]}，当前和 = $sum。',
          ),
        );
        return;
      }
      frames.add(
        SegmentTreeFrame(
          values: List<int>.of(base.values),
          tree: List<int>.of(tree),
          active: <int>{node},
          selected: Set<int>.of(selected),
          result: sum,
          codeLine: 9,
          note: '节点 $node 覆盖 [$l, $r] 与查询区间部分相交，递归查询左右子节点。',
        ),
      );
      final mid = (l + r) ~/ 2;
      query(node * 2, l, mid);
      query(node * 2 + 1, mid + 1, r);
    }

    query(1, 0, _n - 1);
    frames.add(
      SegmentTreeFrame(
        values: List<int>.of(base.values),
        tree: List<int>.of(tree),
        active: const <int>{},
        selected: Set<int>.of(selected),
        result: sum,
        codeLine: 10,
        note: '区间 [$ql, $qr] 查询完成：选中的 ${selected.length} 个节点之和为 $sum。',
      ),
    );
    _appendAll(frames);
  }

  void _update() {
    final pos = int.tryParse(_posController.text.trim());
    final value = int.tryParse(_valController.text.trim());
    if (pos == null || pos < 0 || pos >= _n) {
      _message('下标必须在 0 ~ ${_n - 1} 之间');
      return;
    }
    if (value == null) {
      _message('请输入有效的新值');
      return;
    }
    final base = _current;
    final tree = List<int>.of(base.tree);
    final values = List<int>.of(base.values);
    final frames = <SegmentTreeFrame>[];
    final path = <int>[];

    void update(int node, int l, int r) {
      path.add(node);
      if (l == r) {
        final old = tree[node];
        tree[node] = value;
        values[l] = value;
        frames.add(
          SegmentTreeFrame(
            values: List<int>.of(values),
            tree: List<int>.of(tree),
            active: <int>{node},
            selected: <int>{},
            result: null,
            codeLine: 12,
            note: '到达叶子节点 $node（位置 $l）：tree[$node] $old → $value。',
          ),
        );
        return;
      }
      final mid = (l + r) ~/ 2;
      frames.add(
        SegmentTreeFrame(
          values: List<int>.of(values),
          tree: List<int>.of(tree),
          active: <int>{node},
          selected: <int>{},
          result: null,
          codeLine: 13,
          note:
              '节点 $node 覆盖 [$l, $r]，mid = $mid：位置 $pos 在${pos <= mid ? '左' : '右'}子树，继续向下更新。',
        ),
      );
      if (pos <= mid) {
        update(node * 2, l, mid);
      } else {
        update(node * 2 + 1, mid + 1, r);
      }
      tree[node] = tree[node * 2] + tree[node * 2 + 1];
      frames.add(
        SegmentTreeFrame(
          values: List<int>.of(values),
          tree: List<int>.of(tree),
          active: <int>{node},
          selected: <int>{},
          result: null,
          codeLine: 14,
          note:
              '回溯重算节点 $node：tree[$node] = tree[${node * 2}] + tree[${node * 2 + 1}] = ${tree[node * 2]} + ${tree[node * 2 + 1]} = ${tree[node]}。',
        ),
      );
    }

    update(1, 0, _n - 1);
    frames.add(
      SegmentTreeFrame(
        values: List<int>.of(values),
        tree: List<int>.of(tree),
        active: const <int>{},
        selected: path.toSet(),
        result: null,
        codeLine: 14,
        note: '位置 $pos 更新为 $value 完成，路径 ${path.join(' → ')} 上的节点和均已重算。',
      ),
    );
    _appendAll(frames);
  }

  void _reset() {
    setState(() => _frames = <SegmentTreeFrame>[_initialFrame()]);
    _player.load(1);
  }

  LabTreeNode _toTreeNode(
    List<int> tree,
    int node,
    int l,
    int r,
    Set<int> active,
    Set<int> selected,
  ) {
    final isActive = active.contains(node);
    final isSelected = selected.contains(node);
    final color = isActive
        ? AppColors.primary
        : isSelected
        ? AppColors.orange
        : AppColors.tertiary;
    if (l == r) {
      return LabTreeNode(
        label: '${tree[node]}',
        color: color,
        highlighted: isActive || isSelected,
      );
    }
    final mid = (l + r) ~/ 2;
    return LabTreeNode(
      label: '${tree[node]}',
      color: color,
      highlighted: isActive || isSelected,
      children: [
        _toTreeNode(tree, node * 2, l, mid, active, selected),
        _toTreeNode(tree, node * 2 + 1, mid + 1, r, active, selected),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final root = _toTreeNode(
          frame.tree,
          1,
          0,
          _n - 1,
          frame.active,
          frame.selected,
        );
        return DemoPageScaffold(
          title: S.content('demo.name.segment-tree', '线段树'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DemoText(
                    '原数组 a[0..${_n - 1}]（下方树中每个节点为其覆盖区间之和）',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LabDataStrip(
                    values: frame.values.map((e) => '$e').toList(),
                    labels: List<String>.generate(_n, (i) => '$i'),
                    cellWidth: 44,
                    cellHeight: 34,
                  ),
                  const SizedBox(height: 10),
                  LabTreeView(root: root, nodeWidth: 44, levelHeight: 62),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前访问节点'),
                      (AppColors.orange, '查询选中的整段节点 / 更新路径'),
                      (AppColors.tertiary, '普通节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      (
                        '当前节点',
                        frame.active.isEmpty
                            ? '—'
                            : frame.active.first.toString(),
                      ),
                      ('选中节点数', '${frame.selected.length}'),
                      ('区间和结果', frame.result == null ? '—' : '${frame.result}'),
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
                        width: 92,
                        child: TextField(
                          controller: _lController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'L (0~7)',
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 92,
                        child: TextField(
                          controller: _rController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'R (0~7)',
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '区间查询',
                        icon: Icons.search_rounded,
                        filled: true,
                        onPressed: _query,
                      ),
                      SizedBox(
                        width: 96,
                        child: TextField(
                          controller: _posController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: S.demo('位置 pos'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 96,
                        child: TextField(
                          controller: _valController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('新值 val'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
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
              title: S.aboutTitle(S.content('demo.name.segment-tree', '线段树')),
              text: '线段树（Segment Tree）将区间递归二分并保存在二叉树的节点中，可以 O(log n) 求区间和、最值、第 k 小等可合并信息；当区间信息满足结合律时都适用。',
            ),
          ],
        );
      },
    );
  }
}
