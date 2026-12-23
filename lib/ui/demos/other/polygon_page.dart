import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum PolygonMode { area, pointInside }

class PolygonFrame {
  const PolygonFrame({
    required this.activeEdge,
    required this.runningSum,
    required this.area,
    required this.inside,
    required this.codeLine,
    required this.note,
  });

  final int? activeEdge;
  final int? runningSum;
  final double? area;
  final bool? inside;
  final int codeLine;
  final String note;
}

/// 计算几何：多边形面积（鞋带公式）与点在多边形内判定（射线法）。
class PolygonPage extends StatefulWidget {
  const PolygonPage({super.key});

  @override
  State<PolygonPage> createState() => _PolygonPageState();
}

class _PolygonPageState extends State<PolygonPage> with AppAppearanceAware {
  static const List<(int, int)> _vertices = <(int, int)>[
    (2, 2),
    (8, 2),
    (9, 6),
    (6, 9),
    (2, 7),
  ];
  static const _pseudo = <String>[
    '// 鞋带公式求面积',
    'sum = 0',
    'for i in 0..n-1:',
    '  j = (i + 1) mod n',
    '  sum += x[i] * y[j] - x[j] * y[i]',
    'area = |sum| / 2',
    '// 射线法判断点 P 是否在多边形内',
    'inside = false',
    'for 每条边 (A, B):',
    '  if (yA > yP) != (yB > yP):',
    '    xCross = xA + (yP - yA) * (xB - xA) / (yB - yA)',
    '    if xCross > xP: inside = !inside',
    'return inside',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('鞋带公式求面积', 'O(n)'),
      ComplexityEntry('射线法点在多边形内', 'O(n)'),
      ComplexityEntry('空间', 'O(1)'),
      ComplexityEntry('适用', '简单多边形；凹多边形也可用射线法'),
    ],
    note: '鞋带公式按顶点顺序把每条边的 x_i·y_{i+1} - x_{i+1}·y_i 相加，取绝对值的一半得到多边形面积。射线法从点 P 向右发射水平射线，统计与多边形边的相交次数：奇数次在内部，偶数次在外部（需处理 y 坐标半开区间避免顶点重复计数）。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _xController = TextEditingController(text: '4');
  final TextEditingController _yController = TextEditingController(text: '4');
  PolygonMode _mode = PolygonMode.area;
  (int, int) _query = (4, 4);
  late List<PolygonFrame> _frames;

  @override
  void initState() {
    super.initState();
    _frames = _buildFrames();
    _player.load(_frames.length);
  }

  @override
  void dispose() {
    _player.dispose();
    _xController.dispose();
    _yController.dispose();
    super.dispose();
  }

  List<PolygonFrame> _buildFrames() {
    return _mode == PolygonMode.area ? _areaFrames() : _insideFrames();
  }

  List<PolygonFrame> _areaFrames() {
    final frames = <PolygonFrame>[
      const PolygonFrame(
        activeEdge: null,
        runningSum: 0,
        area: null,
        inside: null,
        codeLine: 1,
        note: '鞋带公式初始化 sum = 0，依次处理多边形的每条有向边 (i → i+1)。',
      ),
    ];
    var sum = 0;
    for (var i = 0; i < _vertices.length; i++) {
      final a = _vertices[i];
      final b = _vertices[(i + 1) % _vertices.length];
      final term = a.$1 * b.$2 - b.$1 * a.$2;
      sum += term;
      frames.add(
        PolygonFrame(
          activeEdge: i,
          runningSum: sum,
          area: null,
          inside: null,
          codeLine: 4,
          note:
              '边 ${a.$1},${a.$2} → ${b.$1},${b.$2}：x_i·y_j - x_j·y_i = ${a.$1}×${b.$2} - ${b.$1}×${a.$2} = $term，累计 sum = $sum。',
        ),
      );
    }
    final area = sum.abs() / 2;
    frames.add(
      PolygonFrame(
        activeEdge: null,
        runningSum: sum,
        area: area,
        inside: null,
        codeLine: 5,
        note:
            '所有边处理完毕：sum = $sum，area = |sum| / 2 = ${area.toStringAsFixed(2)}。',
      ),
    );
    return frames;
  }

  List<PolygonFrame> _insideFrames() {
    final px = _query.$1;
    final py = _query.$2;
    final frames = <PolygonFrame>[
      PolygonFrame(
        activeEdge: null,
        runningSum: null,
        area: null,
        inside: false,
        codeLine: 7,
        note: '判断点 P($px, $py) 是否在多边形内：从 P 向右作水平射线，初始化 inside = false。',
      ),
    ];
    var inside = false;
    for (var i = 0; i < _vertices.length; i++) {
      final a = _vertices[i];
      final b = _vertices[(i + 1) % _vertices.length];
      final crossesY = (a.$2 > py) != (b.$2 > py);
      String note;
      if (!crossesY) {
        note =
            '边 ${a.$1},${a.$2} → ${b.$1},${b.$2} 的两端点在 y=$py 的同一侧，射线不会与该边相交。';
      } else {
        final xCross = a.$1 + (py - a.$2) * (b.$1 - a.$1) / (b.$2 - a.$2);
        final toRight = xCross > px;
        if (toRight) inside = !inside;
        note =
            '边 ${a.$1},${a.$2} → ${b.$1},${b.$2} 跨越 y=$py：交点横坐标 x=${xCross.toStringAsFixed(2)}，${toRight ? '在 P 右侧，相交次数 +1，inside 翻转' : '在 P 左侧，不在射线右侧，不计数'}。';
      }
      frames.add(
        PolygonFrame(
          activeEdge: i,
          runningSum: null,
          area: null,
          inside: inside,
          codeLine: crossesY ? 10 : 9,
          note: note,
        ),
      );
    }
    frames.add(
      PolygonFrame(
        activeEdge: null,
        runningSum: null,
        area: null,
        inside: inside,
        codeLine: 12,
        note: inside
            ? '交点个数为奇数：点 P($px, $py) 在多边形内部。'
            : '交点个数为偶数：点 P($px, $py) 在多边形外部。',
      ),
    );
    return frames;
  }

  void _setMode(PolygonMode mode) {
    setState(() {
      _mode = mode;
      _frames = _buildFrames();
    });
    _player.load(_frames.length);
  }

  void _applyPoint() {
    final x = int.tryParse(_xController.text.trim());
    final y = int.tryParse(_yController.text.trim());
    if (x == null || y == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: DemoText('请输入有效的点坐标 x、y')));
      return;
    }
    setState(() {
      _query = (x, y);
      _mode = PolygonMode.pointInside;
      _frames = _buildFrames();
    });
    _player.load(_frames.length);
  }

  void _reset() {
    setState(() {
      _mode = PolygonMode.area;
      _query = (4, 4);
      _xController.text = '4';
      _yController.text = '4';
      _frames = _buildFrames();
    });
    _player.load(_frames.length);
  }

  Offset _toOffset((int, int) p) =>
      Offset(0.12 + p.$1 / 11 * 0.76, 0.92 - p.$2 / 11 * 0.84);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final polygonNodes = <LabNode>[
          for (var i = 0; i < _vertices.length; i++)
            LabNode(
              label: '$i',
              border:
                  frame.activeEdge == i ||
                      frame.activeEdge ==
                          (i + _vertices.length - 1) % _vertices.length
                  ? AppColors.primary
                  : AppColors.outline,
              fill:
                  frame.activeEdge == i ||
                      frame.activeEdge ==
                          (i + _vertices.length - 1) % _vertices.length
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.surfaceHigh,
            ),
        ];
        final polygonEdges = <LabEdge>[
          for (var i = 0; i < _vertices.length; i++)
            LabEdge(
              from: i,
              to: (i + 1) % _vertices.length,
              color: frame.activeEdge == i
                  ? AppColors.primary
                  : AppColors.outline,
              width: frame.activeEdge == i ? 2.8 : 1.6,
            ),
        ];
        final showPoint = _mode == PolygonMode.pointInside;
        final positions = <Offset>[
          ..._vertices.map(_toOffset),
          if (showPoint) _toOffset(_query),
        ];
        final nodes = <LabNode>[
          ...polygonNodes,
          if (showPoint)
            LabNode(
              label: 'P',
              border: frame.inside == true
                  ? AppColors.tertiary
                  : AppColors.warning,
              fill:
                  (frame.inside == true
                          ? AppColors.tertiary
                          : AppColors.warning)
                      .withValues(alpha: 0.22),
            ),
        ];
        return DemoPageScaffold(
          title: S.content('demo.name.polygon', '计算几何'),
          children: [
            DemoCard(
              title: '选择演示',
              icon: Icons.touch_app_rounded,
              child: LabChoiceBar<PolygonMode>(
                value: _mode,
                options: const [
                  (PolygonMode.area, '多边形面积（鞋带公式）'),
                  (PolygonMode.pointInside, '点在多边形内（射线法）'),
                ],
                onChanged: _setMode,
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.visualization,
              icon: Icons.polyline_outlined,
              trailing: DemoText(
                _mode == PolygonMode.area ? '鞋带公式' : '水平射线法',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabGraphView(
                    positions: positions,
                    nodes: nodes,
                    edges: polygonEdges,
                    height: 280,
                    nodeRadius: 16,
                  ),
                  const SizedBox(height: 10),
                  if (showPoint)
                    DemoText(
                      '查询点 P = (${_query.$1}, ${_query.$2})',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  if (showPoint) const SizedBox(height: 8),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('顶点数', '${_vertices.length}'),
                      (
                        '当前边',
                        frame.activeEdge == null
                            ? '—'
                            : '${frame.activeEdge} → ${(frame.activeEdge! + 1) % _vertices.length}',
                      ),
                      (
                        _mode == PolygonMode.area ? '累计 sum' : '判断结果',
                        _mode == PolygonMode.area
                            ? '${frame.runningSum ?? '—'}'
                            : frame.inside == true
                            ? '在多边形内'
                            : frame.inside == false
                            ? '在多边形外'
                            : '—',
                      ),
                      (
                        '面积',
                        frame.area == null
                            ? '—'
                            : frame.area!.toStringAsFixed(2),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            DemoCard(
              title: S.operations,
              icon: Icons.tune_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 90,
                        child: TextField(
                          controller: _xController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('点 x'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 90,
                        child: TextField(
                          controller: _yController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('点 y'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '判断此点',
                        icon: Icons.my_location_rounded,
                        filled: true,
                        onPressed: _applyPoint,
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
                    onReset: () => _player.jumpTo(0),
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
              title: S.aboutTitle(S.content('demo.name.polygon', '计算几何')),
              text: '计算几何处理点、线、多边形等几何对象的算法。鞋带公式用相邻顶点的叉积和求多边形面积；射线法用水平射线与边的交点奇偶性判断点是否在多边形内部，两者都是 O(n) 的经典方法。',
            ),
          ],
        );
      },
    );
  }
}
