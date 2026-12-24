import 'dart:math';

import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';
import '../widgets/demo_text.dart';

/// 多路树节点的不可变快照：键值数组与子节点列表。
class MultiwayNode {
  const MultiwayNode({
    required this.id,
    required this.keys,
    required this.leaf,
    this.children = const <MultiwayNode>[],
  });

  final int id;
  final List<int> keys;
  final bool leaf;
  final List<MultiwayNode> children;
}

/// 多路树（B 树 / B+ 树）通用可视化：每个节点横向排列多个键，支持高亮路径、
/// 命中键与 B+ 树叶子 next 指针。
class MultiwayTreeView extends StatelessWidget {
  const MultiwayTreeView({
    super.key,
    required this.root,
    this.activeNodeIds = const <int>{},
    this.visitedNodeIds = const <int>{},
    this.resultNodeIds = const <int>{},
    this.activeKey,
    this.resultKeys = const <int>{},
    this.leafLinkIds = const <int>[],
  });

  final MultiwayNode root;
  final Set<int> activeNodeIds;
  final Set<int> visitedNodeIds;
  final Set<int> resultNodeIds;
  final int? activeKey;
  final Set<int> resultKeys;
  final List<int> leafLinkIds;

  static const double _keyWidth = 28;
  static const double _nodeHeight = 32;
  static const double _levelHeight = 74;
  static const double _slotWidth = 112;
  static const double _nodePad = 5;

  static double _nodeWidth(int keyCount) =>
      max(38, keyCount * _keyWidth + _nodePad * 2);

  static int _leafCount(MultiwayNode node) {
    if (node.children.isEmpty) return 1;
    var total = 0;
    for (final child in node.children) {
      total += _leafCount(child);
    }
    return total;
  }

  static int _maxDepth(MultiwayNode node) {
    if (node.children.isEmpty) return 0;
    var depth = 0;
    for (final child in node.children) {
      depth = max(depth, 1 + _maxDepth(child));
    }
    return depth;
  }

  void _collect(MultiwayNode node, Map<int, MultiwayNode> out) {
    out[node.id] = node;
    for (final child in node.children) {
      _collect(child, out);
    }
  }

  double _layout({
    required MultiwayNode node,
    required int depth,
    required double left,
    required double right,
    required Map<int, Offset> positions,
    required Map<int, double> widths,
    required List<(int, int)> edges,
  }) {
    final y = 26 + depth * _levelHeight;
    widths[node.id] = _nodeWidth(node.keys.length);
    if (node.children.isEmpty) {
      final x = (left + right) / 2;
      positions[node.id] = Offset(x, y);
      return x;
    }
    final totalLeaves = _leafCount(node);
    final usable = right - left;
    var cursor = left;
    final childXs = <double>[];
    for (final child in node.children) {
      final share = usable * _leafCount(child) / totalLeaves;
      final childX = _layout(
        node: child,
        depth: depth + 1,
        left: cursor,
        right: cursor + share,
        positions: positions,
        widths: widths,
        edges: edges,
      );
      childXs.add(childX);
      cursor += share;
    }
    final x = (childXs.first + childXs.last) / 2;
    positions[node.id] = Offset(x, y);
    for (final child in node.children) {
      edges.add((node.id, child.id));
    }
    return x;
  }

  @override
  Widget build(BuildContext context) {
    final leafCount = _leafCount(root);
    final depth = _maxDepth(root);
    final nodes = <int, MultiwayNode>{};
    _collect(root, nodes);
    return Container(
      height: 320,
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
          final contentWidth = max(viewportWidth, leafCount * _slotWidth + 40);
          final contentHeight = max(218.0, (depth + 1) * _levelHeight + 58);
          final positions = <int, Offset>{};
          final widths = <int, double>{};
          final edges = <(int, int)>[];
          _layout(
            node: root,
            depth: 0,
            left: 20,
            right: contentWidth - 20,
            positions: positions,
            widths: widths,
            edges: edges,
          );
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              width: contentWidth,
              height: 320,
              child: SingleChildScrollView(
                child: SizedBox(
                  width: contentWidth,
                  height: contentHeight,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _MultiwayEdgePainter(
                            positions: positions,
                            widths: widths,
                            edges: edges,
                            leafLinkIds: leafLinkIds,
                            activeNodeIds: activeNodeIds,
                            visitedNodeIds: visitedNodeIds,
                            resultNodeIds: resultNodeIds,
                          ),
                        ),
                      ),
                      for (final node in nodes.values)
                        if (positions[node.id] != null)
                          Positioned(
                            left: positions[node.id]!.dx - widths[node.id]! / 2,
                            top: positions[node.id]!.dy - _nodeHeight / 2,
                            width: widths[node.id]!,
                            height: _nodeHeight,
                            child: _MultiwayNodeChip(
                              node: node,
                              width: widths[node.id]!,
                              active: activeNodeIds.contains(node.id),
                              visited: visitedNodeIds.contains(node.id),
                              result: resultNodeIds.contains(node.id),
                              activeKey: activeKey,
                              resultKeys: resultKeys,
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

class _MultiwayEdgePainter extends CustomPainter {
  const _MultiwayEdgePainter({
    required this.positions,
    required this.widths,
    required this.edges,
    required this.leafLinkIds,
    required this.activeNodeIds,
    required this.visitedNodeIds,
    required this.resultNodeIds,
  });

  final Map<int, Offset> positions;
  final Map<int, double> widths;
  final List<(int, int)> edges;
  final List<int> leafLinkIds;
  final Set<int> activeNodeIds;
  final Set<int> visitedNodeIds;
  final Set<int> resultNodeIds;

  Color _edgeColor(int childId) {
    if (resultNodeIds.contains(childId)) return AppColors.tertiary;
    if (activeNodeIds.contains(childId)) return AppColors.warning;
    if (visitedNodeIds.contains(childId)) return AppColors.primary;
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
      final start = Offset(
        parent.dx,
        parent.dy + MultiwayTreeView._nodeHeight / 2,
      );
      final end = Offset(child.dx, child.dy - MultiwayTreeView._nodeHeight / 2);
      canvas.drawLine(start, end, paint);
    }

    if (leafLinkIds.length > 1) {
      final paint = Paint()
        ..color = AppColors.violet.withValues(alpha: 0.85)
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;
      final fill = Paint()..color = AppColors.violet.withValues(alpha: 0.9);
      for (var i = 0; i < leafLinkIds.length - 1; i++) {
        final fromId = leafLinkIds[i];
        final toId = leafLinkIds[i + 1];
        final from = positions[fromId];
        final to = positions[toId];
        final fromWidth = widths[fromId];
        final toWidth = widths[toId];
        if (from == null ||
            to == null ||
            fromWidth == null ||
            toWidth == null) {
          continue;
        }
        final fromBottom = Offset(
          from.dx + fromWidth / 2 - 8,
          from.dy + MultiwayTreeView._nodeHeight / 2,
        );
        final toBottom = Offset(
          to.dx - toWidth / 2 + 8,
          to.dy + MultiwayTreeView._nodeHeight / 2,
        );
        final midY = max(fromBottom.dy, toBottom.dy) + 11;
        final path = Path()
          ..moveTo(fromBottom.dx, fromBottom.dy)
          ..lineTo(fromBottom.dx, midY)
          ..lineTo(toBottom.dx, midY)
          ..lineTo(toBottom.dx, toBottom.dy + 4);
        canvas.drawPath(path, paint);
        final arrow = Path()
          ..moveTo(toBottom.dx, toBottom.dy)
          ..lineTo(toBottom.dx - 4.2, toBottom.dy + 6)
          ..lineTo(toBottom.dx + 4.2, toBottom.dy + 6)
          ..close();
        canvas.drawPath(arrow, fill);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MultiwayEdgePainter oldDelegate) => true;
}

class _MultiwayNodeChip extends StatelessWidget {
  const _MultiwayNodeChip({
    required this.node,
    required this.width,
    required this.active,
    required this.visited,
    required this.result,
    required this.activeKey,
    required this.resultKeys,
  });

  final MultiwayNode node;
  final double width;
  final bool active;
  final bool visited;
  final bool result;
  final int? activeKey;
  final Set<int> resultKeys;

  @override
  Widget build(BuildContext context) {
    final color = result
        ? AppColors.tertiary
        : active
        ? AppColors.warning
        : visited
        ? AppColors.primary
        : node.leaf
        ? AppColors.violet
        : AppColors.outline;
    final highlighted = result || active || visited;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: width,
      height: MultiwayTreeView._nodeHeight,
      decoration: BoxDecoration(
        color: highlighted
            ? color.withValues(alpha: 0.18)
            : node.leaf
            ? AppColors.violet.withValues(alpha: 0.07)
            : AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: color.withValues(
            alpha: highlighted ? 0.95 : (node.leaf ? 0.62 : 0.8),
          ),
          width: highlighted ? 1.8 : 1.1,
        ),
        boxShadow: [
          if (highlighted)
            BoxShadow(
              color: color.withValues(alpha: 0.28),
              blurRadius: 8,
              spreadRadius: 1,
            ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < node.keys.length; i++)
            Container(
              width: MultiwayTreeView._keyWidth,
              height: MultiwayTreeView._nodeHeight,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _keyColor(node.keys[i]),
                border: i == node.keys.length - 1
                    ? null
                    : Border(
                        right: BorderSide(
                          color: AppColors.outline.withValues(alpha: 0.55),
                          width: 1,
                        ),
                      ),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: DemoText(
                  '${node.keys[i]}',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _keyColor(int key) {
    if (active && activeKey == key) {
      return AppColors.warning.withValues(alpha: 0.34);
    }
    if (result && resultKeys.contains(key)) {
      return AppColors.tertiary.withValues(alpha: 0.32);
    }
    return Colors.transparent;
  }
}
