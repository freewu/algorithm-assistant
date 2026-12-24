import 'dart:math';

import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../widgets/demo_text.dart';

/// 红黑树节点的不可变快照。
class RbTreeNode {
  const RbTreeNode({
    required this.id,
    required this.value,
    required this.red,
    this.left,
    this.right,
  });

  final int id;
  final int value;
  final bool red;
  final RbTreeNode? left;
  final RbTreeNode? right;
}

/// 红黑树可视化：节点用红 / 黑配色区分颜色，当前操作节点带品牌色高亮圆环，
/// 已访问路径的边用辅助色标记。
class RedBlackTreeView extends StatelessWidget {
  const RedBlackTreeView({
    super.key,
    required this.root,
    this.activeValues = const <int>{},
    this.visitedValues = const <int>{},
  });

  final RbTreeNode? root;
  final Set<int> activeValues;
  final Set<int> visitedValues;

  static const double _nodeSize = 36;
  static const double _levelHeight = 66;
  static const double _slotWidth = 52;

  static int _slots(RbTreeNode? node) {
    if (node == null) return 1;
    if (node.left == null && node.right == null) return 1;
    return _slots(node.left) + _slots(node.right);
  }

  static int _depth(RbTreeNode? node) {
    if (node == null) return 0;
    return 1 + max(_depth(node.left), _depth(node.right));
  }

  static double _layout({
    required RbTreeNode node,
    required int depth,
    required double left,
    required double right,
    required Map<int, Offset> positions,
    required Map<int, RbTreeNode> nodes,
    required List<(int, int)> edges,
  }) {
    nodes[node.id] = node;
    final y = 28 + depth * _levelHeight;
    final leftSlots = _slots(node.left);
    final rightSlots = _slots(node.right);
    final split = left + (right - left) * leftSlots / (leftSlots + rightSlots);
    double leftCenter;
    double rightCenter;
    if (node.left != null) {
      leftCenter = _layout(
        node: node.left!,
        depth: depth + 1,
        left: left,
        right: split,
        positions: positions,
        nodes: nodes,
        edges: edges,
      );
      edges.add((node.id, node.left!.id));
    } else {
      leftCenter = (left + split) / 2;
    }
    if (node.right != null) {
      rightCenter = _layout(
        node: node.right!,
        depth: depth + 1,
        left: split,
        right: right,
        positions: positions,
        nodes: nodes,
        edges: edges,
      );
      edges.add((node.id, node.right!.id));
    } else {
      rightCenter = (split + right) / 2;
    }
    final x = (leftCenter + rightCenter) / 2;
    positions[node.id] = Offset(x, y);
    return x;
  }

  @override
  Widget build(BuildContext context) {
    final tree = root;
    if (tree == null) {
      return Container(
        height: 300,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.surfaceHigh.withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
        ),
        child: DemoText(
          '空树',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      );
    }
    final slots = _slots(tree);
    final depth = _depth(tree);
    final nodes = <int, RbTreeNode>{};
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final viewportWidth = max(0.0, constraints.maxWidth - 24);
          final contentWidth = max(viewportWidth, slots * _slotWidth + 40);
          final contentHeight = max(180.0, depth * _levelHeight + 36);
          final positions = <int, Offset>{};
          final edges = <(int, int)>[];
          _layout(
            node: tree,
            depth: 0,
            left: 20,
            right: contentWidth - 20,
            positions: positions,
            nodes: nodes,
            edges: edges,
          );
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
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _RbEdgePainter(
                            positions: positions,
                            edges: edges,
                            nodes: nodes,
                            activeValues: activeValues,
                            visitedValues: visitedValues,
                          ),
                        ),
                      ),
                      for (final node in nodes.values)
                        if (positions[node.id] != null)
                          Positioned(
                            left: positions[node.id]!.dx - _nodeSize / 2,
                            top: positions[node.id]!.dy - _nodeSize / 2,
                            width: _nodeSize,
                            height: _nodeSize,
                            child: _RbNodeChip(
                              node: node,
                              active: activeValues.contains(node.value),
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

class _RbEdgePainter extends CustomPainter {
  const _RbEdgePainter({
    required this.positions,
    required this.edges,
    required this.nodes,
    required this.activeValues,
    required this.visitedValues,
  });

  final Map<int, Offset> positions;
  final List<(int, int)> edges;
  final Map<int, RbTreeNode> nodes;
  final Set<int> activeValues;
  final Set<int> visitedValues;

  Color _edgeColor(int childId) {
    final value = nodes[childId]?.value;
    if (value != null && activeValues.contains(value)) {
      return AppColors.primary;
    }
    if (value != null && visitedValues.contains(value)) {
      return AppColors.secondary;
    }
    return AppColors.outline;
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final (parentId, childId) in edges) {
      final parent = positions[parentId];
      final child = positions[childId];
      if (parent == null || child == null) continue;
      final color = _edgeColor(childId);
      final highlighted = color != AppColors.outline;
      final paint = Paint()
        ..color = color.withValues(alpha: highlighted ? 0.9 : 0.75)
        ..strokeWidth = highlighted ? 1.9 : 1.3
        ..style = PaintingStyle.stroke;
      canvas.drawLine(
        Offset(parent.dx, parent.dy + RedBlackTreeView._nodeSize / 2),
        Offset(child.dx, child.dy - RedBlackTreeView._nodeSize / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RbEdgePainter oldDelegate) => true;
}

class _RbNodeChip extends StatelessWidget {
  const _RbNodeChip({required this.node, required this.active});

  final RbTreeNode node;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final fill = node.red
        ? AppColors.error.withValues(alpha: active ? 0.4 : 0.18)
        : AppColors.surfaceHigher;
    final borderColor = active
        ? AppColors.primary
        : (node.red ? AppColors.error : AppColors.textPrimary);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: fill,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: active ? 2.4 : 1.6),
        boxShadow: active
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.28),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ]
            : const <BoxShadow>[],
      ),
      child: Text(
        '${node.value}',
        maxLines: 1,
        overflow: TextOverflow.clip,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
