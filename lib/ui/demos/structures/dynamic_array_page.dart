import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class DynamicArrayFrame {
  const DynamicArrayFrame({
    required this.values,
    required this.capacity,
    required this.active,
    required this.codeLine,
    required this.note,
    this.resized = false,
  });

  final List<int> values;
  final int capacity;
  final int? active;
  final int codeLine;
  final String note;
  final bool resized;
}

/// 可变长数组（动态数组）演示：扩容、插入、删除与查找。
class DynamicArrayPage extends StatefulWidget {
  const DynamicArrayPage({super.key});

  @override
  State<DynamicArrayPage> createState() => _DynamicArrayPageState();
}

class _DynamicArrayPageState extends State<DynamicArrayPage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    'append(v):                    // 尾部追加',
    '  if size == capacity:        // 容量不足',
    '    resize(max(1, capacity * 2))  // 申请新数组并拷贝',
    '  data[size] = v; size += 1',
    'insert(i, v):                 // 在下标 i 插入',
    '  确保容量足够；把 [i, size) 整体后移一位',
    '  data[i] = v; size += 1',
    'remove(i):                    // 删除下标 i',
    '  把 (i, size) 整体前移一位；size -= 1',
    'search(v):                    // 无序数组线性查找',
    '  for i = 0..size-1: if data[i] == v return i',
  ];

  static const _complexity = ComplexityInfo([
    ComplexityEntry('按下标访问', 'O(1)'),
    ComplexityEntry('尾部追加（均摊）', 'O(1)'),
    ComplexityEntry('中间插入 / 删除', 'O(n)'),
    ComplexityEntry('查找（无序）', 'O(n)'),
    ComplexityEntry('空间', 'O(n)'),
  ], note: '动态数组用一块连续内存保存元素，容量不足时按倍数扩容并拷贝旧元素；均摊扩容代价为 O(1)，但中间插入删除仍需移动后续元素。');

  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();
  final TextEditingController _indexController = TextEditingController();

  late List<int> _values;
  late int _capacity;
  late List<DynamicArrayFrame> _frames;

  @override
  void initState() {
    super.initState();
    _values = <int>[12, 7, 25, 3, 18];
    _capacity = 8;
    _frames = <DynamicArrayFrame>[
      DynamicArrayFrame(
        values: List<int>.of(_values),
        capacity: _capacity,
        active: null,
        codeLine: 0,
        note: '初始数组：size = ${_values.length}，capacity = $_capacity。',
      ),
    ];
    _player.load(_frames.length);
  }

  @override
  void dispose() {
    _player.dispose();
    _valueController.dispose();
    _indexController.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  void _reset([List<int>? values, int? capacity]) {
    setState(() {
      _values = values ?? <int>[12, 7, 25, 3, 18];
      _capacity = capacity ?? 8;
      _frames = <DynamicArrayFrame>[
        DynamicArrayFrame(
          values: List<int>.of(_values),
          capacity: _capacity,
          active: null,
          codeLine: 0,
          note: '已重置：size = ${_values.length}，capacity = $_capacity。',
        ),
      ];
    });
    _player.load(_frames.length);
  }

  void _commit(
    List<DynamicArrayFrame> frames,
    List<int> finalValues,
    int capacity,
  ) {
    setState(() {
      _values = List<int>.of(finalValues);
      _capacity = capacity;
      _frames = frames;
    });
    _player.load(_frames.length);
  }

  void _append() {
    final value = int.tryParse(_valueController.text.trim());
    if (value == null) {
      _message('请输入有效的整数');
      return;
    }
    if (_values.length >= 12) {
      _message('演示最多展示 12 个元素');
      return;
    }
    final next = List<int>.of(_values);
    final frames = <DynamicArrayFrame>[];
    var cap = _capacity;
    if (next.length >= cap) {
      final old = cap;
      cap *= 2;
      frames.add(
        DynamicArrayFrame(
          values: List<int>.of(next),
          capacity: cap,
          active: null,
          resized: true,
          codeLine: 3,
          note: '容量已满（$old）：申请容量 $cap 的新数组，并把 $old 个元素拷贝过去。',
        ),
      );
    }
    next.add(value);
    frames.add(
      DynamicArrayFrame(
        values: List<int>.of(next),
        capacity: cap,
        active: next.length - 1,
        codeLine: 4,
        note: 'append($value)：写入末尾下标 ${next.length - 1}，size = ${next.length}。',
      ),
    );
    _commit(frames, next, cap);
  }

  void _insertAt() {
    final value = int.tryParse(_valueController.text.trim());
    final index = int.tryParse(_indexController.text.trim());
    if (value == null || index == null) {
      _message('请输入有效的数值和下标');
      return;
    }
    if (index < 0 || index > _values.length) {
      _message('下标必须在 0 ~ ${_values.length} 之间');
      return;
    }
    if (_values.length >= 12) {
      _message('演示最多展示 12 个元素');
      return;
    }
    final frames = <DynamicArrayFrame>[];
    final cap = _capacity;
    final shifted = List<int>.of(_values);
    frames.add(
      DynamicArrayFrame(
        values: List<int>.of(shifted),
        capacity: cap,
        active: index,
        codeLine: 6,
        note: '准备在下标 $index 插入 $value：先把它右侧元素整体后移一位。',
      ),
    );
    shifted.insert(index, value);
    frames.add(
      DynamicArrayFrame(
        values: List<int>.of(shifted),
        capacity: cap,
        active: index,
        codeLine: 7,
        note: '插入完成：data[$index] = $value，size = ${shifted.length}。',
      ),
    );
    _commit(frames, shifted, cap);
  }

  void _removeAt() {
    final index = int.tryParse(_indexController.text.trim());
    if (index == null || index < 0 || index >= _values.length) {
      _message('请输入 0 ~ ${_values.length - 1} 之间的下标');
      return;
    }
    final shifted = List<int>.of(_values);
    final removed = shifted.removeAt(index);
    final frames = <DynamicArrayFrame>[
      DynamicArrayFrame(
        values: List<int>.of(_values),
        capacity: _capacity,
        active: index,
        codeLine: 9,
        note: '删除 data[$index] = $removed：后续元素依次前移覆盖空位。',
      ),
      DynamicArrayFrame(
        values: shifted,
        capacity: _capacity,
        active: index < shifted.length ? index : null,
        codeLine: 9,
        note: '删除完成：size = ${shifted.length}，capacity 保持 $_capacity。',
      ),
    ];
    _commit(frames, shifted, _capacity);
  }

  void _search() {
    final value = int.tryParse(_valueController.text.trim());
    if (value == null) {
      _message('请输入要查找的整数');
      return;
    }
    final frames = <DynamicArrayFrame>[];
    int? found;
    for (var i = 0; i < _values.length; i++) {
      final hit = _values[i] == value;
      if (hit) found = i;
      frames.add(
        DynamicArrayFrame(
          values: List<int>.of(_values),
          capacity: _capacity,
          active: i,
          codeLine: 12,
          note: hit
              ? '比较 data[$i] = ${_values[i]} == $value，查找成功，返回下标 $i。'
              : '比较 data[$i] = ${_values[i]} 与 $value，不相等，继续向后。',
        ),
      );
      if (hit) break;
    }
    if (found == null) {
      frames.add(
        DynamicArrayFrame(
          values: List<int>.of(_values),
          capacity: _capacity,
          active: null,
          codeLine: 12,
          note: '遍历结束仍未找到 $value，返回 -1。',
        ),
      );
    }
    setState(() => _frames = frames);
    _player.load(_frames.length);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        return DemoPageScaffold(
          title: S.content('demo.name.dynamic-array', '动态数组'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.view_array_rounded,
              trailing: DemoText(
                'size ${frame.values.length} / capacity ${frame.capacity}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabDataStrip(
                    values: frame.values.map((e) => '$e').toList(),
                    labels: List<String>.generate(
                      frame.values.length,
                      (i) => '[$i]',
                    ),
                    active: frame.active == null
                        ? const <int>{}
                        : <int>{frame.active!},
                    cellWidth: 52,
                    cellHeight: 46,
                  ),
                  const SizedBox(height: 8),
                  LabDataStrip(
                    values: List<String>.generate(
                      frame.capacity,
                      (i) =>
                          i < frame.values.length ? '${frame.values[i]}' : '·',
                    ),
                    labels: List<String>.generate(
                      frame.capacity,
                      (i) => '[$i]',
                    ),
                    active: frame.resized ? const <int>{} : const <int>{},
                    muted: {
                      for (var i = frame.values.length; i < frame.capacity; i++)
                        i,
                    },
                    cellWidth: 38,
                    cellHeight: 34,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('元素个数 size', '${frame.values.length}'),
                      ('当前容量 capacity', '${frame.capacity}'),
                      (
                        '负载因子',
                        frame.capacity == 0
                            ? '—'
                            : (frame.values.length / frame.capacity)
                                  .toStringAsFixed(2),
                      ),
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
                        width: 100,
                        child: TextField(
                          controller: _valueController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('数值 v'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 90,
                        child: TextField(
                          controller: _indexController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: S.demo('下标 i'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '尾部追加',
                        icon: Icons.add_rounded,
                        filled: true,
                        onPressed: _append,
                      ),
                      DemoActionButton(
                        label: '按下标插入',
                        icon: Icons.playlist_add_rounded,
                        onPressed: _insertAt,
                      ),
                      DemoActionButton(
                        label: '按下标删除',
                        icon: Icons.delete_outline_rounded,
                        onPressed: _removeAt,
                      ),
                      DemoActionButton(
                        label: '查找数值',
                        icon: Icons.search_rounded,
                        onPressed: _search,
                      ),
                      DemoActionButton(
                        label: '重置',
                        icon: Icons.restart_alt_rounded,
                        onPressed: () => _reset(),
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
              title: S.aboutTitle(S.content('demo.name.dynamic-array', '动态数组')),
              text: '动态数组在连续内存上保存元素，支持 O(1) 下标访问；容量不足时通常按 2 倍扩容并拷贝全部元素。它是 ArrayList、Vector、Python list 等容器的核心实现思想。',
            ),
          ],
        );
      },
    );
  }
}
