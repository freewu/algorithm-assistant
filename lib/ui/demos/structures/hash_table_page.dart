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

class HashTableFrame {
  const HashTableFrame({
    required this.buckets,
    required this.activeBucket,
    required this.activePos,
    required this.codeLine,
    required this.note,
    required this.probes,
  });

  final List<List<int>> buckets;
  final int? activeBucket;
  final int? activePos;
  final int codeLine;
  final String note;
  final int probes;
}

/// 哈希表（链地址法）演示：散列、插入、查找与删除。
class HashTablePage extends StatefulWidget {
  const HashTablePage({super.key});

  @override
  State<HashTablePage> createState() => _HashTablePageState();
}

class _HashTablePageState extends State<HashTablePage> with AppAppearanceAware {
  static const int _bucketCount = 7;
  static const _pseudo = <String>[
    'hash(key) = key mod m          // m = 桶数量 7',
    'insert(key):',
    '  b = hash(key)',
    '  遍历桶 b 的链表：若 key 已存在则更新',
    '  否则把新节点插入桶 b 的链表中',
    'search(key):',
    '  b = hash(key); 沿桶 b 的链表逐项比较',
    '  找到返回 value，走到末尾返回 null',
    'delete(key):',
    '  在桶 b 的链表中定位并摘除节点',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('理想均匀散列', 'O(1) 平均'),
      ComplexityEntry('最坏情况（全部冲突）', 'O(n)'),
      ComplexityEntry('空间', 'O(n + m)'),
      ComplexityEntry('装填因子 α', 'n / m'),
    ],
    note: '哈希表通过散列函数把键映射到桶下标；链地址法把冲突的键放在同一桶的链表中。装填因子越高冲突越多，通常通过扩容并重新散列保持平均 O(1) 操作。',
  );

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _keyController = TextEditingController();
  late List<HashTableFrame> _frames;

  @override
  void initState() {
    super.initState();
    final buckets = List<List<int>>.generate(_bucketCount, (_) => <int>[]);
    for (final key in <int>[15, 8, 23, 1, 17]) {
      buckets[key % _bucketCount].add(key);
    }
    _frames = <HashTableFrame>[
      HashTableFrame(
        buckets: buckets,
        activeBucket: null,
        activePos: null,
        codeLine: 0,
        note:
            '哈希表有 $_bucketCount 个桶，散列函数 h(k) = k mod $_bucketCount；初始键 [15, 8, 23, 1, 17] 中 1、8、15 落到同一个桶，发生冲突。',
        probes: 0,
      ),
    ];
    _player.load(1);
  }

  @override
  void dispose() {
    _player.dispose();
    _keyController.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  List<List<int>> _copy(List<List<int>> buckets) =>
      buckets.map((chain) => List<int>.of(chain)).toList();

  void _commit(List<HashTableFrame> frames) {
    setState(() => _frames = frames);
    _player.load(_frames.length);
  }

  void _insert() {
    final key = int.tryParse(_keyController.text.trim());
    if (key == null) {
      _message('请输入有效的整数键');
      return;
    }
    final bucket = key % _bucketCount;
    final current = _copy(_frames.last.buckets);
    final frames = <HashTableFrame>[];
    frames.add(
      HashTableFrame(
        buckets: _copy(current),
        activeBucket: bucket,
        activePos: null,
        codeLine: 1,
        note: '计算散列 h($key) = $key mod $_bucketCount = $bucket，定位到桶 $bucket。',
        probes: 1,
      ),
    );
    var probes = 1;
    for (var i = 0; i < current[bucket].length; i++) {
      probes++;
      final same = current[bucket][i] == key;
      frames.add(
        HashTableFrame(
          buckets: _copy(current),
          activeBucket: bucket,
          activePos: i,
          codeLine: 4,
          note: same
              ? '桶 $bucket 的第 ${i + 1} 项已经是 $key：键已存在，更新对应值即可。'
              : '比较桶 $bucket 的第 ${i + 1} 项 ${current[bucket][i]} 与 $key，不相等，继续沿链表向下。',
          probes: probes,
        ),
      );
      if (same) {
        _commit(frames);
        return;
      }
    }
    current[bucket].add(key);
    frames.add(
      HashTableFrame(
        buckets: _copy(current),
        activeBucket: bucket,
        activePos: current[bucket].length - 1,
        codeLine: 4,
        note: '链表走到末尾未找到 $key：在桶 $bucket 的链表末尾插入新节点（共探测 $probes 次）。',
        probes: probes,
      ),
    );
    _commit(frames);
  }

  void _search() {
    final key = int.tryParse(_keyController.text.trim());
    if (key == null) {
      _message('请输入要查找的整数键');
      return;
    }
    final bucket = key % _bucketCount;
    final current = _copy(_frames.last.buckets);
    final frames = <HashTableFrame>[
      HashTableFrame(
        buckets: _copy(current),
        activeBucket: bucket,
        activePos: null,
        codeLine: 5,
        note: '计算散列 h($key) = $bucket，先检查桶 $bucket 的链表。',
        probes: 1,
      ),
    ];
    var probes = 1;
    var found = false;
    for (var i = 0; i < current[bucket].length; i++) {
      probes++;
      final hit = current[bucket][i] == key;
      frames.add(
        HashTableFrame(
          buckets: _copy(current),
          activeBucket: bucket,
          activePos: i,
          codeLine: 7,
          note: hit
              ? '比较第 ${i + 1} 项：${current[bucket][i]} == $key，查找命中！'
              : '比较第 ${i + 1} 项：${current[bucket][i]} != $key，继续下一个节点。',
          probes: probes,
        ),
      );
      if (hit) {
        found = true;
        break;
      }
    }
    if (!found) {
      frames.add(
        HashTableFrame(
          buckets: _copy(current),
          activeBucket: bucket,
          activePos: null,
          codeLine: 7,
          note: '桶 $bucket 的链表已遍历完，未找到 $key，返回 null（共探测 $probes 次）。',
          probes: probes,
        ),
      );
    }
    _commit(frames);
  }

  void _delete() {
    final key = int.tryParse(_keyController.text.trim());
    if (key == null) {
      _message('请输入要删除的整数键');
      return;
    }
    final bucket = key % _bucketCount;
    final current = _copy(_frames.last.buckets);
    final pos = current[bucket].indexOf(key);
    final frames = <HashTableFrame>[
      HashTableFrame(
        buckets: _copy(current),
        activeBucket: bucket,
        activePos: pos >= 0 ? pos : null,
        codeLine: 9,
        note: pos >= 0
            ? '散列到桶 $bucket，在链表中定位到 $key（第 ${pos + 1} 项），准备摘除节点。'
            : '散列到桶 $bucket，但链表中不存在 $key，删除失败。',
        probes: pos >= 0 ? pos + 2 : current[bucket].length + 1,
      ),
    ];
    if (pos >= 0) {
      current[bucket].removeAt(pos);
      frames.add(
        HashTableFrame(
          buckets: _copy(current),
          activeBucket: bucket,
          activePos: null,
          codeLine: 9,
          note:
              '已删除 $key：把前驱的 next 指向后继（或更新桶头），桶 $bucket 现在有 ${current[bucket].length} 个键。',
          probes: frames.last.probes,
        ),
      );
    }
    _commit(frames);
  }

  void _randomOp() {
    final key = _random.nextInt(40) + 1;
    _keyController.text = '$key';
    switch (_random.nextInt(3)) {
      case 0:
        _insert();
      case 1:
        _search();
      default:
        _delete();
    }
  }

  void _reset() {
    final buckets = List<List<int>>.generate(_bucketCount, (_) => <int>[]);
    for (final key in <int>[15, 8, 23, 1, 17]) {
      buckets[key % _bucketCount].add(key);
    }
    _commit(<HashTableFrame>[
      HashTableFrame(
        buckets: buckets,
        activeBucket: null,
        activePos: null,
        codeLine: 0,
        note: '已重置哈希表。',
        probes: 0,
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        return DemoPageScaffold(
          title: S.content('demo.name.hash-table', '哈希表'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.table_rows_rounded,
              trailing: DemoText(
                'n = ${frame.buckets.fold<int>(0, (s, c) => s + c.length)} / m = $_bucketCount',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      for (var b = 0; b < _bucketCount; b++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 58,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: DemoText(
                                    '桶 [$b]',
                                    style: TextStyle(
                                      color: frame.activeBucket == b
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: frame.buckets[b].isEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: DemoText(
                                          '∅ 空链表',
                                          style: TextStyle(
                                            color: AppColors.textSecondary
                                                .withValues(alpha: 0.6),
                                            fontSize: 11,
                                          ),
                                        ),
                                      )
                                    : LabDataStrip(
                                        values: frame.buckets[b]
                                            .map((e) => '$e')
                                            .toList(),
                                        active:
                                            frame.activeBucket == b &&
                                                frame.activePos != null &&
                                                frame.activePos! >= 0 &&
                                                frame.activePos! <
                                                    frame.buckets[b].length
                                            ? <int>{frame.activePos!}
                                            : const <int>{},
                                        cellWidth: 46,
                                        cellHeight: 34,
                                        showArrows: true,
                                      ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前桶 / 正在比较的节点'),
                      (AppColors.textSecondary, '链表节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      (
                        '元素数 n',
                        '${frame.buckets.fold<int>(0, (s, c) => s + c.length)}',
                      ),
                      ('桶数 m', '$_bucketCount'),
                      (
                        '装填因子 α',
                        (frame.buckets.fold<int>(0, (s, c) => s + c.length) /
                                _bucketCount)
                            .toStringAsFixed(2),
                      ),
                      ('本次探测', '${frame.probes}'),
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
                          controller: _keyController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('键 key'),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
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
                        label: '删除',
                        icon: Icons.delete_outline_rounded,
                        onPressed: _delete,
                      ),
                      DemoActionButton(
                        label: '随机操作',
                        icon: Icons.casino_outlined,
                        onPressed: _randomOp,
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
                    onRandom: _randomOp,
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
              title: S.aboutTitle(S.content('demo.name.hash-table', '哈希表')),
              text: '哈希表通过散列函数把键映射到桶，链地址法用链表保存发生冲突的键。这里的桶数量固定为 7，修改键值可以观察 h(k) = k mod 7 的落桶与冲突处理过程。',
            ),
          ],
        );
      },
    );
  }
}
