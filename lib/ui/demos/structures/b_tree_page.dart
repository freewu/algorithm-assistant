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

class _BNode {
  _BNode({
    required this.id,
    required this.keys,
    required this.leaf,
    List<_BNode>? children,
  }) : children = children ?? <_BNode>[];

  final int id;
  List<int> keys;
  bool leaf;
  List<_BNode> children;
}

class BTreeFrame {
  const BTreeFrame({
    required this.root,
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

/// B 树（2-3-4 树，阶 4）演示：支持插入（自顶向下分裂）与查找。
class BTreePage extends StatefulWidget {
  const BTreePage({super.key});

  @override
  State<BTreePage> createState() => _BTreePageState();
}

class _BTreePageState extends State<BTreePage> with AppAppearanceAware {
  static const _maxKeys = 3;
  static const _maxTotalKeys = 20;
  static const _seedValues = <int>[10, 20, 30, 40, 50, 60, 70];

  static const _pseudo = <String>[
    'search(target):',
    '  cur = root',
    '  while cur != null:',
    '    i = lowerBound(cur.keys, target)',
    '    if i < len and cur.keys[i] == target: return cur',
    '    if cur.leaf: return null',
    '    cur = cur.children[i]',
    'insert(value):',
    '  if root is full: root = splitRoot(root)',
    '  cur = root',
    '  while not cur.leaf:',
    '    i = lowerBound(cur.keys, value)',
    '    if cur.children[i] is full:',
    '      splitChild(cur, i)        // 中位数提升到父节点',
    '      i = lowerBound(cur.keys, value)',
    '    cur = cur.children[i]',
    '  按序插入 value（若已存在则忽略）',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('查找', 'O(log n)'),
      ComplexityEntry('插入', 'O(log n)'),
      ComplexityEntry('分裂', 'O(1) 每次'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: 'B 树（阶 4，即 2-3-4 树）的每个节点最多保存 3 个键、最多拥有 4 个子节点；除根节点外每个节点至少有 1 个键。插入前遇到已满的子节点就先把它分裂，将中位数提升到父节点，因此所有叶子始终在同一层，树高保持在 O(log n)。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController(
    text: '25',
  );

  late _BNode _root;
  late List<BTreeFrame> _frames;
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
    super.dispose();
  }

  _BNode _newNode({
    required List<int> keys,
    required bool leaf,
    List<_BNode>? children,
  }) => _BNode(
    id: _nextId++,
    keys: List<int>.of(keys),
    leaf: leaf,
    children: children,
  );

  MultiwayNode _snapshot(_BNode node) => MultiwayNode(
    id: node.id,
    keys: List<int>.unmodifiable(node.keys),
    leaf: node.leaf,
    children: List<MultiwayNode>.unmodifiable(node.children.map(_snapshot)),
  );

  BTreeFrame _frame({
    required Set<int> activeNodeIds,
    required Set<int> visitedNodeIds,
    Set<int> resultNodeIds = const <int>{},
    int? activeKey,
    Set<int> resultKeys = const <int>{},
    required int codeLine,
    required String note,
  }) => BTreeFrame(
    root: _snapshot(_root),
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

  int _keyCount(MultiwayNode node) {
    var total = node.keys.length;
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

  int _height(MultiwayNode node) {
    if (node.children.isEmpty) return 1;
    var childHeight = 0;
    for (final child in node.children) {
      childHeight = max(childHeight, _height(child));
    }
    return childHeight + 1;
  }

  List<int> _collectKeys(MultiwayNode node) {
    final out = <int>[];
    void walk(MultiwayNode n) {
      out.addAll(n.keys);
      for (final child in n.children) {
        walk(child);
      }
    }

    walk(node);
    return out;
  }

  void _resetInternal() {
    _nextId = 1;
    _inserts = 0;
    _searches = 0;
    _root = _newNode(keys: const <int>[], leaf: true);
    for (final value in _seedValues) {
      _insertCore(value, null);
    }
    final note = '初始 B 树由键 ⟦0⟧ 依次插入构造：每个节点最多 3 个键、4 个子节点。'.replaceAll(
      '⟦0⟧',
      _seedValues.join(', '),
    );
    _frames = <BTreeFrame>[
      _frame(
        activeNodeIds: const <int>{},
        visitedNodeIds: const <int>{},
        codeLine: 0,
        note: note,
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

  void _commit(List<BTreeFrame> frames) {
    if (frames.isEmpty) return;
    setState(() => _frames = frames);
    _player.load(frames.length, autoPlay: true);
  }

  void _reset() {
    _resetInternal();
    setState(() {});
    _player.load(1);
  }

  /// 自顶向下分裂根节点，返回提升的中位数与拆分后的左右节点。
  (int, _BNode, _BNode, _BNode) _splitRoot() {
    final old = _root;
    final mid = old.keys.length ~/ 2;
    final promoted = old.keys[mid];
    final right = _newNode(
      keys: old.keys.sublist(mid + 1),
      leaf: old.leaf,
      children: old.leaf ? null : old.children.sublist(mid + 1),
    );
    old.keys = old.keys.sublist(0, mid);
    if (!old.leaf) {
      old.children = old.children.sublist(0, mid + 1);
    }
    final newRoot = _newNode(
      keys: <int>[promoted],
      leaf: false,
      children: <_BNode>[old, right],
    );
    _root = newRoot;
    return (promoted, old, right, newRoot);
  }

  /// 分裂父节点的第 index 个子节点，把中位数提升到父节点。
  (int, _BNode, _BNode) _splitChild(_BNode parent, int index) {
    final child = parent.children[index];
    final mid = child.keys.length ~/ 2;
    final promoted = child.keys[mid];
    final right = _newNode(
      keys: child.keys.sublist(mid + 1),
      leaf: child.leaf,
      children: child.leaf ? null : child.children.sublist(mid + 1),
    );
    child.keys = child.keys.sublist(0, mid);
    if (!child.leaf) {
      child.children = child.children.sublist(0, mid + 1);
    }
    parent.keys.insert(index, promoted);
    parent.children.insert(index + 1, right);
    return (promoted, child, right);
  }

  bool _insertCore(int value, List<BTreeFrame>? out) {
    final initialVisited = <int>{_root.id};
    if (_root.keys.length >= _maxKeys) {
      final (promoted, left, right, newRoot) = _splitRoot();
      if (out != null) {
        out.add(
          _frame(
            activeNodeIds: <int>{newRoot.id},
            visitedNodeIds: <int>{newRoot.id},
            resultNodeIds: <int>{left.id, right.id},
            activeKey: promoted,
            resultKeys: <int>{promoted},
            codeLine: 8,
            note: '根节点已满：提升中位数 ⟦0⟧ 生成新根，左右子节点分别为 ⟦1⟧ 与 ⟦2⟧。'
                .replaceAll('⟦0⟧', '$promoted')
                .replaceAll('⟦1⟧', left.keys.join(', '))
                .replaceAll('⟦2⟧', right.keys.join(', ')),
          ),
        );
      }
      initialVisited
        ..clear()
        ..add(newRoot.id);
    }

    var cur = _root;
    final visited = <int>{...initialVisited};
    while (!cur.leaf) {
      final keyIndex = _lowerBound(cur.keys, value);
      if (keyIndex < cur.keys.length && cur.keys[keyIndex] == value) {
        if (out != null) {
          out.add(
            _frame(
              activeNodeIds: <int>{cur.id},
              visitedNodeIds: visited,
              resultNodeIds: <int>{cur.id},
              activeKey: value,
              resultKeys: <int>{value},
              codeLine: 16,
              note: '节点 ⟦0⟧ 中已存在键 ⟦1⟧，B 树不保存重复键。'
                  .replaceAll('⟦0⟧', '[${cur.keys.join(', ')}]')
                  .replaceAll('⟦1⟧', '$value'),
            ),
          );
        }
        return false;
      }
      final boundary = keyIndex < cur.keys.length
          ? cur.keys[keyIndex]
          : cur.keys.last;
      if (out != null) {
        out.add(
          _frame(
            activeNodeIds: <int>{cur.id},
            visitedNodeIds: visited,
            activeKey: boundary,
            codeLine: 11,
            note: '在节点 ⟦0⟧ 中比较 ⟦1⟧：进入第 ⟦2⟧ 个子节点。'
                .replaceAll('⟦0⟧', '[${cur.keys.join(', ')}]')
                .replaceAll('⟦1⟧', '$value')
                .replaceAll('⟦2⟧', '${keyIndex + 1}'),
          ),
        );
      }
      if (cur.children[keyIndex].keys.length >= _maxKeys) {
        final (promoted, left, right) = _splitChild(cur, keyIndex);
        if (out != null) {
          out.add(
            _frame(
              activeNodeIds: <int>{cur.id},
              visitedNodeIds: visited,
              resultNodeIds: <int>{left.id, right.id},
              activeKey: promoted,
              resultKeys: <int>{promoted},
              codeLine: 13,
              note: '子节点已满：提升中位数 ⟦0⟧ 到父节点，拆分为 ⟦1⟧ 与 ⟦2⟧。'
                  .replaceAll('⟦0⟧', '$promoted')
                  .replaceAll('⟦1⟧', left.keys.join(', '))
                  .replaceAll('⟦2⟧', right.keys.join(', ')),
            ),
          );
        }
        final splitIndex = _lowerBound(cur.keys, value);
        if (splitIndex < cur.keys.length && cur.keys[splitIndex] == value) {
          if (out != null) {
            out.add(
              _frame(
                activeNodeIds: <int>{cur.id},
                visitedNodeIds: visited,
                resultNodeIds: <int>{cur.id},
                activeKey: value,
                resultKeys: <int>{value},
                codeLine: 16,
                note: '提升后的节点 ⟦0⟧ 中已存在键 ⟦1⟧，B 树不保存重复键。'
                    .replaceAll('⟦0⟧', '[${cur.keys.join(', ')}]')
                    .replaceAll('⟦1⟧', '$value'),
              ),
            );
          }
          return false;
        }
        cur = cur.children[splitIndex];
      } else {
        cur = cur.children[keyIndex];
      }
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
            codeLine: 16,
            note: '在叶子节点 ⟦0⟧ 中已存在键 ⟦1⟧，不重复插入。'
                .replaceAll('⟦0⟧', '[${cur.keys.join(', ')}]')
                .replaceAll('⟦1⟧', '$value'),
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
          codeLine: 16,
          note: '把 ⟦0⟧ 按序插入叶子节点，得到 ⟦1⟧。'
              .replaceAll('⟦0⟧', '$value')
              .replaceAll('⟦1⟧', '[${cur.keys.join(', ')}]'),
        ),
      );
    }
    return true;
  }

  void _insert() {
    final value = _readValue();
    if (value == null) return;
    if (_keyCount(_snapshot(_root)) >= _maxTotalKeys) {
      _message('演示最多展示 ⟦0⟧ 个键'.replaceAll('⟦0⟧', '$_maxTotalKeys'));
      return;
    }
    final frames = <BTreeFrame>[];
    _insertCore(value, frames);
    _commit(frames);
  }

  void _search() {
    final target = _readValue();
    if (target == null) return;
    final frames = <BTreeFrame>[];
    final visited = <int>{};
    _searches++;
    var cur = _root;
    while (true) {
      visited.add(cur.id);
      final keyIndex = _lowerBound(cur.keys, target);
      final boundary = cur.keys.isEmpty
          ? null
          : (keyIndex < cur.keys.length ? cur.keys[keyIndex] : cur.keys.last);
      if (keyIndex < cur.keys.length && cur.keys[keyIndex] == target) {
        frames.add(
          _frame(
            activeNodeIds: <int>{cur.id},
            visitedNodeIds: visited,
            resultNodeIds: <int>{cur.id},
            activeKey: target,
            resultKeys: <int>{target},
            codeLine: 4,
            note: '在节点 ⟦0⟧ 中找到目标 ⟦1⟧。'
                .replaceAll('⟦0⟧', '[${cur.keys.join(', ')}]')
                .replaceAll('⟦1⟧', '$target'),
          ),
        );
        break;
      }
      if (cur.leaf) {
        frames.add(
          _frame(
            activeNodeIds: <int>{cur.id},
            visitedNodeIds: visited,
            activeKey: boundary,
            codeLine: 5,
            note: '到达叶子节点 ⟦0⟧，树中不存在 ⟦1⟧。'
                .replaceAll('⟦0⟧', '[${cur.keys.join(', ')}]')
                .replaceAll('⟦1⟧', '$target'),
          ),
        );
        break;
      }
      frames.add(
        _frame(
          activeNodeIds: <int>{cur.id},
          visitedNodeIds: visited,
          activeKey: boundary,
          codeLine: 3,
          note: '在节点 ⟦0⟧ 中比较 ⟦1⟧：进入第 ⟦2⟧ 个子节点。'
              .replaceAll('⟦0⟧', '[${cur.keys.join(', ')}]')
              .replaceAll('⟦1⟧', '$target')
              .replaceAll('⟦2⟧', '${keyIndex + 1}'),
        ),
      );
      cur = cur.children[keyIndex];
    }
    _commit(frames);
  }

  void _randomInsert() {
    final existing = _collectKeys(_snapshot(_root));
    if (existing.length >= _maxTotalKeys) {
      _message('演示最多展示 ⟦0⟧ 个键'.replaceAll('⟦0⟧', '$_maxTotalKeys'));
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
          title: S.content('demo.name.b-tree', 'B 树'),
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
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, '当前节点 / 比较键'),
                      (AppColors.primary, '已访问路径'),
                      (AppColors.tertiary, '命中 / 新增键'),
                      (AppColors.violet, '叶子节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点数', '${_nodeCount(frame.root)}'),
                      ('键值数', '${_keyCount(frame.root)}'),
                      ('树高', '${_height(frame.root)}'),
                      ('插入次数', '${frame.inserts}'),
                      ('查找次数', '${frame.searches}'),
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
              title: S.aboutTitle(S.content('demo.name.b-tree', 'B 树')),
              text: 'B 树是一种多路平衡搜索树，常用于数据库索引与文件系统。阶为 4 的 B 树又称 2-3-4 树：每个节点最多保存 3 个键、4 个子节点，插入时遇到满节点就先分裂并提升中位数，保证所有叶子位于同一层，查找、插入与删除均为 O(log n)。',
            ),
          ],
        );
      },
    );
  }
}
