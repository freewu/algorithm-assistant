import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/demo_text.dart';

/// 跳表中的节点快照：值 + 层高（出现在 L1..Lheight）。
class SkipListEntry {
  const SkipListEntry({required this.value, required this.height});

  final int value;
  final int height;
}

/// 跳表演示的一帧快照。
class SkipListFrame {
  const SkipListFrame({
    required this.entries,
    required this.codeLine,
    required this.note,
    required this.searches,
    required this.inserts,
    this.activeLevel,
    this.activeValue,
    this.visited = const <int>{},
    this.foundValue,
    this.insertedValue,
  });

  final List<SkipListEntry> entries;
  final int? codeLine;
  final String note;
  final int searches;
  final int inserts;

  /// 当前指针所在层（0 为底层 L1），null 表示没有活动指针。
  final int? activeLevel;

  /// 当前指针指向的节点键；null 且 activeLevel 非空时表示 HEAD。
  final int? activeValue;

  /// 查找或插入搜索路径经过的节点键。
  final Set<int> visited;
  final int? foundValue;
  final int? insertedValue;

  int get maxLevel {
    var result = 1;
    for (final entry in entries) {
      if (entry.height > result) result = entry.height;
    }
    return result;
  }
}

const double _kSkipRowHeight = 44;
const double _kSkipNodeWidth = 38;
const double _kSkipNodeHeight = 28;
const double _kSkipCellWidth = 48;
const double _kSkipHeadWidth = 50;
const double _kSkipNullWidth = 44;
const double _kSkipLabelWidth = 30;

/// 跳表演示：在有序链表上建立多级随机索引，演示查找、插入与删除。
class SkipListPage extends StatefulWidget {
  const SkipListPage({super.key});

  @override
  State<SkipListPage> createState() => _SkipListPageState();
}

class _SkipListPageState extends State<SkipListPage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'search(target):',
    '  cur = head',
    '  for level = top downto 0:',
    '    while cur.next[level] != null and cur.next[level].key < target:',
    '      cur = cur.next[level]               // 向右跳跃',
    '    if cur.next[level] != null and cur.next[level].key == target:',
    '      return cur.next[level]              // 找到目标',
    '  return null',
    'insert(target):',
    '  update[level] = 每层最后一个 key < target 的节点',
    '  newHeight = 抛硬币决定层高（1..maxLevel）',
    '  在 L1..newHeight 各层把新节点接到 update[level] 之后',
    'delete(target):',
    '  先按 search 逐层记录 update[level]',
    '  把各层 update[level].next 指向 target.next[level]',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('查找（平均）', 'O(log n)'),
      ComplexityEntry('插入（平均）', 'O(log n)'),
      ComplexityEntry('删除（平均）', 'O(log n)'),
      ComplexityEntry('最坏情况', 'O(n)'),
      ComplexityEntry('空间', 'O(n)'),
    ],
    note: '跳表用抛硬币的方式为每个节点随机分配层高：约一半节点只出现在 L1，四分之一出现在 L1~L2，以此类推。这种概率平衡让查找、插入与删除的平均复杂度都是 O(log n)，而实现只需要链表指针操作。',
  );

  static const _seedEntries = <SkipListEntry>[
    SkipListEntry(value: 10, height: 1),
    SkipListEntry(value: 20, height: 2),
    SkipListEntry(value: 30, height: 1),
    SkipListEntry(value: 40, height: 4),
    SkipListEntry(value: 50, height: 1),
    SkipListEntry(value: 60, height: 2),
    SkipListEntry(value: 70, height: 3),
  ];

  static const int _maxNodes = 12;

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _valueController = TextEditingController();

  List<SkipListEntry> _entries = List<SkipListEntry>.of(_seedEntries);
  late List<SkipListFrame> _frames;
  var _searches = 0;
  var _inserts = 0;

  @override
  void initState() {
    super.initState();
    _valueController.text = '65';
    _frames = <SkipListFrame>[_initialFrame()];
    _player.load(1);
  }

  @override
  void dispose() {
    _player.dispose();
    _valueController.dispose();
    super.dispose();
  }

  static int _maxLevelOf(List<SkipListEntry> entries) {
    var result = 1;
    for (final entry in entries) {
      if (entry.height > result) result = entry.height;
    }
    return result;
  }

  static int _nextIndex(List<SkipListEntry> entries, int pos, int level) {
    for (var i = pos + 1; i < entries.length; i++) {
      if (entries[i].height > level) return i;
    }
    return -1;
  }

  SkipListFrame _initialFrame() {
    return SkipListFrame(
      entries: List<SkipListEntry>.of(_entries),
      codeLine: null,
      note: '初始跳表包含 [10, 20, 30, 40, 50, 60, 70]：40 的层高为 4、70 为 3、20 和 60 为 2，其余为 1；最高层为 L4。',
      searches: 0,
      inserts: 0,
    );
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

  void _commit(List<SkipListFrame> frames) {
    setState(() {
      _frames = frames;
    });
    _player.load(frames.length);
  }

  void _search() {
    final target = _readValue();
    if (target == null) return;
    final entries = _entries;
    final maxLevel = _maxLevelOf(entries);
    final visited = <int>{};
    final frames = <SkipListFrame>[];
    final searches = _searches + 1;

    frames.add(
      SkipListFrame(
        entries: List<SkipListEntry>.of(entries),
        codeLine: 1,
        note: '从最高层 L$maxLevel 的表头 HEAD 出发，开始查找 $target。',
        activeLevel: maxLevel - 1,
        activeValue: null,
        searches: searches,
        inserts: _inserts,
      ),
    );

    var pos = -1;
    var found = false;
    for (var level = maxLevel - 1; level >= 0 && !found; level--) {
      while (true) {
        final next = _nextIndex(entries, pos, level);
        if (next == -1) {
          if (level > 0) {
            frames.add(
              SkipListFrame(
                entries: List<SkipListEntry>.of(entries),
                codeLine: 2,
                note: '在 L${level + 1} 已到 NULL，从当前节点下降到 L$level 继续查找。',
                activeLevel: level,
                activeValue: pos < 0 ? null : entries[pos].value,
                visited: Set<int>.of(visited),
                searches: searches,
                inserts: _inserts,
              ),
            );
          }
          break;
        }
        final nextValue = entries[next].value;
        if (nextValue < target) {
          pos = next;
          visited.add(nextValue);
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 4,
              note: '在 L${level + 1} 向右跳跃到 $nextValue（仍小于 $target）。',
              activeLevel: level,
              activeValue: nextValue,
              visited: Set<int>.of(visited),
              searches: searches,
              inserts: _inserts,
            ),
          );
          continue;
        }
        if (nextValue == target) {
          visited.add(target);
          found = true;
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 6,
              note: '在 L${level + 1} 找到目标 $target，共访问 ${visited.length} 个节点。',
              activeLevel: level,
              activeValue: target,
              visited: Set<int>.of(visited),
              foundValue: target,
              searches: searches,
              inserts: _inserts,
            ),
          );
          break;
        }
        if (level > 0) {
          final current = pos < 0 ? 'HEAD' : '${entries[pos].value}';
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 2,
              note:
                  '在 L${level + 1} 从 $current 看向 $nextValue，它大于 $target，下降到 L$level。',
              activeLevel: level,
              activeValue: pos < 0 ? null : entries[pos].value,
              visited: Set<int>.of(visited),
              searches: searches,
              inserts: _inserts,
            ),
          );
        }
        break;
      }
    }

    if (!found) {
      frames.add(
        SkipListFrame(
          entries: List<SkipListEntry>.of(entries),
          codeLine: 7,
          note: '所有层都检查完毕，跳表中不存在 $target；共访问 ${visited.length} 个节点。',
          visited: Set<int>.of(visited),
          searches: searches,
          inserts: _inserts,
        ),
      );
    }

    setState(() {
      _searches = searches;
    });
    _commit(frames);
  }

  int _randomHeight() {
    var height = 1;
    while (height < 4 && _random.nextBool()) {
      height++;
    }
    return height;
  }

  void _insert() {
    final target = _readValue();
    if (target == null) return;
    if (_entries.length >= _maxNodes) {
      _message('演示最多展示 $_maxNodes 个节点');
      return;
    }
    final entries = _entries;
    final maxLevel = _maxLevelOf(entries);
    final visited = <int>{};
    final frames = <SkipListFrame>[];

    frames.add(
      SkipListFrame(
        entries: List<SkipListEntry>.of(entries),
        codeLine: 9,
        note: '从最高层 L$maxLevel 的 HEAD 出发，查找 $target 在每层的插入前驱 update[level]。',
        activeLevel: maxLevel - 1,
        activeValue: null,
        searches: _searches,
        inserts: _inserts,
      ),
    );

    var pos = -1;
    var duplicate = false;
    for (var level = maxLevel - 1; level >= 0 && !duplicate; level--) {
      while (true) {
        final next = _nextIndex(entries, pos, level);
        if (next != -1 && entries[next].value < target) {
          pos = next;
          visited.add(entries[pos].value);
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 9,
              note:
                  '在 L${level + 1} 向右移动到 ${entries[pos].value}，继续寻找 $target 的插入位置。',
              activeLevel: level,
              activeValue: entries[pos].value,
              visited: Set<int>.of(visited),
              searches: _searches,
              inserts: _inserts,
            ),
          );
          continue;
        }
        if (next != -1 && entries[next].value == target) {
          duplicate = true;
          visited.add(target);
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 9,
              note: '在 L${level + 1} 发现 $target 已存在，跳表不保存重复键，插入取消。',
              activeLevel: level,
              activeValue: target,
              visited: Set<int>.of(visited),
              foundValue: target,
              searches: _searches,
              inserts: _inserts,
            ),
          );
          break;
        }
        if (level > 0) {
          final nextLabel = next == -1 ? 'NULL' : '${entries[next].value}';
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 9,
              note:
                  '在 L${level + 1} 看到 $nextLabel，大于 $target，记录当前节点为 update[L${level + 1}] 并下降到 L$level。',
              activeLevel: level,
              activeValue: pos < 0 ? null : entries[pos].value,
              visited: Set<int>.of(visited),
              searches: _searches,
              inserts: _inserts,
            ),
          );
        }
        break;
      }
    }

    if (duplicate) {
      _commit(frames);
      return;
    }

    final height = _randomHeight();
    frames.add(
      SkipListFrame(
        entries: List<SkipListEntry>.of(entries),
        codeLine: 10,
        note: height == 1
            ? '抛硬币决定层高：新节点 $target 的层高为 1，只出现在 L1。'
            : '抛硬币决定层高：新节点 $target 的层高为 $height，出现在 L1 到 L$height。',
        visited: Set<int>.of(visited),
        searches: _searches,
        inserts: _inserts,
      ),
    );

    final updated = <SkipListEntry>[
      ...entries,
      SkipListEntry(value: target, height: height),
    ]..sort((a, b) => a.value.compareTo(b.value));
    final inserts = _inserts + 1;
    final updatedMaxLevel = _maxLevelOf(updated);
    frames.add(
      SkipListFrame(
        entries: List<SkipListEntry>.of(updated),
        codeLine: 11,
        note: height == 1
            ? '在 L1 把 $target 接到前驱之后，插入完成；当前最高层为 L$updatedMaxLevel。'
            : '在 L1..L$height 各层把 $target 接到前驱之后，插入完成；当前最高层为 L$updatedMaxLevel。',
        visited: Set<int>.of(visited),
        insertedValue: target,
        searches: _searches,
        inserts: inserts,
      ),
    );

    setState(() {
      _entries = updated;
      _inserts = inserts;
    });
    _commit(frames);
  }

  void _delete() {
    final target = _readValue();
    if (target == null) return;
    final entries = _entries;
    final maxLevel = _maxLevelOf(entries);
    final visited = <int>{};
    final frames = <SkipListFrame>[];

    frames.add(
      SkipListFrame(
        entries: List<SkipListEntry>.of(entries),
        codeLine: 13,
        note: '先按查找流程定位 $target，并记录它在各层的前驱。',
        activeLevel: maxLevel - 1,
        activeValue: null,
        searches: _searches,
        inserts: _inserts,
      ),
    );

    var pos = -1;
    var found = false;
    for (var level = maxLevel - 1; level >= 0 && !found; level--) {
      while (true) {
        final next = _nextIndex(entries, pos, level);
        if (next == -1) {
          if (level > 0) {
            frames.add(
              SkipListFrame(
                entries: List<SkipListEntry>.of(entries),
                codeLine: 13,
                note: '在 L${level + 1} 已到 NULL，下降到 L$level 继续定位 $target。',
                activeLevel: level,
                activeValue: pos < 0 ? null : entries[pos].value,
                visited: Set<int>.of(visited),
                searches: _searches,
                inserts: _inserts,
              ),
            );
          }
          break;
        }
        final nextValue = entries[next].value;
        if (nextValue < target) {
          pos = next;
          visited.add(nextValue);
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 13,
              note: '在 L${level + 1} 向右移动到 $nextValue，继续定位 $target。',
              activeLevel: level,
              activeValue: nextValue,
              visited: Set<int>.of(visited),
              searches: _searches,
              inserts: _inserts,
            ),
          );
          continue;
        }
        if (nextValue == target) {
          visited.add(target);
          found = true;
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 13,
              note: '在 L${level + 1} 找到待删除节点 $target，可以开始修改各层指针。',
              activeLevel: level,
              activeValue: target,
              visited: Set<int>.of(visited),
              foundValue: target,
              searches: _searches,
              inserts: _inserts,
            ),
          );
          break;
        }
        if (level > 0) {
          final current = pos < 0 ? 'HEAD' : '${entries[pos].value}';
          frames.add(
            SkipListFrame(
              entries: List<SkipListEntry>.of(entries),
              codeLine: 13,
              note:
                  '在 L${level + 1} 从 $current 看向 $nextValue，它大于 $target，下降到 L$level。',
              activeLevel: level,
              activeValue: pos < 0 ? null : entries[pos].value,
              visited: Set<int>.of(visited),
              searches: _searches,
              inserts: _inserts,
            ),
          );
        }
        break;
      }
    }

    if (!found) {
      frames.add(
        SkipListFrame(
          entries: List<SkipListEntry>.of(entries),
          codeLine: 13,
          note: '逐层查找结束仍未找到 $target，跳表中不存在该键，删除操作结束。',
          visited: Set<int>.of(visited),
          searches: _searches,
          inserts: _inserts,
        ),
      );
      _commit(frames);
      return;
    }

    final updated = entries
        .where((entry) => entry.value != target)
        .toList(growable: false);
    final updatedMaxLevel = _maxLevelOf(updated);
    frames.add(
      SkipListFrame(
        entries: List<SkipListEntry>.of(updated),
        codeLine: 14,
        note: '把各层指向 $target 的指针改为指向后继，删除完成；当前最高层为 L$updatedMaxLevel。',
        visited: Set<int>.of(visited),
        searches: _searches,
        inserts: _inserts,
      ),
    );

    setState(() {
      _entries = updated;
    });
    _commit(frames);
  }

  void _randomInsert() {
    if (_entries.length >= _maxNodes) {
      _message('演示最多展示 $_maxNodes 个节点');
      return;
    }
    final existing = _entries.map((entry) => entry.value).toSet();
    var value = _random.nextInt(90) + 5;
    var guard = 0;
    while (existing.contains(value) && guard++ < 100) {
      value = _random.nextInt(90) + 5;
    }
    _valueController.text = '$value';
    _insert();
  }

  void _reset() {
    setState(() {
      _entries = List<SkipListEntry>.of(_seedEntries);
      _searches = 0;
      _inserts = 0;
      _valueController.text = '65';
      _frames = <SkipListFrame>[_initialFrame()];
    });
    _player.load(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        return DemoPageScaffold(
          title: S.content('demo.name.skip-list', '跳表'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.view_list_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SkipListView(frame: frame),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前指针 / 目标节点'),
                      (AppColors.secondary, '查找经过的节点'),
                      (AppColors.tertiary, '普通节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点数', '${frame.entries.length}'),
                      ('最高层', 'L${frame.maxLevel}'),
                      ('查找次数', '${frame.searches}'),
                      ('插入次数', '${frame.inserts}'),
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
                        width: 128,
                        child: TextField(
                          controller: _valueController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                          ),
                          decoration: InputDecoration(
                            labelText: S.demo('目标值 / 插入值'),
                            isDense: true,
                            border: const OutlineInputBorder(),
                          ),
                          onSubmitted: (_) => _search(),
                        ),
                      ),
                      DemoActionButton(
                        label: '查找',
                        icon: Icons.search_rounded,
                        filled: true,
                        onPressed: _search,
                      ),
                      DemoActionButton(
                        label: '插入',
                        icon: Icons.add_rounded,
                        onPressed: _insert,
                      ),
                      DemoActionButton(
                        label: '删除',
                        icon: Icons.delete_outline_rounded,
                        onPressed: _delete,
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
              title: S.aboutTitle(S.content('demo.name.skip-list', '跳表')),
              text: '跳表（Skip List）在有序链表上建立多级随机索引：底层 L1 包含全部节点，越往上层节点越稀疏。查找时从最高层 HEAD 出发，能向右跳就向右，否则下降一层。平均查找、插入、删除都是 O(log n)，实现比平衡树简单，因此常用于内存索引与有序集合。',
            ),
          ],
        );
      },
    );
  }
}

/// 跳表的多层链表示意图：每行是一层，节点按高度重复出现。
class _SkipListView extends StatelessWidget {
  const _SkipListView({required this.frame});

  final SkipListFrame frame;

  @override
  Widget build(BuildContext context) {
    final entries = frame.entries;
    final maxLevel = frame.maxLevel;
    final rowsHeight = maxLevel * _kSkipRowHeight;
    final chartWidth =
        _kSkipHeadWidth + entries.length * _kSkipCellWidth + _kSkipNullWidth;
    final activeRow = frame.activeLevel == null
        ? null
        : maxLevel - 1 - frame.activeLevel!;

    double nodeCenterX(int index) =>
        _kSkipHeadWidth + (index + 0.5) * _kSkipCellWidth;
    const headCenterX = _kSkipHeadWidth / 2;
    final nullCenterX =
        _kSkipHeadWidth +
        entries.length * _kSkipCellWidth +
        _kSkipNullWidth / 2;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: _kSkipLabelWidth,
          height: rowsHeight,
          child: Column(
            children: [
              for (var row = 0; row < maxLevel; row++)
                SizedBox(
                  height: _kSkipRowHeight,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: DemoText(
                      'L${maxLevel - row}',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                        fontWeight: activeRow == row
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: activeRow == row
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: chartWidth,
              height: rowsHeight,
              child: Stack(
                children: [
                  for (var row = 0; row < maxLevel; row++)
                    Positioned(
                      top: row * _kSkipRowHeight,
                      left: 0,
                      right: 0,
                      height: _kSkipRowHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: activeRow == row
                              ? AppColors.primary.withValues(alpha: 0.06)
                              : null,
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.outline.withValues(alpha: 0.35),
                              width: 0.7,
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _SkipListLinksPainter(
                        entries: entries,
                        maxLevel: maxLevel,
                        activeLevel: frame.activeLevel,
                        activeValue: frame.activeValue,
                        visited: frame.visited,
                      ),
                    ),
                  ),
                  for (var row = 0; row < maxLevel; row++) ...[
                    _positionedBox(
                      centerX: headCenterX,
                      row: row,
                      width: _kSkipHeadWidth - 8,
                      child: _SkipNodeBox(
                        label: 'HEAD',
                        width: _kSkipHeadWidth - 8,
                        active:
                            frame.activeLevel == maxLevel - 1 - row &&
                            frame.activeValue == null,
                        visited: false,
                        muted: true,
                      ),
                    ),
                    for (var i = 0; i < entries.length; i++)
                      if (entries[i].height > maxLevel - 1 - row)
                        _positionedBox(
                          centerX: nodeCenterX(i),
                          row: row,
                          width: _kSkipNodeWidth,
                          child: _SkipNodeBox(
                            label: '${entries[i].value}',
                            width: _kSkipNodeWidth,
                            active:
                                frame.activeLevel == maxLevel - 1 - row &&
                                frame.activeValue == entries[i].value,
                            visited: frame.visited.contains(entries[i].value),
                            highlighted:
                                frame.foundValue == entries[i].value ||
                                frame.insertedValue == entries[i].value,
                          ),
                        )
                      else
                        Positioned(
                          left: nodeCenterX(i) - 5,
                          top: row * _kSkipRowHeight + _kSkipRowHeight / 2 - 1,
                          child: Container(
                            width: 10,
                            height: 2,
                            color: AppColors.outline.withValues(alpha: 0.45),
                          ),
                        ),
                    _positionedBox(
                      centerX: nullCenterX,
                      row: row,
                      width: _kSkipNullWidth - 8,
                      child: _SkipNodeBox(
                        label: 'NULL',
                        width: _kSkipNullWidth - 8,
                        active: false,
                        visited: false,
                        muted: true,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _positionedBox({
    required double centerX,
    required int row,
    required double width,
    required Widget child,
  }) {
    return Positioned(
      left: centerX - width / 2,
      top: row * _kSkipRowHeight + (_kSkipRowHeight - _kSkipNodeHeight) / 2,
      width: width,
      height: _kSkipNodeHeight,
      child: child,
    );
  }
}

class _SkipNodeBox extends StatelessWidget {
  const _SkipNodeBox({
    required this.label,
    required this.width,
    required this.active,
    required this.visited,
    this.highlighted = false,
    this.muted = false,
  });

  final String label;
  final double width;
  final bool active;
  final bool visited;
  final bool highlighted;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final isPrimary = active || highlighted;
    final border = isPrimary
        ? AppColors.primary
        : visited
        ? AppColors.secondary
        : muted
        ? AppColors.outline
        : AppColors.tertiary;
    final fill = isPrimary
        ? AppColors.primary.withValues(alpha: 0.22)
        : visited
        ? AppColors.secondary.withValues(alpha: 0.16)
        : muted
        ? AppColors.surfaceHigh.withValues(alpha: 0.45)
        : AppColors.tertiary.withValues(alpha: 0.12);
    final textColor = isPrimary
        ? AppColors.primary
        : visited
        ? AppColors.secondary
        : muted
        ? AppColors.textSecondary
        : AppColors.textPrimary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      width: width,
      height: _kSkipNodeHeight,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: border, width: isPrimary ? 1.7 : 1.1),
      ),
      child: DemoText(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: textColor,
          fontFamily: muted ? 'monospace' : null,
          fontSize: muted ? 9 : 12,
          fontWeight: FontWeight.w700,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

class _SkipListLinksPainter extends CustomPainter {
  const _SkipListLinksPainter({
    required this.entries,
    required this.maxLevel,
    required this.activeLevel,
    required this.activeValue,
    required this.visited,
  });

  final List<SkipListEntry> entries;
  final int maxLevel;
  final int? activeLevel;
  final int? activeValue;
  final Set<int> visited;

  @override
  void paint(Canvas canvas, Size size) {
    for (var row = 0; row < maxLevel; row++) {
      final level = maxLevel - 1 - row;
      final y = row * _kSkipRowHeight + _kSkipRowHeight / 2;
      final present = <int>[-1];
      for (var i = 0; i < entries.length; i++) {
        if (entries[i].height > level) present.add(i);
      }
      for (var j = 0; j < present.length; j++) {
        final from = present[j];
        final to = j + 1 < present.length ? present[j + 1] : null;
        final fromX = from < 0
            ? _kSkipHeadWidth / 2
            : _kSkipHeadWidth + (from + 0.5) * _kSkipCellWidth;
        final toX = to == null
            ? _kSkipHeadWidth +
                  entries.length * _kSkipCellWidth +
                  _kSkipNullWidth / 2
            : _kSkipHeadWidth + (to + 0.5) * _kSkipCellWidth;
        final start = Offset(
          fromX + (from < 0 ? (_kSkipHeadWidth - 8) / 2 : _kSkipNodeWidth / 2),
          y,
        );
        final end = Offset(
          toX - (to == null ? (_kSkipNullWidth - 8) / 2 : _kSkipNodeWidth / 2),
          y,
        );
        if (end.dx <= start.dx + 2) continue;
        final activeEdge =
            activeLevel == level &&
            ((from < 0 && activeValue == null) ||
                (from >= 0 && entries[from].value == activeValue));
        final visitedEdge = from >= 0 && visited.contains(entries[from].value);
        final color = activeEdge
            ? AppColors.primary
            : visitedEdge
            ? AppColors.secondary
            : AppColors.outline;
        final alpha = activeEdge ? 0.95 : (visitedEdge ? 0.82 : 0.78);
        final paint = Paint()
          ..color = color.withValues(alpha: alpha)
          ..strokeWidth = activeEdge ? 2.2 : 1.4
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(start, Offset(end.dx - 5, y), paint);
        final head = Path()
          ..moveTo(end.dx, y)
          ..lineTo(end.dx - 6, y - 4)
          ..lineTo(end.dx - 6, y + 4)
          ..close();
        canvas.drawPath(head, Paint()..color = color.withValues(alpha: alpha));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SkipListLinksPainter oldDelegate) => true;
}
