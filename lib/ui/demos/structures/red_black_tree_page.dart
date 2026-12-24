import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/demo_text.dart';
import 'red_black_tree_view.dart';

class _RbNode {
  _RbNode({required this.id, required this.value});

  final int id;
  int value;
  bool red = true;
  _RbNode? left;
  _RbNode? right;
  _RbNode? parent;
}

class RbFrame {
  const RbFrame({
    required this.root,
    required this.activeValues,
    required this.visitedValues,
    required this.codeLine,
    required this.note,
    required this.inserts,
    required this.searches,
    required this.rotations,
    required this.recolors,
  });

  final RbTreeNode? root;
  final Set<int> activeValues;
  final Set<int> visitedValues;
  final int codeLine;
  final String note;
  final int inserts;
  final int searches;
  final int rotations;
  final int recolors;
}

/// 红黑树演示：插入后通过重着色与旋转维持近似平衡，并支持查找。
class RedBlackTreePage extends StatefulWidget {
  const RedBlackTreePage({super.key});

  @override
  State<RedBlackTreePage> createState() => _RedBlackTreePageState();
}

class _RedBlackTreePageState extends State<RedBlackTreePage>
    with AppAppearanceAware {
  static const _maxNodes = 15;
  static const _seedValues = <int>[30, 20, 40, 10, 25, 35, 50];

  static const _pseudo = <String>[
    'insert(value):',
    '  node = bstInsert(value)        // 新节点染红',
    '  while node.parent is red:',
    '    parent = node.parent; grand = parent.parent',
    '    uncle = grand 的另一侧子节点',
    '    if uncle is red:',
    '      recolor(parent, uncle) black',
    '      recolor(grand) red',
    '      node = grand; continue',
    '    if node 是 parent 的右孩子: node = parent; rotateLeft(node)',
    '    parent.black = true; grand.red = true; rotateRight(grand)',
    '    else (对称情况):',
    '      若 node 是 parent 的左孩子: node = parent; rotateRight(node)',
    '      parent.black = true; grand.red = true; rotateLeft(grand)',
    '  root.black = true',
    'search(target):',
    '  cur = root',
    '  while cur != null:',
    '    if target == cur.val: return cur',
    '    cur = target < cur.val ? cur.left : cur.right',
    '  return null',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('查找', 'O(log n)'),
      ComplexityEntry('插入（含修复）', 'O(log n)'),
      ComplexityEntry('删除（含修复）', 'O(log n)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: '红黑树是一棵近似平衡的二叉搜索树：每个节点非红即黑，根节点与空叶子为黑色，红节点不能有红孩子，且从任一节点到其所有空叶子的黑节点数量相同。插入后通过重着色与至多两次旋转在 O(log n) 内恢复性质，树高始终不超过 2 log(n+1)。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();

  late _RbNode? _root;
  late List<RbFrame> _frames;
  var _nextId = 1;
  var _inserts = 0;
  var _searches = 0;
  var _rotations = 0;
  var _recolors = 0;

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

  static String _t(String template, List<String> values) {
    var result = template;
    for (var i = 0; i < values.length; i++) {
      result = result.replaceAll('⟦$i⟧', values[i]);
    }
    return result;
  }

  _RbNode _newNode(int value) => _RbNode(id: _nextId++, value: value);

  RbTreeNode? _snapshot(_RbNode? node) {
    if (node == null) return null;
    return RbTreeNode(
      id: node.id,
      value: node.value,
      red: node.red,
      left: _snapshot(node.left),
      right: _snapshot(node.right),
    );
  }

  RbFrame _frame({
    required Set<int> activeValues,
    required Set<int> visitedValues,
    required int codeLine,
    required String note,
  }) => RbFrame(
    root: _snapshot(_root),
    activeValues: Set<int>.unmodifiable(activeValues),
    visitedValues: Set<int>.unmodifiable(visitedValues),
    codeLine: codeLine,
    note: note,
    inserts: _inserts,
    searches: _searches,
    rotations: _rotations,
    recolors: _recolors,
  );

  List<int> _collectValues(RbTreeNode? node) {
    final out = <int>[];
    void walk(RbTreeNode? n) {
      if (n == null) return;
      out.add(n.value);
      walk(n.left);
      walk(n.right);
    }

    walk(node);
    return out;
  }

  int _count(RbTreeNode? node) {
    if (node == null) return 0;
    return 1 + _count(node.left) + _count(node.right);
  }

  int _height(RbTreeNode? node) {
    if (node == null) return 0;
    return 1 + max(_height(node.left), _height(node.right));
  }

  void _rotateLeft(_RbNode x) {
    final y = x.right!;
    x.right = y.left;
    if (y.left != null) {
      y.left!.parent = x;
    }
    y.parent = x.parent;
    if (x.parent == null) {
      _root = y;
    } else if (x == x.parent!.left) {
      x.parent!.left = y;
    } else {
      x.parent!.right = y;
    }
    y.left = x;
    x.parent = y;
  }

  void _rotateRight(_RbNode y) {
    final x = y.left!;
    y.left = x.right;
    if (x.right != null) {
      x.right!.parent = y;
    }
    x.parent = y.parent;
    if (y.parent == null) {
      _root = x;
    } else if (y == y.parent!.left) {
      y.parent!.left = x;
    } else {
      y.parent!.right = x;
    }
    x.right = y;
    y.parent = x;
  }

  void _resetInternal() {
    _nextId = 1;
    _root = null;
    _inserts = 0;
    _searches = 0;
    _rotations = 0;
    _recolors = 0;
    for (final value in _seedValues) {
      _insertCore(value, null);
    }
    final note = _t('初始红黑树由键 ⟦0⟧ 依次插入构造：根节点为黑色，红节点的两个孩子都是黑色，任意路径上的黑节点数量相同。', [
      _seedValues.join(', '),
    ]);
    _frames = <RbFrame>[
      _frame(
        activeValues: const <int>{},
        visitedValues: const <int>{},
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

  void _commit(List<RbFrame> frames) {
    if (frames.isEmpty) return;
    setState(() => _frames = frames);
    _player.load(frames.length, autoPlay: true);
  }

  void _reset() {
    _resetInternal();
    setState(() {});
    _player.load(1);
  }

  bool _insertCore(int value, List<RbFrame>? out) {
    final baseRotations = _rotations;
    final baseRecolors = _recolors;
    if (_root == null) {
      final node = _newNode(value)..red = false;
      _root = node;
      if (out != null) {
        _inserts++;
        out.add(
          _frame(
            activeValues: <int>{value},
            visitedValues: <int>{value},
            codeLine: 1,
            note: _t('树为空，把 ⟦0⟧ 作为根节点并染黑。', ['$value']),
          ),
        );
      }
      return true;
    }

    final visited = <int>{};
    var cur = _root!;
    _RbNode? parent;
    var asLeft = false;
    while (true) {
      visited.add(cur.value);
      if (value == cur.value) {
        if (out != null) {
          out.add(
            _frame(
              activeValues: <int>{cur.value},
              visitedValues: visited,
              codeLine: 1,
              note: _t('节点 ⟦0⟧ 已存在键 ⟦1⟧，红黑树不保存重复键。', [
                '${cur.value}',
                '$value',
              ]),
            ),
          );
        }
        return false;
      }
      if (value < cur.value) {
        if (out != null) {
          out.add(
            _frame(
              activeValues: <int>{cur.value},
              visitedValues: visited,
              codeLine: 1,
              note: _t('比较 ⟦0⟧ 与节点 ⟦1⟧：更小，进入左子树。', ['$value', '${cur.value}']),
            ),
          );
        }
        if (cur.left == null) {
          parent = cur;
          asLeft = true;
          break;
        }
        cur = cur.left!;
      } else {
        if (out != null) {
          out.add(
            _frame(
              activeValues: <int>{cur.value},
              visitedValues: visited,
              codeLine: 1,
              note: _t('比较 ⟦0⟧ 与节点 ⟦1⟧：更大，进入右子树。', ['$value', '${cur.value}']),
            ),
          );
        }
        if (cur.right == null) {
          parent = cur;
          asLeft = false;
          break;
        }
        cur = cur.right!;
      }
    }

    final inserted = _newNode(value)..red = true;
    inserted.parent = parent;
    if (asLeft) {
      parent.left = inserted;
    } else {
      parent.right = inserted;
    }
    visited.add(inserted.value);
    if (out != null) {
      _inserts++;
      out.add(
        _frame(
          activeValues: <int>{value},
          visitedValues: visited,
          codeLine: 1,
          note: asLeft
              ? _t('把 ⟦0⟧ 作为红色新节点插入到 ⟦1⟧ 的左侧，开始检查红黑性质。', [
                  '$value',
                  '${parent.value}',
                ])
              : _t('把 ⟦0⟧ 作为红色新节点插入到 ⟦1⟧ 的右侧，开始检查红黑性质。', [
                  '$value',
                  '${parent.value}',
                ]),
        ),
      );
    }

    var node = inserted;
    while (node.parent != null && node.parent!.red) {
      final parentNode = node.parent!;
      final grand = parentNode.parent;
      if (grand == null) break;
      final uncle = parentNode == grand.left ? grand.right : grand.left;
      if (uncle != null && uncle.red) {
        parentNode.red = false;
        uncle.red = false;
        grand.red = true;
        if (out != null) {
          _recolors += 3;
          out.add(
            _frame(
              activeValues: <int>{
                node.value,
                parentNode.value,
                uncle.value,
                grand.value,
              },
              visitedValues: visited,
              codeLine: 5,
              note: _t('父节点 ⟦0⟧ 与叔节点 ⟦1⟧ 都是红色：将它们染黑、祖父节点 ⟦2⟧ 染红，从祖父节点继续向上检查。', [
                '${parentNode.value}',
                '${uncle.value}',
                '${grand.value}',
              ]),
            ),
          );
        }
        node = grand;
        visited.add(node.value);
        continue;
      }

      if (parentNode == grand.left) {
        if (node == parentNode.right) {
          final pValue = parentNode.value;
          final nValue = node.value;
          final gValue = grand.value;
          node = parentNode;
          _rotateLeft(node);
          if (out != null) {
            _rotations++;
            out.add(
              _frame(
                activeValues: <int>{nValue, pValue, gValue},
                visitedValues: visited,
                codeLine: 9,
                note: _t('新节点 ⟦0⟧ 是父节点 ⟦1⟧ 的右孩子：先对 ⟦1⟧ 左旋，转化为 LL 情形。', [
                  '$nValue',
                  '$pValue',
                ]),
              ),
            );
          }
        }
        final p = node.parent!;
        final g = p.parent!;
        final pValue = p.value;
        final gValue = g.value;
        p.red = false;
        g.red = true;
        _rotateRight(g);
        if (out != null) {
          _recolors += 2;
          _rotations++;
          out.add(
            _frame(
              activeValues: <int>{pValue, gValue, node.value},
              visitedValues: visited,
              codeLine: 10,
              note: _t('父节点 ⟦0⟧ 染黑、祖父节点 ⟦1⟧ 染红，并对 ⟦1⟧ 右旋，局部恢复红黑性质。', [
                '$pValue',
                '$gValue',
              ]),
            ),
          );
        }
      } else {
        if (node == parentNode.left) {
          final pValue = parentNode.value;
          final nValue = node.value;
          final gValue = grand.value;
          node = parentNode;
          _rotateRight(node);
          if (out != null) {
            _rotations++;
            out.add(
              _frame(
                activeValues: <int>{nValue, pValue, gValue},
                visitedValues: visited,
                codeLine: 12,
                note: _t('新节点 ⟦0⟧ 是父节点 ⟦1⟧ 的左孩子：先对 ⟦1⟧ 右旋，转化为 RR 情形。', [
                  '$nValue',
                  '$pValue',
                ]),
              ),
            );
          }
        }
        final p = node.parent!;
        final g = p.parent!;
        final pValue = p.value;
        final gValue = g.value;
        p.red = false;
        g.red = true;
        _rotateLeft(g);
        if (out != null) {
          _recolors += 2;
          _rotations++;
          out.add(
            _frame(
              activeValues: <int>{pValue, gValue, node.value},
              visitedValues: visited,
              codeLine: 13,
              note: _t('父节点 ⟦0⟧ 染黑、祖父节点 ⟦1⟧ 染红，并对 ⟦1⟧ 左旋，局部恢复红黑性质。', [
                '$pValue',
                '$gValue',
              ]),
            ),
          );
        }
      }
    }

    final rootWasRed = _root!.red;
    _root!.red = false;
    if (out != null) {
      if (rootWasRed) _recolors++;
      final rotationDelta = _rotations - baseRotations;
      final recolorDelta = _recolors - baseRecolors;
      final note = rotationDelta == 0 && recolorDelta == 0
          ? _t('插入 ⟦0⟧ 完成：无需旋转或重着色，红黑性质已满足。', ['$value'])
          : _t('插入 ⟦0⟧ 完成：发生 ⟦1⟧ 次旋转、⟦2⟧ 次重着色，根节点保持黑色，红黑性质已恢复。', [
              '$value',
              '$rotationDelta',
              '$recolorDelta',
            ]);
      out.add(
        _frame(
          activeValues: <int>{value},
          visitedValues: visited,
          codeLine: 14,
          note: note,
        ),
      );
    }
    return true;
  }

  void _insert() {
    final value = _readValue();
    if (value == null) return;
    if (_count(_snapshot(_root)) >= _maxNodes) {
      _message(_t('演示最多展示 ⟦0⟧ 个节点', ['$_maxNodes']));
      return;
    }
    final frames = <RbFrame>[];
    _insertCore(value, frames);
    _commit(frames);
  }

  void _search() {
    final target = _readValue();
    if (target == null) return;
    final frames = <RbFrame>[];
    _searches++;
    final visited = <int>{};
    var cur = _root;
    if (cur == null) {
      frames.add(
        _frame(
          activeValues: const <int>{},
          visitedValues: const <int>{},
          codeLine: 20,
          note: _t('树为空，不存在目标 ⟦0⟧。', ['$target']),
        ),
      );
    } else {
      while (cur != null) {
        visited.add(cur.value);
        if (target == cur.value) {
          frames.add(
            _frame(
              activeValues: <int>{cur.value},
              visitedValues: visited,
              codeLine: 18,
              note: _t('在节点 ⟦0⟧ 中找到目标 ⟦1⟧。', ['${cur.value}', '$target']),
            ),
          );
          break;
        }
        frames.add(
          _frame(
            activeValues: <int>{cur.value},
            visitedValues: visited,
            codeLine: 19,
            note: target < cur.value
                ? _t('比较 ⟦0⟧ 与节点 ⟦1⟧：更小，进入左子树。', ['$target', '${cur.value}'])
                : _t('比较 ⟦0⟧ 与节点 ⟦1⟧：更大，进入右子树。', ['$target', '${cur.value}']),
          ),
        );
        cur = target < cur.value ? cur.left : cur.right;
      }
      if (cur == null) {
        frames.add(
          _frame(
            activeValues: const <int>{},
            visitedValues: visited,
            codeLine: 20,
            note: _t('查找路径结束，树中不存在 ⟦0⟧。', ['$target']),
          ),
        );
      }
    }
    _commit(frames);
  }

  void _randomInsert() {
    final existing = _collectValues(_snapshot(_root));
    if (existing.length >= _maxNodes) {
      _message(_t('演示最多展示 ⟦0⟧ 个节点', ['$_maxNodes']));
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
          title: S.content('demo.name.red-black-tree', '红黑树'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_rounded,
              trailing: DemoText(
                '最多 15 个节点',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  RedBlackTreeView(
                    root: frame.root,
                    activeValues: frame.activeValues,
                    visitedValues: frame.visitedValues,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.error, '红节点'),
                      (AppColors.textPrimary, '黑节点'),
                      (AppColors.primary, '当前操作节点'),
                      (AppColors.secondary, '已访问路径'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点数', '${_count(frame.root)}'),
                      ('树高', '${_height(frame.root)}'),
                      ('插入次数', '${frame.inserts}'),
                      ('查找次数', '${frame.searches}'),
                      ('旋转次数', '${frame.rotations}'),
                      ('重着色次数', '${frame.recolors}'),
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
              title: S.aboutTitle(S.content('demo.name.red-black-tree', '红黑树')),
              text: '红黑树通过节点颜色约束维持近似平衡：根节点为黑色，红节点的两个孩子都是黑色，从任一节点到空叶子的每条路径黑节点数量相同。插入新键时先按二叉搜索树插入并染红，再从下向上通过重着色与左旋 / 右旋修复，保证查找、插入、删除都稳定在 O(log n)。',
            ),
          ],
        );
      },
    );
  }
}
