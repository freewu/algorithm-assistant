import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class UnionFindFrame {
  const UnionFindFrame({
    required this.parent,
    required this.size,
    required this.path,
    required this.root,
    required this.codeLine,
    required this.note,
    required this.findCalls,
    required this.unionCalls,
  });

  final List<int> parent;
  final List<int> size;
  final Set<int> path;
  final int? root;
  final int codeLine;
  final String note;
  final int findCalls;
  final int unionCalls;
}

/// 并查集（Union-Find）演示：路径压缩 + 按大小合并。
class UnionFindPage extends StatefulWidget {
  const UnionFindPage({super.key});

  @override
  State<UnionFindPage> createState() => _UnionFindPageState();
}

class _UnionFindPageState extends State<UnionFindPage> with AppAppearanceAware {
  static const int _n = 10;
  static const _pseudo = <String>[
    'parent[i] = i; size[i] = 1        // 初始每个元素自成一棵树',
    'find(x):',
    '  root = x',
    '  while parent[root] != root: root = parent[root]',
    '  从 x 到 root 路径上的节点全部直接指向 root  // 路径压缩',
    '  return root',
    'union(x, y):',
    '  rx = find(x); ry = find(y)',
    '  if rx == ry: return             // 已在同一集合',
    '  if size[rx] < size[ry]: swap(rx, ry)',
    '  parent[ry] = rx; size[rx] += size[ry]  // 小树接到大树',
  ];

  static const _complexity = ComplexityInfo([
    ComplexityEntry('按大小合并 + 路径压缩', 'O(α(n)) 均摊'),
    ComplexityEntry('仅路径压缩', 'O(log n) 均摊'),
    ComplexityEntry('初始化', 'O(n)'),
    ComplexityEntry('空间', 'O(n)'),
  ], note: 'α(n) 是反阿克曼函数，增长极慢，实际可视为常数。并查集用于动态连通性、Kruskal 最小生成树、等价类合并与网络连接判断。');

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _xController = TextEditingController(text: '1');
  final TextEditingController _yController = TextEditingController(text: '2');
  late List<UnionFindFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = <UnionFindFrame>[_initialFrame()];
    _player.load(1);
  }

  UnionFindFrame _initialFrame() {
    return UnionFindFrame(
      parent: List<int>.generate(_n, (i) => i),
      size: List<int>.filled(_n, 1),
      path: const <int>{},
      root: null,
      codeLine: 0,
      note: '初始化 $_n 个元素：每个元素的父节点指向自己，size 均为 1，表示各自是独立集合的根。',
      findCalls: 0,
      unionCalls: 0,
    );
  }

  @override
  void dispose() {
    _player.dispose();
    _xController.dispose();
    _yController.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  UnionFindFrame get _current => _frames[_frames.length - 1];

  void _appendAll(List<UnionFindFrame> next) {
    if (next.isEmpty) return;
    if (_player.index < _frames.length - 1) {
      setState(() => _frames = <UnionFindFrame>[_current, ...next]);
      _player.load(_frames.length);
    } else {
      final oldTotal = _frames.length;
      setState(() => _frames = <UnionFindFrame>[..._frames, ...next]);
      _player.appendFrom(oldTotal, _frames.length);
    }
  }

  int? _read(TextEditingController controller) =>
      int.tryParse(controller.text.trim());

  List<UnionFindFrame> _findFrames(int x, {required UnionFindFrame base}) {
    final parent = List<int>.of(base.parent);
    final frames = <UnionFindFrame>[];
    final path = <int>[];
    var cur = x;
    path.add(cur);
    frames.add(
      UnionFindFrame(
        parent: List<int>.of(parent),
        size: List<int>.of(base.size),
        path: <int>{cur},
        root: null,
        codeLine: 3,
        note: 'find($x)：从节点 $cur 出发，检查 parent[$cur] 是否等于自己。',
        findCalls: base.findCalls + 1,
        unionCalls: base.unionCalls,
      ),
    );
    while (parent[cur] != cur) {
      cur = parent[cur];
      path.add(cur);
      frames.add(
        UnionFindFrame(
          parent: List<int>.of(parent),
          size: List<int>.of(base.size),
          path: Set<int>.of(path),
          root: null,
          codeLine: 3,
          note: '沿父指针向上：parent 指向节点 $cur，继续查找根。',
          findCalls: base.findCalls + 1,
          unionCalls: base.unionCalls,
        ),
      );
    }
    frames.add(
      UnionFindFrame(
        parent: List<int>.of(parent),
        size: List<int>.of(base.size),
        path: Set<int>.of(path),
        root: cur,
        codeLine: 3,
        note: '找到根节点 $cur（parent[$cur] == $cur）。',
        findCalls: base.findCalls + 1,
        unionCalls: base.unionCalls,
      ),
    );
    final compressed = List<int>.of(parent);
    for (final node in path) {
      compressed[node] = cur;
    }
    frames.add(
      UnionFindFrame(
        parent: compressed,
        size: List<int>.of(base.size),
        path: Set<int>.of(path),
        root: cur,
        codeLine: 4,
        note: path.length <= 2
            ? '路径长度很短，无需压缩；返回根 $cur。'
            : '路径压缩：把路径 ${path.join(' → ')} 上的节点全部直接指向根 $cur，后续查找只需一步。',
        findCalls: base.findCalls + 1,
        unionCalls: base.unionCalls,
      ),
    );
    return frames;
  }

  void _findX() {
    final x = _read(_xController);
    if (x == null || x < 0 || x >= _n) {
      _message('元素下标必须在 0 ~ ${_n - 1} 之间');
      return;
    }
    _appendAll(_findFrames(x, base: _current));
  }

  void _unionXY({int? randomX, int? randomY}) {
    final x = randomX ?? _read(_xController);
    final y = randomY ?? _read(_yController);
    if (x == null || y == null || x < 0 || x >= _n || y < 0 || y >= _n) {
      _message('元素下标必须在 0 ~ ${_n - 1} 之间');
      return;
    }
    final base = _current;
    final parent = List<int>.of(base.parent);
    final size = List<int>.of(base.size);
    final frames = <UnionFindFrame>[];
    int rootOf(int node, String label) {
      var cur = node;
      final path = <int>[cur];
      while (parent[cur] != cur) {
        cur = parent[cur];
        path.add(cur);
      }
      frames.add(
        UnionFindFrame(
          parent: List<int>.of(parent),
          size: List<int>.of(size),
          path: Set<int>.of(path),
          root: cur,
          codeLine: 7,
          note: 'find($label)：沿 ${path.join(' → ')} 找到根 $cur。',
          findCalls: base.findCalls + 2,
          unionCalls: base.unionCalls + 1,
        ),
      );
      return cur;
    }

    final rx = rootOf(x, '$x');
    final ry = rootOf(y, '$y');
    if (rx == ry) {
      frames.add(
        UnionFindFrame(
          parent: List<int>.of(parent),
          size: List<int>.of(size),
          path: <int>{rx},
          root: rx,
          codeLine: 8,
          note: '根相同（都是 $rx）：$x 与 $y 已经在同一集合中，无需合并。',
          findCalls: base.findCalls + 2,
          unionCalls: base.unionCalls + 1,
        ),
      );
      _appendAll(frames);
      return;
    }
    var a = rx;
    var b = ry;
    if (size[a] < size[b]) {
      final tmp = a;
      a = b;
      b = tmp;
    }
    parent[b] = a;
    size[a] += size[b];
    frames.add(
      UnionFindFrame(
        parent: parent,
        size: size,
        path: <int>{a, b},
        root: a,
        codeLine: 10,
        note: '按大小合并：把较小的根 $b 挂到较大的根 $a 下；新集合大小 size[$a] = ${size[a]}。',
        findCalls: base.findCalls + 2,
        unionCalls: base.unionCalls + 1,
      ),
    );
    _appendAll(frames);
  }

  void _randomUnion() {
    final x = _random.nextInt(_n);
    var y = _random.nextInt(_n);
    if (y == x) y = (y + 1) % _n;
    _xController.text = '$x';
    _yController.text = '$y';
    _unionXY(randomX: x, randomY: y);
  }

  void _reset() {
    setState(() => _frames = <UnionFindFrame>[_initialFrame()]);
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final roots = frame.parent.where((p) => frame.parent[p] == p).length;
        return DemoPageScaffold(
          title: S.content('demo.name.union-find', '并查集'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_rounded,
              trailing: DemoText(
                '根数量 = $roots',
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
                    'parent 数组（元素 i 的父节点）',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LabDataStrip(
                    values: frame.parent.map((e) => '$e').toList(),
                    labels: List<String>.generate(_n, (i) => '$i'),
                    active: frame.path,
                    selected: frame.root == null
                        ? const <int>{}
                        : <int>{frame.root!},
                    done: {
                      for (var i = 0; i < _n; i++)
                        if (frame.parent[i] == i) i,
                    },
                    cellWidth: 44,
                    cellHeight: 40,
                  ),
                  const SizedBox(height: 6),
                  DemoText(
                    'size 数组（根节点所在集合大小）',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LabDataStrip(
                    values: frame.size.map((e) => '$e').toList(),
                    labels: List<String>.generate(_n, (i) => '$i'),
                    cellWidth: 44,
                    cellHeight: 34,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '查找路径'),
                      (AppColors.orange, '根节点'),
                      (AppColors.tertiary, '自环根 parent[i] == i'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('当前连通分量', '$roots'),
                      ('find 调用', '${frame.findCalls}'),
                      ('union 调用', '${frame.unionCalls}'),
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
                        width: 84,
                        child: TextField(
                          controller: _xController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: S.demo('元素 x'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 84,
                        child: TextField(
                          controller: _yController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: S.demo('元素 y'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: 'find(x)',
                        icon: Icons.search_rounded,
                        filled: true,
                        onPressed: _findX,
                      ),
                      DemoActionButton(
                        label: 'union(x, y)',
                        icon: Icons.merge_type_rounded,
                        onPressed: _unionXY,
                      ),
                      DemoActionButton(
                        label: '随机合并',
                        icon: Icons.casino_outlined,
                        onPressed: _randomUnion,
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
                    onRandom: _randomUnion,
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
              title: S.aboutTitle(S.content('demo.name.union-find', '并查集')),
              text: '并查集用森林维护不相交集合：find 返回集合代表元，union 合并两个集合。路径压缩与按大小（或按秩）合并使单次操作均摊 O(α(n))，几乎为常数时间。',
            ),
          ],
        );
      },
    );
  }
}
