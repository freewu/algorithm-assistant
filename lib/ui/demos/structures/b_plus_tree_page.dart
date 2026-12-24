import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/demo_text.dart';
import 'multiway_tree_view.dart';

class _BpNode {
  _BpNode({
    required this.id,
    required this.keys,
    required this.leaf,
    List<_BpNode>? children,
  }) : children = children ?? <_BpNode>[];

  final int id;
  List<int> keys;
  bool leaf;
  List<_BpNode> children;
}

class BPlusFrame {
  const BPlusFrame({
    required this.root,
    required this.leafOrder,
    required this.activeNodeIds,
    required this.visitedNodeIds,
    required this.resultNodeIds,
    required this.activeKey,
    required this.resultKeys,
    required this.codeLine,
    required this.note,
    required this.inserts,
    required this.searches,
  });

  final MultiwayNode root;
  final List<int> leafOrder;
  final Set<int> activeNodeIds;
  final Set<int> visitedNodeIds;
  final Set<int> resultNodeIds;
  final int? activeKey;
  final Set<int> resultKeys;
  final int codeLine;
  final String note;
  final int inserts;
  final int searches;
}

/// B+ 树（阶 4）演示：支持插入、查找与叶子链表范围查询。
class BPlusTreePage extends StatefulWidget {
  const BPlusTreePage({super.key});

  @override
  State<BPlusTreePage> createState() => _BPlusTreePageState();
}

class _BPlusTreePageState extends State<BPlusTreePage> with AppAppearanceAware {
  static const _maxKeys = 3;
  static const _maxTotalKeys = 20;
  static const _seedValues = <int>[10, 20, 30, 40, 50, 60, 70];

  static const _pseudo = <String>[
    'search(target):',
    '  cur = root',
    '  while not cur.leaf:',
    '    i = upperBound(cur.keys, target) // 第一个 > target',
    '    cur = cur.children[i]',
    '  if target in cur.keys: return cur',
    '  return null',
    'insert(value):',
    '  cur = root; path = []',
    '  while not cur.leaf:',
    '    i = upperBound(cur.keys, value)',
    '    path.add((cur, i)); cur = cur.children[i]',
    '  按序插入 value（若已存在则忽略）',
    '  if cur.keys > 3:',
    '    分裂叶子：提升右半首键到父节点',
    '    while 父节点 keys > 3:',
    '      分裂内部节点：提升中间键，必要时生成新根',
    'range(lo, hi):',
    '  leaf = searchLeaf(lo)',
    '  沿叶子 next 指针扫描，收集 lo <= key <= hi',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('查找', 'O(log n)'),
      ComplexityEntry('插入', 'O(log n)'),
      ComplexityEntry('范围查询', 'O(log n + k)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: 'B+ 树把所有键都保存在同一层的叶子节点中，内部节点只保存用于导航的分隔键，因此每次查找都会走到叶子。叶子节点之间用 next 指针按序连接，范围查询只需定位起始叶子后顺序扫描即可；相比 B 树，它更适合数据库索引和磁盘存储。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController(
    text: '25',
  );
  final TextEditingController _fromController = TextEditingController(
    text: '20',
  );
  final TextEditingController _toController = TextEditingController(text: '60');

  late _BpNode _root;
  late List<BPlusFrame> _frames;
  var _nextId = 1;
  var _inserts = 0;
  var _searches = 0;

  @override
  void initState() {
    super.initState();
    _resetInternal();
  }

  @override
  void dispose() {
    _player.dispose();
    _valueController.dispose();
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  _BpNode _newNode({
    required List<int> keys,
    required bool leaf,
    List<_BpNode>? children,
  }) => _BpNode(
    id: _nextId++,
    keys: List<int>.of(keys),
    leaf: leaf,
    children: children,
  );

  (MultiwayNode, List<int>) _snapshotTree() {
    final leaves = <int>[];
    MultiwayNode copy(_BpNode node) {
      if (node.leaf) leaves.add(node.id);
      return MultiwayNode(
        id: node.id,
        keys: List<int>.unmodifiable(node.keys),
        leaf: node.leaf,
        children: List<MultiwayNode>.unmodifiable(node.children.map(copy)),
      );
    }

    return (copy(_root), leaves);
  }

  BPlusFrame _frame({
    required Set<int> activeNodeIds,
    required Set<int> visitedNodeIds,
    Set<int> resultNodeIds = const <int>{},
    int? activeKey,
    Set<int> resultKeys = const <int>{},
    required int codeLine,
    required String note,
  }) {
    final (root, leafOrder) = _snapshotTree();
    return BPlusFrame(
      root: root,
      leafOrder: List<int>.unmodifiable(leafOrder),
      activeNodeIds: Set<int>.unmodifiable(activeNodeIds),
      visitedNodeIds: Set<int>.unmodifiable(visitedNodeIds),
      resultNodeIds: Set<int>.unmodifiable(resultNodeIds),
      activeKey: activeKey,
      resultKeys: Set<int>.unmodifiable(resultKeys),
      codeLine: codeLine,
      note: note,
      inserts: _inserts,
      searches: _searches,
    );
  }

  static int _lowerBound(List<int> keys, int value) {
    var lo = 0;
    var hi = keys.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (keys[mid] < value) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    return lo;
  }

  static int _upperBound(List<int> keys, int value) {
    var lo = 0;
    var hi = keys.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (keys[mid] <= value) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    return lo;
  }

  List<_BpNode> _collectLeaves() {
    final out = <_BpNode>[];
    void walk(_BpNode node) {
      if (node.leaf) {
        out.add(node);
        return;
      }
      for (final child in node.children) {
        walk(child);
      }
    }

    walk(_root);
    return out;
  }

  List<int> _allKeys(MultiwayNode node) {
    final out = <int>[];
    void walk(MultiwayNode n) {
      if (n.leaf) {
        out.addAll(n.keys);
        return;
      }
      for (final child in n.children) {
        walk(child);
      }
    }

    walk(node);
    return out;
  }

  int _keyCount(MultiwayNode node) {
    if (node.leaf) return node.keys.length;
    var total = 0;
    for (final child in node.children) {
      total += _keyCount(child);
    }
    return total;
  }

  int _nodeCount(MultiwayNode node) {
    var total = 1;
    for (final child in node.children) {
      total += _nodeCount(child);
    }
    return total;
  }

  int _leafCount(MultiwayNode node) {
    if (node.leaf) return 1;
    var total = 0;
    for (final child in node.children) {
      total += _leafCount(child);
    }
    return total;
  }

  int _height(MultiwayNode node) {
    if (node.children.isEmpty) return 1;
    var childHeight = 0;
    for (final child in node.children) {
      childHeight = max(childHeight, _height(child));
    }
    return childHeight + 1;
  }

  void _resetInternal() {
    _nextId = 1;
    _inserts = 0;
    _searches = 0;
    _root = _newNode(keys: const <int>[], leaf: true);
    for (final value in _seedValues) {
      _insertCore(value, null);
    }
    _fromController.text = '20';
    _toController.text = '60';
    _frames = <BPlusFrame>[
      _frame(
        activeNodeIds: const <int>{},
        visitedNodeIds: const <int>{},
        codeLine: 0,
        note:
            '初始 B+ 树由键 ${_seedValues.join(', ')} 依次插入构造：内部节点只存分隔键，所有键都在同一层叶子节点中，叶子之间用 next 指针按序相连。',
      ),
    ];
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  int? _readValue() {
    final parsed = int.tryParse(_valueController.text.trim());
    if (parsed == null) {
      _message('请输入有效的整数');
      return null;
    }
    return parsed;
  }

  void _commit(List<BPlusFrame> frames) {
    if (frames.isEmpty) return;
    setState(() => _frames = frames);
    _player.load(frames.length, autoPlay: true);
  }

  void _reset() {
    _resetInternal();
    setState(() {});
    _player.load(1);
  }

  bool _insertCore(int value, List<BPlusFrame>? out) {
    var cur = _root;
    final path = <(_BpNode, int)>[];
    final visited = <int>{_root.id};
    while (!cur.leaf) {
      final index = _upperBound(cur.keys, value);
      final boundary = index < cur.keys.length
          ? cur.keys[index]
          : cur.keys.last;
      if (out != null) {
        out.add(
          _frame(
            activeNodeIds: <int>{cur.id},
            visitedNodeIds: visited,
            activeKey: boundary,
            codeLine: 10,
            note:
                '在内部节点 [${cur.keys.join(', ')}] 中比较 $value：沿第 ${index + 1} 个子节点向下插入。',
          ),
        );
      }
      path.add((cur, index));
      cur = cur.children[index];
      visited.add(cur.id);
    }

    final insertIndex = _lowerBound(cur.keys, value);
    if (insertIndex < cur.keys.length && cur.keys[insertIndex] == value) {
      if (out != null) {
        out.add(
          _frame(
            activeNodeIds: <int>{cur.id},
            visitedNodeIds: visited,
            resultNodeIds: <int>{cur.id},
            activeKey: value,
            resultKeys: <int>{value},
            codeLine: 12,
            note: '叶子节点 [${cur.keys.join(', ')}] 中已存在键 $value，B+ 树不保存重复键。',
          ),
        );
      }
      return false;
    }
    cur.keys.insert(insertIndex, value);
    if (out != null) {
      _inserts++;
      out.add(
        _frame(
          activeNodeIds: <int>{cur.id},
          visitedNodeIds: visited,
          resultNodeIds: <int>{cur.id},
          activeKey: value,
          resultKeys: <int>{value},
          codeLine: 12,
          note: '把 $value 按序插入叶子节点，得到 [${cur.keys.join(', ')}]。',
        ),
      );
    }

    var node = cur;
    var pathIndex = path.length - 1;
    while (node.keys.length > _maxKeys) {
      final isLeaf = node.leaf;
      final keys = node.keys;
      final children = node.children;
      final mid = keys.length ~/ 2;
      late final List<int> leftKeys;
      late final List<int> rightKeys;
      late final List<_BpNode>? leftChildren;
      late final List<_BpNode>? rightChildren;
      late final int promoted;
      if (isLeaf) {
        leftKeys = keys.sublist(0, mid);
        rightKeys = keys.sublist(mid);
        promoted = rightKeys.first;
        leftChildren = null;
        rightChildren = null;
      } else {
        leftKeys = keys.sublist(0, mid);
        promoted = keys[mid];
        rightKeys = keys.sublist(mid + 1);
        leftChildren = children.sublist(0, mid + 1);
        rightChildren = children.sublist(mid + 1);
      }
      node.keys = leftKeys;
      if (!isLeaf) node.children = leftChildren!;
      final right = _newNode(
        keys: rightKeys,
        leaf: isLeaf,
        children: rightChildren,
      );

      _BpNode? parent;
      if (pathIndex >= 0) {
        final (p, index) = path[pathIndex];
        parent = p;
        parent.keys.insert(index, promoted);
        parent.children.insert(index + 1, right);
      }

      final leftKeysText = '[${leftKeys.join(', ')}]';
      final rightKeysText = '[${rightKeys.join(', ')}]';
      if (parent == null) {
        final newRoot = _newNode(
          keys: <int>[promoted],
          leaf: false,
          children: <_BpNode>[node, right],
        );
        _root = newRoot;
        if (out != null) {
          out.add(
            _frame(
              activeNodeIds: <int>{newRoot.id},
              visitedNodeIds: <int>{newRoot.id},
              resultNodeIds: <int>{node.id, right.id},
              activeKey: promoted,
              resultKeys: <int>{promoted},
              codeLine: isLeaf ? 14 : 16,
              note: isLeaf
                  ? '根节点是叶子且键数超过 3：拆分为 $leftKeysText 与 $rightKeysText，提升右半首键 $promoted 生成新根。'
                  : '内部节点键数超过 3：提升中间键 $promoted，拆分为 $leftKeysText 与 $rightKeysText，并创建新根。',
            ),
          );
        }
        break;
      }

      final parentOverflow = parent.keys.length > _maxKeys;
      if (out != null) {
        final note = isLeaf
            ? parentOverflow
                  ? '叶子节点键数超过 3：拆分为 $leftKeysText 与 $rightKeysText，提升右半首键 $promoted 到父节点；父节点也超过 3 个键。'
                  : '叶子节点键数超过 3：拆分为 $leftKeysText 与 $rightKeysText，提升右半首键 $promoted 到父节点，插入完成。'
            : parentOverflow
            ? '内部节点键数超过 3：提升中间键 $promoted，拆分为 $leftKeysText 与 $rightKeysText 到父节点；父节点也超过 3 个键。'
            : '内部节点键数超过 3：提升中间键 $promoted，拆分为 $leftKeysText 与 $rightKeysText 并挂到父节点，插入完成。';
        out.add(
          _frame(
            activeNodeIds: <int>{parent.id},
            visitedNodeIds: <int>{...visited, parent.id, node.id, right.id},
            resultNodeIds: <int>{right.id},
            activeKey: promoted,
            resultKeys: <int>{promoted},
            codeLine: isLeaf ? 14 : 16,
            note: note,
          ),
        );
      }
      if (!parentOverflow) break;
      node = parent;
      pathIndex--;
    }
    return true;
  }

  void _insert() {
    final value = _readValue();
    if (value == null) return;
    final allKeys = _allKeys(_snapshotTree().$1);
    if (allKeys.length >= _maxTotalKeys) {
      _message('演示最多展示 $_maxTotalKeys 个键');
      return;
    }
    final frames = <BPlusFrame>[];
    _insertCore(value, frames);
    _commit(frames);
  }

  void _search() {
    final target = _readValue();
    if (target == null) return;
    final frames = <BPlusFrame>[];
    final visited = <int>{};
    _searches++;
    var cur = _root;
    while (!cur.leaf) {
      visited.add(cur.id);
      final index = _upperBound(cur.keys, target);
      final boundary = index < cur.keys.length
          ? cur.keys[index]
          : cur.keys.last;
      frames.add(
        _frame(
          activeNodeIds: <int>{cur.id},
          visitedNodeIds: visited,
          activeKey: boundary,
          codeLine: 3,
          note:
              '在内部节点 [${cur.keys.join(', ')}] 中比较 $target：沿第 ${index + 1} 个子节点向下查找。',
        ),
      );
      cur = cur.children[index];
    }
    visited.add(cur.id);
    final index = _lowerBound(cur.keys, target);
    if (index < cur.keys.length && cur.keys[index] == target) {
      frames.add(
        _frame(
          activeNodeIds: <int>{cur.id},
          visitedNodeIds: visited,
          resultNodeIds: <int>{cur.id},
          activeKey: target,
          resultKeys: <int>{target},
          codeLine: 5,
          note: '在叶子节点 [${cur.keys.join(', ')}] 中找到键 $target。',
        ),
      );
    } else {
      frames.add(
        _frame(
          activeNodeIds: <int>{cur.id},
          visitedNodeIds: visited,
          activeKey: index < cur.keys.length
              ? cur.keys[index]
              : (cur.keys.isEmpty ? null : cur.keys.last),
          codeLine: 6,
          note: '到达叶子节点 [${cur.keys.join(', ')}]，未找到键 $target。',
        ),
      );
    }
    _commit(frames);
  }

  void _rangeQuery() {
    final lo = int.tryParse(_fromController.text.trim());
    final hi = int.tryParse(_toController.text.trim());
    if (lo == null || hi == null) {
      _message('请输入有效的范围（起点 ≤ 终点）');
      return;
    }
    if (lo > hi) {
      _message('范围起点不能大于终点');
      return;
    }
    final frames = <BPlusFrame>[];
    final visited = <int>{};
    _searches++;
    var cur = _root;
    while (!cur.leaf) {
      visited.add(cur.id);
      final index = _upperBound(cur.keys, lo);
      final boundary = index < cur.keys.length
          ? cur.keys[index]
          : cur.keys.last;
      frames.add(
        _frame(
          activeNodeIds: <int>{cur.id},
          visitedNodeIds: visited,
          activeKey: boundary,
          codeLine: 18,
          note:
              '范围查询 [$lo, $hi]：在内部节点 [${cur.keys.join(', ')}] 中比较下界 $lo，进入第 ${index + 1} 个子节点。',
        ),
      );
      cur = cur.children[index];
    }
    visited.add(cur.id);

    final leaves = _collectLeaves();
    var leafIndex = leaves.indexWhere((leaf) => leaf.id == cur.id);
    if (leafIndex < 0) leafIndex = 0;
    final matched = <int>[];
    final matchedLeaves = <int>{};
    for (var i = leafIndex; i < leaves.length; i++) {
      final leaf = leaves[i];
      if (leaf.keys.isNotEmpty && leaf.keys.first > hi) break;
      final inRange = leaf.keys.where((key) => key >= lo && key <= hi).toList();
      if (inRange.isNotEmpty) {
        matched.addAll(inRange);
        matchedLeaves.add(leaf.id);
      }
      frames.add(
        _frame(
          activeNodeIds: <int>{leaf.id},
          visitedNodeIds: <int>{...visited, leaf.id},
          resultNodeIds: inRange.isEmpty ? const <int>{} : <int>{leaf.id},
          resultKeys: inRange.toSet(),
          codeLine: 19,
          note: inRange.isEmpty
              ? '扫描叶子节点 [${leaf.keys.join(', ')}]：没有落在范围 $lo..$hi 内的键。'
              : '扫描叶子节点 [${leaf.keys.join(', ')}]：落在范围 $lo..$hi 内的键为 ${inRange.join(', ')}。',
        ),
      );
      if (leaf.keys.isNotEmpty && leaf.keys.last > hi) break;
    }

    if (matched.isEmpty) {
      frames.add(
        _frame(
          activeNodeIds: const <int>{},
          visitedNodeIds: visited,
          codeLine: 19,
          note: '范围查询 [$lo, $hi] 完成：没有找到任何键。',
        ),
      );
    } else {
      frames.add(
        _frame(
          activeNodeIds: const <int>{},
          visitedNodeIds: <int>{...visited, ...matchedLeaves},
          resultNodeIds: matchedLeaves,
          resultKeys: matched.toSet(),
          codeLine: 19,
          note:
              '范围查询 [$lo, $hi] 完成：共找到 ${matched.length} 个键：${matched.join(', ')}。',
        ),
      );
    }
    _commit(frames);
  }

  void _randomInsert() {
    final existing = _allKeys(_snapshotTree().$1);
    if (existing.length >= _maxTotalKeys) {
      _message('演示最多展示 $_maxTotalKeys 个键');
      return;
    }
    var value = _random.nextInt(99) + 1;
    var guard = 0;
    while (existing.contains(value) && guard++ < 80) {
      value = _random.nextInt(99) + 1;
    }
    _valueController.text = '$value';
    _insert();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        return DemoPageScaffold(
          title: S.content('demo.name.b-plus-tree', 'B+ 树'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_rounded,
              trailing: DemoText(
                '阶数 4（最多 3 个键）',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MultiwayTreeView(
                    root: frame.root,
                    activeNodeIds: frame.activeNodeIds,
                    visitedNodeIds: frame.visitedNodeIds,
                    resultNodeIds: frame.resultNodeIds,
                    activeKey: frame.activeKey,
                    resultKeys: frame.resultKeys,
                    leafLinkIds: frame.leafOrder,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, '当前节点 / 比较键'),
                      (AppColors.primary, '已访问路径'),
                      (AppColors.tertiary, '命中 / 新增键'),
                      (AppColors.violet, '叶子节点 / next 指针'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点数', '${_nodeCount(frame.root)}'),
                      ('叶子数', '${_leafCount(frame.root)}'),
                      ('键值数', '${_keyCount(frame.root)}'),
                      ('树高', '${_height(frame.root)}'),
                      ('插入次数', '${frame.inserts}'),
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
                        width: 108,
                        child: TextField(
                          controller: _valueController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('键值 k'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                          onSubmitted: (_) => _insert(),
                        ),
                      ),
                      DemoActionButton(
                        label: '插入',
                        icon: Icons.add_rounded,
                        filled: true,
                        onPressed: _insert,
                      ),
                      DemoActionButton(
                        label: '查找',
                        icon: Icons.search_rounded,
                        onPressed: _search,
                      ),
                      DemoActionButton(
                        label: '随机插入',
                        icon: Icons.casino_outlined,
                        onPressed: _randomInsert,
                      ),
                      DemoActionButton(
                        label: '重置',
                        icon: Icons.restart_alt_rounded,
                        onPressed: _reset,
                      ),
                      SizedBox(
                        width: 86,
                        child: TextField(
                          controller: _fromController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('起始'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 86,
                        child: TextField(
                          controller: _toController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('结束'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '范围查询',
                        icon: Icons.linear_scale_rounded,
                        onPressed: _rangeQuery,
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
                    onRandom: _randomInsert,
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
              title: S.aboutTitle(S.content('demo.name.b-plus-tree', 'B+ 树')),
              text: 'B+ 树是 B 树的变体：所有键都存放在叶子节点，内部节点只保留分隔键用于导航，所有叶子位于同一层并通过 next 指针连成有序链表。因此查找、插入和单点查询是 O(log n)，范围查询只需定位起始叶子后顺着链表扫描，额外代价与结果数量 k 成正比，即 O(log n + k)。',
            ),
          ],
        );
      },
    );
  }
}
