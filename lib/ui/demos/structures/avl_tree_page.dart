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

class AvlSnapshot {
  const AvlSnapshot({
    required this.value,
    required this.height,
    this.left,
    this.right,
  });

  final int value;
  final int height;
  final AvlSnapshot? left;
  final AvlSnapshot? right;
}

class _AvlNode {
  _AvlNode(this.value);

  int value;
  int height = 1;
  _AvlNode? left;
  _AvlNode? right;
}

class AvlFrame {
  const AvlFrame({
    required this.root,
    required this.highlighted,
    required this.codeLine,
    required this.note,
    required this.rotations,
    required this.inserts,
  });

  final AvlSnapshot? root;
  final Set<int> highlighted;
  final int codeLine;
  final String note;
  final int rotations;
  final int inserts;
}

/// AVL 自平衡二叉搜索树演示：插入后通过单旋 / 双旋保持平衡。
class AvlTreePage extends StatefulWidget {
  const AvlTreePage({super.key});

  @override
  State<AvlTreePage> createState() => _AvlTreePageState();
}

class _AvlTreePageState extends State<AvlTreePage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'insert(v):',
    '  if node == null: return Node(v)',
    '  if v < node.val: node.left = insert(node.left, v)',
    '  else if v > node.val: node.right = insert(node.right, v)',
    '  else: return node                 // 不重复插入',
    '  node.height = 1 + max(height(left), height(right))',
    '  balance = height(left) - height(right)',
    '  if balance > 1 && v < left.val:  return rightRotate(node) // LL',
    '  if balance > 1 && v > left.val:  left = leftRotate(left); return rightRotate(node) // LR',
    '  if balance < -1 && v > right.val: return leftRotate(node)  // RR',
    '  if balance < -1 && v < right.val: right = rightRotate(right); return leftRotate(node) // RL',
    '  return node',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('查找', 'O(log n)'),
      ComplexityEntry('插入（含旋转）', 'O(log n)'),
      ComplexityEntry('删除（含旋转）', 'O(log n)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: 'AVL 树要求任意节点左右子树高度差（平衡因子）不超过 1。插入后沿路径回溯更新高度，失衡时通过 LL / RR / LR / RL 四种旋转在 O(1) 时间内恢复平衡，因此树高始终是 O(log n)。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();
  late List<AvlFrame> _frames;
  late _AvlNode? _root;
  var _rotations = 0;
  var _inserts = 0;

  @override
  void initState() {
    super.initState();
    _resetInternal(
      values: const <int>[30, 20, 40, 10, 25, 35, 50],
      initialNote:
          '初始 AVL 树包含节点 [30, 20, 40, 10, 25, 35, 50]，每个节点的左右子树高度差不超过 1。',
    );
  }

  @override
  void dispose() {
    _player.dispose();
    _valueController.dispose();
    super.dispose();
  }

  int _h(_AvlNode? node) => node?.height ?? 0;

  void _updateHeight(_AvlNode node) {
    node.height = 1 + max(_h(node.left), _h(node.right));
  }

  int _balance(_AvlNode node) => _h(node.left) - _h(node.right);

  _AvlNode _rotateRight(_AvlNode y) {
    final x = y.left!;
    final t = x.right;
    x.right = y;
    y.left = t;
    _updateHeight(y);
    _updateHeight(x);
    return x;
  }

  _AvlNode _rotateLeft(_AvlNode x) {
    final y = x.right!;
    final t = y.left;
    y.left = x;
    x.right = t;
    _updateHeight(x);
    _updateHeight(y);
    return y;
  }

  AvlSnapshot? _snapshot(_AvlNode? node) {
    if (node == null) return null;
    return AvlSnapshot(
      value: node.value,
      height: node.height,
      left: _snapshot(node.left),
      right: _snapshot(node.right),
    );
  }

  List<int> _collectValues(_AvlNode? node) {
    final out = <int>[];
    if (node == null) return out;
    out.addAll(_collectValues(node.left));
    out.add(node.value);
    out.addAll(_collectValues(node.right));
    return out;
  }

  void _silentInsert(int value) {
    _AvlNode? insert(_AvlNode? node) {
      if (node == null) return _AvlNode(value);
      if (value < node.value) {
        node.left = insert(node.left);
      } else if (value > node.value) {
        node.right = insert(node.right);
      } else {
        return node;
      }
      _updateHeight(node);
      final bf = _balance(node);
      if (bf > 1 && value < node.left!.value) return _rotateRight(node);
      if (bf > 1 && value > node.left!.value) {
        node.left = _rotateLeft(node.left!);
        return _rotateRight(node);
      }
      if (bf < -1 && value > node.right!.value) return _rotateLeft(node);
      if (bf < -1 && value < node.right!.value) {
        node.right = _rotateRight(node.right!);
        return _rotateLeft(node);
      }
      return node;
    }

    _root = insert(_root);
  }

  void _resetInternal({List<int>? values, String? initialNote}) {
    _root = null;
    _rotations = 0;
    _inserts = 0;
    final seed = values ?? const <int>[30, 20, 40, 10, 25, 35, 50];
    for (final v in seed) {
      _silentInsert(v);
    }
    _frames = <AvlFrame>[
      AvlFrame(
        root: _snapshot(_root),
        highlighted: const <int>{},
        codeLine: 0,
        note: initialNote ?? '已重置 AVL 树。',
        rotations: 0,
        inserts: 0,
      ),
    ];
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  void _commit(List<AvlFrame> frames) {
    setState(() => _frames = frames);
    _player.load(_frames.length);
  }

  void _insert() {
    final value = int.tryParse(_valueController.text.trim());
    if (value == null) {
      _message('请输入有效的整数');
      return;
    }
    if (_collectValues(_root).length >= 15) {
      _message('演示最多展示 15 个节点');
      return;
    }
    final frames = <AvlFrame>[];
    final baseRotations = _rotations;
    if (_root == null) {
      _root = _AvlNode(value);
      _inserts++;
      frames.add(
        AvlFrame(
          root: _snapshot(_root),
          highlighted: <int>{value},
          codeLine: 0,
          note: '树为空，把 $value 作为根节点。',
          rotations: _rotations,
          inserts: _inserts,
        ),
      );
      _commit(frames);
      return;
    }
    final ancestors = <(_AvlNode, bool)>[];
    var cur = _root!;
    var duplicate = false;
    while (true) {
      frames.add(
        AvlFrame(
          root: _snapshot(_root),
          highlighted: <int>{cur.value},
          codeLine: 2,
          note: value == cur.value
              ? '比较 $value 与节点 ${cur.value}：键值相同，AVL 树不保存重复键。'
              : '比较 $value 与节点 ${cur.value}：${value < cur.value ? '更小，向左子树' : '更大，向右子树'}。',
          rotations: _rotations,
          inserts: _inserts,
        ),
      );
      if (value == cur.value) {
        duplicate = true;
        break;
      }
      if (value < cur.value) {
        ancestors.add((cur, true));
        if (cur.left == null) {
          cur.left = _AvlNode(value);
          break;
        }
        cur = cur.left!;
      } else {
        ancestors.add((cur, false));
        if (cur.right == null) {
          cur.right = _AvlNode(value);
          break;
        }
        cur = cur.right!;
      }
    }
    if (duplicate) {
      _commit(frames);
      return;
    }
    _inserts++;
    frames.add(
      AvlFrame(
        root: _snapshot(_root),
        highlighted: <int>{value},
        codeLine: 2,
        note: '把 $value 插入到空位，接下来沿路径回溯更新高度并检查平衡因子。',
        rotations: _rotations,
        inserts: _inserts,
      ),
    );
    var rootChanged = false;
    for (var i = ancestors.length - 1; i >= 0; i--) {
      final node = ancestors[i].$1;
      _updateHeight(node);
      final bf = _balance(node);
      _AvlNode? rotated;
      String? rotationNote;
      if (bf > 1 && value < node.left!.value) {
        rotated = _rotateRight(node);
        rotationNote =
            '节点 ${node.value} 平衡因子 $bf（左重），新节点插入在左子树的左侧：LL 型，执行一次右旋。';
      } else if (bf > 1 && value > node.left!.value) {
        node.left = _rotateLeft(node.left!);
        rotated = _rotateRight(node);
        rotationNote =
            '节点 ${node.value} 平衡因子 $bf（左重），插入在左子树的右侧：LR 型，先对左孩子左旋，再对 ${node.value} 右旋。';
      } else if (bf < -1 && value > node.right!.value) {
        rotated = _rotateLeft(node);
        rotationNote = '节点 ${node.value} 平衡因子 $bf（右重），插入在右子树的右侧：RR 型，执行一次左旋。';
      } else if (bf < -1 && value < node.right!.value) {
        node.right = _rotateRight(node.right!);
        rotated = _rotateLeft(node);
        rotationNote =
            '节点 ${node.value} 平衡因子 $bf（右重），插入在右子树的左侧：RL 型，先对右孩子右旋，再对 ${node.value} 左旋。';
      }
      if (rotated != null) {
        _rotations++;
        if (i == 0) {
          _root = rotated;
          rootChanged = true;
        } else {
          final parent = ancestors[i - 1].$1;
          if (ancestors[i - 1].$2) {
            parent.left = rotated;
          } else {
            parent.right = rotated;
          }
        }
        frames.add(
          AvlFrame(
            root: _snapshot(_root),
            highlighted: <int>{node.value, rotated.value},
            codeLine: 7,
            note: rotationNote ?? '',
            rotations: _rotations,
            inserts: _inserts,
          ),
        );
      }
    }
    if (!rootChanged) {
      _updateHeight(_root!);
    }
    frames.add(
      AvlFrame(
        root: _snapshot(_root),
        highlighted: <int>{value},
        codeLine: 12,
        note: _rotations > baseRotations
            ? '回溯完成：插入 $value 期间发生 ${_rotations - baseRotations} 次旋转，树重新满足平衡条件，根节点高度 ${_root!.height}。'
            : '回溯完成：高度更新后所有节点平衡因子都在 [-1, 1] 内，无需旋转；根节点高度 ${_root!.height}。',
        rotations: _rotations,
        inserts: _inserts,
      ),
    );
    _commit(frames);
  }

  void _randomInsert() {
    final existing = _collectValues(_root);
    if (existing.length >= 15) {
      _message('演示最多展示 15 个节点');
      return;
    }
    var value = _random.nextInt(99) + 1;
    var guard = 0;
    while (existing.contains(value) && guard++ < 50) {
      value = _random.nextInt(99) + 1;
    }
    _valueController.text = '$value';
    _insert();
  }

  void _reset() {
    _resetInternal();
    _commit(List<AvlFrame>.of(_frames));
  }

  LabTreeNode? _toTreeNode(AvlSnapshot? node, Set<int> highlighted) {
    if (node == null) return null;
    final isActive = highlighted.contains(node.value);
    return LabTreeNode(
      label: '${node.value}',
      badge: node.height > 0 ? '${node.height}' : null,
      color: isActive ? AppColors.primary : AppColors.tertiary,
      highlighted: isActive,
      children: [
        if (node.left != null) _toTreeNode(node.left, highlighted)!,
        if (node.right != null) _toTreeNode(node.right, highlighted)!,
      ],
    );
  }

  int _count(AvlSnapshot? node) {
    if (node == null) return 0;
    return 1 + _count(node.left) + _count(node.right);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        return DemoPageScaffold(
          title: S.content('demo.name.avl-tree', 'AVL 树'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_rounded,
              trailing: DemoText(
                '节点角标 = 高度',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabTreeView(
                    root: _toTreeNode(frame.root, frame.highlighted),
                    nodeWidth: 42,
                    levelHeight: 64,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前比较 / 旋转涉及节点'),
                      (AppColors.tertiary, '其他节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点数', '${_count(frame.root)}'),
                      (
                        '树高',
                        frame.root == null ? '0' : '${frame.root!.height}',
                      ),
                      ('插入次数', '${frame.inserts}'),
                      ('旋转次数', '${frame.rotations}'),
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
                          controller: _valueController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('插入值 v'),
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
              title: S.aboutTitle(S.content('demo.name.avl-tree', 'AVL 树')),
              text: 'AVL 树是最早被提出的自平衡二叉搜索树：每个节点记录高度，任意节点左右子树高度差不超过 1。插入新键后沿查找路径回溯，一旦发现失衡就按 LL / LR / RL / RR 旋转修复。',
            ),
          ],
        );
      },
    );
  }
}
