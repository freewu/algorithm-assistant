import 'dart:math';

import 'package:flutter/material.dart';

import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../../../l10n/app_strings.dart';
import '../widgets/demo_text.dart';

/// 不可变二叉搜索树节点（用于帧快照）。
class BstNode {
  const BstNode(this.value, {this.left, this.right});

  final int value;
  final BstNode? left;
  final BstNode? right;

  int get height => 1 + max(left?.height ?? 0, right?.height ?? 0);
  int get count => 1 + (left?.count ?? 0) + (right?.count ?? 0);
}

class BstFrame {
  const BstFrame({
    required this.root,
    required this.visited,
    required this.codeLine,
    required this.note,
    required this.comparisons,
    this.activeValue,
    this.foundValue,
    this.insertedValue,
    this.successorValue,
  });

  final BstNode? root;
  final Set<int> visited;
  final int codeLine;
  final String note;
  final int comparisons;
  final int? activeValue;
  final int? foundValue;
  final int? insertedValue;
  final int? successorValue;
}

/// 二叉搜索树可视化：插入、查找与删除。
class BstPage extends StatefulWidget {
  const BstPage({super.key});

  @override
  State<BstPage> createState() => _BstPageState();
}

class _BstPageState extends State<BstPage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'insert(root, v):',
    '  if root == null → 新节点作为叶子',
    '  if v < root.value → 递归左子树',
    '  if v > root.value → 递归右子树',
    '  if v == root.value → 已存在，忽略',
    'search(root, target):',
    '  从 root 开始，沿着比较方向向下查找',
    '  if target == node.value → 找到',
    '  if target < node.value → node = node.left',
    '  else → node = node.right',
    '  node == null → 未找到',
    'delete(root, v):',
    '  找到节点 v：无子节点则直接删除',
    '  只有一个子节点：用该子节点替换',
    '  有两个子节点：用中序后继（右子树最小值）替换',
    '  然后删除那个中序后继',
  ];

  static const _complexity = ComplexityInfo([
    ComplexityEntry('查找', 'O(h)'),
    ComplexityEntry('插入', 'O(h)'),
    ComplexityEntry('删除', 'O(h)'),
    ComplexityEntry('空间', 'O(n)'),
  ], note: 'h 为树高。平衡时 h ≈ log₂n，退化成链表时 h = n。删除有两个子节点的节点时，用中序后继（右子树最小值）替换。');

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();

  late List<BstFrame> _frames = <BstFrame>[_emptyFrame()];

  static BstFrame _emptyFrame() => const BstFrame(
    root: null,
    visited: <int>{},
    codeLine: 0,
    note: '空树（root = null）。输入数值后尝试插入、查找或删除。',
    comparisons: 0,
  );

  @override
  void dispose() {
    _player.dispose();
    _valueController.dispose();
    super.dispose();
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

  void _appendMany(List<BstFrame> Function(BstNode? root) build) {
    final root = _frames.last.root;
    final next = build(root);
    if (next.isEmpty) return;
    final oldTotal = _frames.length;
    setState(() => _frames = [..._frames, ...next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  bool _contains(BstNode? node, int value) {
    if (node == null) return false;
    if (value == node.value) return true;
    return value < node.value
        ? _contains(node.left, value)
        : _contains(node.right, value);
  }

  BstNode _insertNode(BstNode? node, int value) {
    if (node == null) return BstNode(value);
    if (value < node.value) {
      return BstNode(
        node.value,
        left: _insertNode(node.left, value),
        right: node.right,
      );
    }
    if (value > node.value) {
      return BstNode(
        node.value,
        left: node.left,
        right: _insertNode(node.right, value),
      );
    }
    return node;
  }

  BstNode? _deleteNode(BstNode? node, int value) {
    if (node == null) return null;
    if (value < node.value) {
      return BstNode(
        node.value,
        left: _deleteNode(node.left, value),
        right: node.right,
      );
    }
    if (value > node.value) {
      return BstNode(
        node.value,
        left: node.left,
        right: _deleteNode(node.right, value),
      );
    }
    if (node.left == null) return node.right;
    if (node.right == null) return node.left;
    final successor = _minValue(node.right!);
    return BstNode(
      successor,
      left: node.left,
      right: _deleteNode(node.right, successor),
    );
  }

  int _minValue(BstNode node) =>
      node.left == null ? node.value : _minValue(node.left!);

  void _insert() {
    final value = _readValue();
    if (value == null) return;
    if ((_frames.last.root?.count ?? 0) >= 15) {
      _message('演示最多容纳 15 个节点');
      return;
    }
    _valueController.text = '$value';
    _appendMany((root) {
      if (root == null) {
        return [
          BstFrame(
            root: BstNode(value),
            visited: const <int>{},
            insertedValue: value,
            codeLine: 1,
            note: '树为空：插入 $value 作为根节点',
            comparisons: 0,
          ),
        ];
      }
      final frames = <BstFrame>[];
      final visited = <int>{};
      var comparisons = 0;
      BstNode? node = root;
      int? parent;
      var goLeft = false;
      while (true) {
        final current = node;
        if (current == null) break;
        comparisons++;
        visited.add(current.value);
        if (value == current.value) {
          frames.add(
            BstFrame(
              root: root,
              visited: Set<int>.of(visited),
              activeValue: current.value,
              codeLine: 4,
              note: '比较 $value 与 ${current.value}：相等，值已存在，无需插入',
              comparisons: comparisons,
            ),
          );
          return frames;
        }
        goLeft = value < current.value;
        frames.add(
          BstFrame(
            root: root,
            visited: Set<int>.of(visited),
            activeValue: current.value,
            codeLine: goLeft ? 2 : 3,
            note:
                '比较 $value 与 ${current.value}：$value ${goLeft ? "<" : ">"} ${current.value}，走向${goLeft ? "左" : "右"}子树',
            comparisons: comparisons,
          ),
        );
        parent = current.value;
        node = goLeft ? current.left : current.right;
      }
      return [
        ...frames,
        BstFrame(
          root: _insertNode(root, value),
          visited: visited,
          insertedValue: value,
          codeLine: 1,
          note: '到达空指针：在节点 $parent 的${goLeft ? "左" : "右"}子位置插入新节点 $value',
          comparisons: comparisons,
        ),
      ];
    });
  }

  void _search() {
    final target = _readValue();
    if (target == null) return;
    _appendMany((root) {
      if (root == null) {
        return [
          BstFrame(
            root: null,
            visited: const <int>{},
            codeLine: 10,
            note: '树为空，node == null，未找到 $target',
            comparisons: 0,
          ),
        ];
      }
      final frames = <BstFrame>[];
      final visited = <int>{};
      var comparisons = 0;
      BstNode? node = root;
      while (true) {
        final current = node;
        if (current == null) break;
        comparisons++;
        visited.add(current.value);
        if (target == current.value) {
          frames.add(
            BstFrame(
              root: root,
              visited: Set<int>.of(visited),
              activeValue: current.value,
              foundValue: current.value,
              codeLine: 7,
              note: '命中！target = $target == 节点值 ${current.value}',
              comparisons: comparisons,
            ),
          );
          return frames;
        }
        final goLeft = target < current.value;
        frames.add(
          BstFrame(
            root: root,
            visited: Set<int>.of(visited),
            activeValue: current.value,
            codeLine: goLeft ? 8 : 9,
            note:
                '比较 target = $target 与 ${current.value}：$target ${goLeft ? "<" : ">"} ${current.value}，走向${goLeft ? "左" : "右"}子节点',
            comparisons: comparisons,
          ),
        );
        node = goLeft ? current.left : current.right;
      }
      return [
        ...frames,
        BstFrame(
          root: root,
          visited: visited,
          codeLine: 10,
          note: 'node 变为 null，树中不存在 $target',
          comparisons: comparisons,
        ),
      ];
    });
  }

  void _delete() {
    final target = _readValue();
    if (target == null) return;
    _appendMany((root) {
      if (root == null) {
        return [
          const BstFrame(
            root: null,
            visited: <int>{},
            codeLine: 10,
            note: '树为空，无法删除',
            comparisons: 0,
          ),
        ];
      }
      final frames = <BstFrame>[];
      final visited = <int>{};
      var comparisons = 0;
      BstNode? node = root;
      while (true) {
        final current = node;
        if (current == null) break;
        comparisons++;
        visited.add(current.value);
        if (target == current.value) {
          break;
        }
        final goLeft = target < current.value;
        frames.add(
          BstFrame(
            root: root,
            visited: Set<int>.of(visited),
            activeValue: current.value,
            codeLine: goLeft ? 8 : 9,
            note:
                '比较待删除值 $target 与 ${current.value}：走向${goLeft ? "左" : "右"}子树寻找目标',
            comparisons: comparisons,
          ),
        );
        node = goLeft ? current.left : current.right;
      }
      if (node == null) {
        frames.add(
          BstFrame(
            root: root,
            visited: visited,
            codeLine: 10,
            note: '到达 null，树中没有要删除的 $target，无需删除',
            comparisons: comparisons,
          ),
        );
        return frames;
      }
      final targetNode = node;
      frames.add(
        BstFrame(
          root: root,
          visited: Set<int>.of(visited),
          activeValue: target,
          foundValue: target,
          codeLine: 7,
          note: '找到节点 $target，分析它的子节点情况：',
          comparisons: comparisons,
        ),
      );
      if (targetNode.left == null && targetNode.right == null) {
        frames.add(
          BstFrame(
            root: _deleteNode(root, target),
            visited: visited,
            codeLine: 12,
            note: '节点 $target 是叶子节点：直接删除，父节点的对应指针置为 null',
            comparisons: comparisons,
          ),
        );
      } else if (targetNode.left == null || targetNode.right == null) {
        final child = targetNode.left ?? targetNode.right!;
        frames.add(
          BstFrame(
            root: _deleteNode(root, target),
            visited: visited,
            successorValue: child.value,
            codeLine: 13,
            note: '节点 $target 只有一个子节点：用子节点 ${child.value} 替换它的位置',
            comparisons: comparisons,
          ),
        );
      } else {
        final successor = _minValue(targetNode.right!);
        frames.add(
          BstFrame(
            root: root,
            visited: Set<int>.of(visited),
            activeValue: successor,
            successorValue: successor,
            codeLine: 14,
            note: '节点 $target 有两个子节点：中序后继是右子树最小值 $successor',
            comparisons: comparisons,
          ),
        );
        frames.add(
          BstFrame(
            root: _deleteNode(root, target),
            visited: visited,
            successorValue: successor,
            codeLine: 15,
            note: '用后继 $successor 替换节点 $target，并删除右子树中的原后继',
            comparisons: comparisons,
          ),
        );
      }
      return frames;
    });
  }

  void _randomInsert() {
    final root = _frames.last.root;
    if ((root?.count ?? 0) >= 15) {
      _message('演示最多容纳 15 个节点');
      return;
    }
    int value;
    var attempts = 0;
    do {
      value = _random.nextInt(90) + 10;
      attempts++;
    } while (_contains(root, value) && attempts < 100);
    _valueController.text = '$value';
    _insert();
  }

  void _clear() {
    setState(() => _frames = <BstFrame>[_emptyFrame()]);
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final root = frame.root;
        return DemoPageScaffold(
          title: S.content('demo.name.bst', '二叉搜索树可视化'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_outlined,
              trailing: DemoText(
                'nodes = ${root?.count ?? 0}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _BstView(frame: frame),
                  const SizedBox(height: 10),
                  if (frame.note.isNotEmpty) DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, '当前比较'),
                      (AppColors.primary, '查找路径'),
                      (AppColors.tertiary, '找到 / 新增'),
                      (AppColors.violet, '中序后继'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点个数', '${root?.count ?? 0}'),
                      ('树高', '${root?.height ?? 0}'),
                      ('比较次数', '${frame.comparisons}'),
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
                        width: 120,
                        child: TextField(
                          controller: _valueController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          style: const TextStyle(fontSize: 13),
                          onSubmitted: (_) => _insert(),
                          decoration: InputDecoration(
                            hintText: S.demo('数值'),
                            hintStyle: TextStyle(fontSize: 12),
                            isDense: true,
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '插入',
                        icon: Icons.add_circle_outline_rounded,
                        filled: true,
                        onPressed: _insert,
                      ),
                      DemoActionButton(
                        label: '查找',
                        icon: Icons.search_rounded,
                        onPressed: _search,
                      ),
                      DemoActionButton(
                        label: '删除',
                        icon: Icons.delete_outline_rounded,
                        onPressed: _delete,
                      ),
                      DemoActionButton(
                        label: '随机',
                        icon: Icons.casino_outlined,
                        onPressed: _randomInsert,
                      ),
                      DemoActionButton(
                        label: '清空',
                        icon: Icons.delete_sweep_outlined,
                        onPressed: _clear,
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
                    onReset: _clear,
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
            const PseudoCodeCard(lines: _pseudo, activeLine: -1),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.bst', '二叉搜索树')),
              text: '二叉搜索树（BST）满足：任意节点的左子树所有值都小于它，右子树所有值都大于它。因此查找、插入、删除平均只需沿一条根到叶的路径，时间为树高 O(h)；中序遍历会得到升序序列。',
            ),
          ],
        );
      },
    );
  }
}

class _BstView extends StatelessWidget {
  const _BstView({required this.frame});

  final BstFrame frame;

  static const double _cellWidth = 58;
  static const double _levelHeight = 64;
  static const double _radius = 19;

  void _layout(
    BstNode? node,
    int depth,
    double startX,
    List<double> ranks,
    Map<int, Offset> positions,
  ) {
    if (node == null) return;
    _layout(node.left, depth + 1, startX, ranks, positions);
    final x = startX + ranks[0] * _cellWidth;
    ranks[0] += 1;
    positions[node.value] = Offset(x, 28 + depth * _levelHeight);
    _layout(node.right, depth + 1, startX, ranks, positions);
  }

  @override
  Widget build(BuildContext context) {
    final root = frame.root;
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: root == null
          ? Center(
              child: DemoText(
                '空树（root = null）',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final count = root.count;
                final depth = root.height;
                final viewportWidth = max(0.0, constraints.maxWidth - 24);
                final contentWidth = max(
                  viewportWidth,
                  (count - 1) * _cellWidth + 56,
                );
                final contentHeight = max(
                  180.0,
                  (depth - 1) * _levelHeight + 84.0,
                );
                final startX = (contentWidth - (count - 1) * _cellWidth) / 2;
                final positions = <int, Offset>{};
                _layout(root, 0, startX, [0], positions);

                final edges = <(Offset, Offset)>[];
                void collect(BstNode node) {
                  final from = positions[node.value]!;
                  if (node.left != null) {
                    edges.add((from, positions[node.left!.value]!));
                    collect(node.left!);
                  }
                  if (node.right != null) {
                    edges.add((from, positions[node.right!.value]!));
                    collect(node.right!);
                  }
                }

                collect(root);

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: SizedBox(
                    width: contentWidth,
                    height: 300,
                    child: SingleChildScrollView(
                      child: SizedBox(
                        width: contentWidth,
                        height: contentHeight,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: CustomPaint(
                                painter: _TreeEdgePainter(edges: edges),
                              ),
                            ),
                            for (final entry in positions.entries)
                              Positioned(
                                left: entry.value.dx - _radius,
                                top: entry.value.dy - _radius,
                                child: _BstNodeCircle(
                                  value: entry.key,
                                  frame: frame,
                                  diameter: _radius * 2,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _TreeEdgePainter extends CustomPainter {
  const _TreeEdgePainter({required this.edges});

  final List<(Offset, Offset)> edges;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.outline
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;
    for (final (from, to) in edges) {
      canvas.drawLine(
        Offset(from.dx, from.dy + _BstView._radius * 0.8),
        Offset(to.dx, to.dy - _BstView._radius * 0.8),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TreeEdgePainter oldDelegate) => true;
}

class _BstNodeCircle extends StatelessWidget {
  const _BstNodeCircle({
    required this.value,
    required this.frame,
    required this.diameter,
  });

  final int value;
  final BstFrame frame;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    Color color;
    if (frame.foundValue == value) {
      color = AppColors.tertiary;
    } else if (frame.insertedValue == value) {
      color = AppColors.tertiary;
    } else if (frame.successorValue == value) {
      color = AppColors.violet;
    } else if (frame.activeValue == value) {
      color = AppColors.warning;
    } else if (frame.visited.contains(value)) {
      color = AppColors.primary;
    } else {
      color = AppColors.outline;
    }
    final highlighted = color != AppColors.outline;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: highlighted
            ? color.withValues(alpha: 0.2)
            : AppColors.surfaceHigh,
        border: Border.all(
          color: color.withValues(alpha: highlighted ? 0.95 : 0.8),
          width: highlighted ? 1.8 : 1.1,
        ),
        boxShadow: [
          if (highlighted)
            BoxShadow(
              color: color.withValues(alpha: 0.32),
              blurRadius: 8,
              spreadRadius: 1,
            ),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: DemoText(
            '$value',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}
