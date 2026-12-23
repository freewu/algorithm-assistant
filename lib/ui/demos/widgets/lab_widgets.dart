import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../theme/app_theme.dart';
import 'demo_text.dart';

/// 一排带下标的数值单元格，供数组 / 栈 / 队列 / DP 表等演示复用。
class LabDataStrip extends StatelessWidget {
  const LabDataStrip({
    super.key,
    required this.values,
    this.labels,
    this.subLabels,
    this.active = const <int>{},
    this.selected = const <int>{},
    this.done = const <int>{},
    this.muted = const <int>{},
    this.danger = const <int>{},
    this.cellWidth = 44,
    this.cellHeight = 42,
    this.showArrows = false,
  });

  final List<String> values;
  final List<String>? labels;
  final List<String>? subLabels;
  final Set<int> active;
  final Set<int> selected;
  final Set<int> done;
  final Set<int> muted;
  final Set<int> danger;
  final double cellWidth;
  final double cellHeight;
  final bool showArrows;

  Color _borderColor(int index) {
    if (danger.contains(index)) return AppColors.error;
    if (selected.contains(index)) return AppColors.orange;
    if (active.contains(index)) return AppColors.primary;
    if (done.contains(index)) return AppColors.tertiary;
    return AppColors.outline;
  }

  Color _fillColor(int index) {
    if (danger.contains(index)) return AppColors.error.withValues(alpha: 0.16);
    if (selected.contains(index)) {
      return AppColors.orange.withValues(alpha: 0.16);
    }
    if (active.contains(index)) {
      return AppColors.primary.withValues(alpha: 0.18);
    }
    if (done.contains(index)) return AppColors.tertiary.withValues(alpha: 0.14);
    return AppColors.surfaceHigh.withValues(alpha: 0.55);
  }

  Color _textColor(int index) {
    if (muted.contains(index)) {
      return AppColors.textSecondary.withValues(alpha: 0.55);
    }
    if (danger.contains(index)) return AppColors.error;
    if (selected.contains(index)) return AppColors.orange;
    if (active.contains(index)) return AppColors.primary;
    if (done.contains(index)) return AppColors.tertiary;
    return AppColors.textPrimary;
  }

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return DemoText(
        '空',
        style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
      );
    }
    final cells = <Widget>[];
    for (var i = 0; i < values.length; i++) {
      cells.add(
        Container(
          width: cellWidth,
          margin: const EdgeInsets.only(right: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (labels != null && i < labels!.length)
                Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: DemoText(
                    labels![i],
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: cellHeight,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _fillColor(i),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _borderColor(i),
                    width:
                        active.contains(i) ||
                            selected.contains(i) ||
                            danger.contains(i)
                        ? 1.5
                        : 1,
                  ),
                ),
                child: DemoText(
                  values[i],
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _textColor(i),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              if (subLabels != null && i < subLabels!.length)
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: DemoText(
                    subLabels![i],
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 9,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
      if (showArrows && i < values.length - 1) {
        cells.add(
          Padding(
            padding: const EdgeInsets.only(top: 17, right: 6),
            child: Icon(
              Icons.arrow_forward_rounded,
              size: 14,
              color: AppColors.textSecondary,
            ),
          ),
        );
      }
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: cells),
    );
  }
}

/// 一行可选的分段按钮（SegmentedButton 的轻量封装）。
class LabChoiceBar<T> extends StatelessWidget {
  const LabChoiceBar({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    this.label,
  });

  final T value;
  final List<(T, String)> options;
  final ValueChanged<T> onChanged;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final chips = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in options)
          ChoiceChip(
            label: DemoText(option.$2),
            selected: value == option.$1,
            onSelected: (_) => onChanged(option.$1),
            visualDensity: VisualDensity.compact,
            selectedColor: AppColors.primary.withValues(alpha: 0.22),
            labelStyle: TextStyle(
              color: value == option.$1
                  ? AppColors.primary
                  : AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            side: BorderSide(
              color: value == option.$1 ? AppColors.primary : AppColors.outline,
            ),
            backgroundColor: AppColors.surfaceHigh,
          ),
      ],
    );
    if (label == null) return chips;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        DemoText(
          label!,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
        chips,
      ],
    );
  }
}

class LabNode {
  const LabNode({required this.label, this.border, this.fill, this.badge});

  final String label;
  final Color? border;
  final Color? fill;
  final String? badge;
}

class LabEdge {
  const LabEdge({
    required this.from,
    required this.to,
    this.label,
    this.color,
    this.width = 1.6,
    this.dashed = false,
    this.directed = false,
  });

  final int from;
  final int to;
  final String? label;
  final Color? color;
  final double width;
  final bool dashed;
  final bool directed;
}

/// 通用图可视化：节点使用归一化坐标 [0, 1]，可显示边权 / 流量与高亮色。
class LabGraphView extends StatelessWidget {
  const LabGraphView({
    super.key,
    required this.positions,
    required this.nodes,
    required this.edges,
    this.height = 280,
    this.nodeRadius = 18,
  });

  final List<Offset> positions;
  final List<LabNode> nodes;
  final List<LabEdge> edges;
  final double height;
  final double nodeRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: CustomPaint(
        painter: _LabGraphPainter(
          positions: positions,
          nodes: nodes,
          edges: edges,
          nodeRadius: nodeRadius,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _LabGraphPainter extends CustomPainter {
  _LabGraphPainter({
    required this.positions,
    required this.nodes,
    required this.edges,
    required this.nodeRadius,
  });

  final List<Offset> positions;
  final List<LabNode> nodes;
  final List<LabEdge> edges;
  final double nodeRadius;

  Offset _point(int id, Size size) {
    const pad = 34.0;
    final p = positions[id];
    return Offset(
      pad + p.dx * (size.width - pad * 2),
      pad + p.dy * (size.height - pad * 2),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final edge in edges) {
      if (edge.from >= positions.length || edge.to >= positions.length) {
        continue;
      }
      final a = _point(edge.from, size);
      final b = _point(edge.to, size);
      final delta = b - a;
      final dist = delta.distance;
      if (dist == 0) continue;
      final dir = delta / dist;
      final start = a + dir * nodeRadius;
      final end = b - dir * nodeRadius;
      final paint = Paint()
        ..color = edge.color ?? AppColors.outline
        ..strokeWidth = edge.width
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      if (edge.dashed) {
        final total = (end - start).distance;
        const dash = 5.0;
        const gap = 4.0;
        var walked = 0.0;
        while (walked < total) {
          final segEnd = math.min(walked + dash, total);
          canvas.drawLine(start + dir * walked, start + dir * segEnd, paint);
          walked += dash + gap;
        }
      } else {
        canvas.drawLine(start, end, paint);
      }
      if (edge.directed) {
        final norm = Offset(-dir.dy, dir.dx);
        final tip = end;
        final base = tip - dir * 8;
        final path = Path()
          ..moveTo(tip.dx, tip.dy)
          ..lineTo(base.dx + norm.dx * 4, base.dy + norm.dy * 4)
          ..lineTo(base.dx - norm.dx * 4, base.dy - norm.dy * 4)
          ..close();
        canvas.drawPath(path, Paint()..color = edge.color ?? AppColors.outline);
      }
      if (edge.label != null && edge.label!.isNotEmpty) {
        final mid = Offset((start.dx + end.dx) / 2, (start.dy + end.dy) / 2);
        _drawLabel(
          canvas,
          edge.label!,
          mid,
          color: edge.color ?? AppColors.textSecondary,
          background: AppColors.surface,
          fontSize: 9.5,
        );
      }
    }
    for (var i = 0; i < positions.length && i < nodes.length; i++) {
      final node = nodes[i];
      final p = _point(i, size);
      final fill = node.fill ?? AppColors.surfaceHigh;
      final border = node.border ?? AppColors.primary;
      canvas.drawCircle(
        p,
        nodeRadius + 2,
        Paint()..color = border.withValues(alpha: 0.16),
      );
      canvas.drawCircle(p, nodeRadius, Paint()..color = fill);
      canvas.drawCircle(
        p,
        nodeRadius,
        Paint()
          ..color = border
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: S.demo(node.label),
          style: TextStyle(
            color: node.fill != null && border == AppColors.tertiary
                ? AppColors.onTertiary
                : AppColors.textPrimary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, p - Offset(tp.width / 2, tp.height / 2));
      if (node.badge != null) {
        final bp = p + Offset(nodeRadius * 0.7, -nodeRadius * 0.8);
        canvas.drawCircle(bp, 8, Paint()..color = AppColors.primary);
        final bt = TextPainter(
          text: TextSpan(
            text: node.badge == null ? '' : S.demo(node.badge!),
            style: TextStyle(
              color: AppColors.onPrimary,
              fontSize: 8,
              fontWeight: FontWeight.w700,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        bt.paint(canvas, bp - Offset(bt.width / 2, bt.height / 2));
      }
    }
  }

  void _drawLabel(
    Canvas canvas,
    String text,
    Offset center, {
    required Color color,
    required Color background,
    required double fontSize,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: S.demo(text),
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center,
        width: tp.width + 8,
        height: tp.height + 4,
      ),
      const Radius.circular(5),
    );
    canvas.drawRRect(rect, Paint()..color = background.withValues(alpha: 0.92));
    canvas.drawRRect(
      rect,
      Paint()
        ..color = AppColors.outline
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant _LabGraphPainter oldDelegate) => true;
}

class LabTreeNode {
  const LabTreeNode({
    required this.label,
    this.children = const <LabTreeNode>[],
    this.color,
    this.highlighted = false,
    this.badge,
  });

  final String label;
  final List<LabTreeNode> children;
  final Color? color;
  final bool highlighted;
  final String? badge;
}

/// 通用二叉树 / 多叉树绘制，节点为圆角矩形，支持高亮与角标。
class LabTreeView extends StatelessWidget {
  const LabTreeView({
    super.key,
    required this.root,
    this.height,
    this.nodeWidth = 42,
    this.levelHeight = 62,
  });

  final LabTreeNode? root;
  final double? height;
  final double nodeWidth;
  final double levelHeight;

  int _depth(LabTreeNode node) {
    var d = 0;
    for (final child in node.children) {
      d = math.max(d, 1 + _depth(child));
    }
    return d;
  }

  int _leaves(LabTreeNode node) {
    if (node.children.isEmpty) return 1;
    var count = 0;
    for (final child in node.children) {
      count += _leaves(child);
    }
    return count;
  }

  void _layout(
    LabTreeNode node,
    int depth,
    double left,
    double right,
    Map<LabTreeNode, Offset> out,
  ) {
    final x = (left + right) / 2;
    out[node] = Offset(x, 28 + depth * levelHeight);
    if (node.children.isEmpty) return;
    var totalLeaves = 0;
    for (final child in node.children) {
      totalLeaves += _leaves(child);
    }
    var cursor = left;
    final usable = right - left;
    for (final child in node.children) {
      final share = usable * _leaves(child) / totalLeaves;
      _layout(child, depth + 1, cursor, cursor + share, out);
      cursor += share;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tree = root;
    if (tree == null) {
      return Container(
        height: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.surfaceHigh.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
        ),
        child: DemoText(
          '空树',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      );
    }
    final computedHeight =
        height ?? (math.max(120, (_depth(tree) + 1) * levelHeight + 40));
    return Container(
      height: computedHeight,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final positions = <LabTreeNode, Offset>{};
          _layout(tree, 0, 24, width - 24, positions);
          return CustomPaint(
            painter: _LabTreePainter(
              positions: positions,
              nodeWidth: nodeWidth,
            ),
            child: const SizedBox.expand(),
          );
        },
      ),
    );
  }
}

class _LabTreePainter extends CustomPainter {
  _LabTreePainter({required this.positions, required this.nodeWidth});

  final Map<LabTreeNode, Offset> positions;
  final double nodeWidth;

  void _drawEdges(Canvas canvas, LabTreeNode node) {
    final from = positions[node]!;
    for (final child in node.children) {
      final to = positions[child]!;
      canvas.drawLine(
        from + Offset(0, 14),
        to - Offset(0, 14),
        Paint()
          ..color = AppColors.outline
          ..strokeWidth = 1.4,
      );
      _drawEdges(canvas, child);
    }
  }

  void _drawNodes(Canvas canvas, LabTreeNode node) {
    final p = positions[node]!;
    final color = node.color ?? AppColors.primary;
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: p, width: nodeWidth, height: 28),
      const Radius.circular(8),
    );
    canvas.drawRRect(
      rect,
      Paint()..color = color.withValues(alpha: node.highlighted ? 0.26 : 0.12),
    );
    canvas.drawRRect(
      rect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = node.highlighted ? 1.8 : 1.2,
    );
    final tp = TextPainter(
      text: TextSpan(
        text: S.demo(node.label),
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: nodeWidth - 6);
    tp.paint(canvas, p - Offset(tp.width / 2, tp.height / 2));
    if (node.badge != null) {
      final bp = p + Offset(nodeWidth / 2 - 4, -12);
      canvas.drawCircle(bp, 7, Paint()..color = AppColors.primary);
      final bt = TextPainter(
        text: TextSpan(
          text: node.badge == null ? '' : S.demo(node.badge!),
          style: TextStyle(
            color: AppColors.onPrimary,
            fontSize: 7.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      bt.paint(canvas, bp - Offset(bt.width / 2, bt.height / 2));
    }
    for (final child in node.children) {
      _drawNodes(canvas, child);
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final root = positions.keys.first;
    _drawEdges(canvas, root);
    _drawNodes(canvas, root);
  }

  @override
  bool shouldRepaint(covariant _LabTreePainter oldDelegate) => true;
}
