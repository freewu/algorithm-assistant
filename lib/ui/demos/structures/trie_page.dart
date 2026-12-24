import 'dart:math';

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/demo_text.dart';

/// 不可变字典树节点（用于帧快照）。
class TrieNode {
  const TrieNode({
    this.terminal = false,
    this.children = const <String, TrieNode>{},
  });

  final bool terminal;
  final Map<String, TrieNode> children;

  int get nodeCount =>
      1 + children.values.fold(0, (sum, child) => sum + child.nodeCount);

  int get wordCount =>
      (terminal ? 1 : 0) +
      children.values.fold(0, (sum, child) => sum + child.wordCount);
}

/// 字典树演示的一帧快照。
class TrieFrame {
  const TrieFrame({
    required this.root,
    required this.path,
    required this.codeLine,
    required this.note,
    required this.visits,
    this.activePrefix,
    this.foundPrefix,
    this.insertedPrefix,
  });

  final TrieNode root;

  /// 本次操作经过的前缀节点（根为空字符串，不放入其中）。
  final Set<String> path;
  final int codeLine;
  final String note;
  final int visits;

  /// 当前所在的节点前缀（空字符串表示根节点）。
  final String? activePrefix;

  /// 找到的单词 / 前缀，或已存在的单词。
  final String? foundPrefix;

  /// 新插入的单词结尾。
  final String? insertedPrefix;
}

/// 字典树（Trie / 前缀树）演示：插入、查找、前缀查询与删除单词。
class TriePage extends StatefulWidget {
  const TriePage({super.key});

  @override
  State<TriePage> createState() => _TriePageState();
}

class _TriePageState extends State<TriePage> with AppAppearanceAware {
  static const _pseudo = <String>[
    'insert(word):',
    '  node = root',
    '  for ch in word:',
    '    if ch not in node.children:',
    '      node.children[ch] = Node()        // 创建缺失节点',
    '    node = node.children[ch]',
    '  if node.isEnd: return                  // 单词已存在',
    '  node.isEnd = true                      // 标记单词结尾',
    'search(word):',
    '  node = root',
    '  for ch in word:',
    '    if ch not in node.children: return false',
    '    node = node.children[ch]',
    '  return node.isEnd                      // 必须到达单词结尾',
    'startsWith(prefix):',
    '  node = root',
    '  for ch in prefix:',
    '    if ch not in node.children: return false',
    '    node = node.children[ch]',
    '  return true                             // 只需路径存在',
    'delete(word):',
    '  先按 search 定位到单词结尾节点',
    '  把 node.isEnd 置为 false',
    '  自底向上删除不再需要的节点            // 无子节点且非结尾',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('插入（单词）', 'O(L)'),
      ComplexityEntry('查找（单词）', 'O(L)'),
      ComplexityEntry('前缀查询', 'O(L)'),
      ComplexityEntry('删除（单词）', 'O(L)'),
      ComplexityEntry('空间', 'O(N·L)'),
    ],
    note: 'L 为单词长度，N 为单词数量。字典树按字符逐层存储，多个单词共享公共前缀，因此查找、插入、删除都只需沿着一条长度 L 的路径操作；空间上限是每个字符一个节点，即 O(N·L)，实际占用通常更小。',
  );

  static const _seedWords = <String>['cat', 'car', 'cart', 'dog', 'dot'];
  static const _sampleWords = <String>[
    'ant',
    'ape',
    'app',
    'bat',
    'bar',
    'bare',
    'cape',
    'card',
    'care',
    'code',
    'core',
    'cow',
    'doom',
    'door',
    'map',
    'mat',
    'node',
    'pan',
    'pat',
    'trie',
    'tree',
    'try',
  ];
  static const int _maxNodes = 40;

  final Random _random = Random();
  late final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _wordController = TextEditingController();

  late List<TrieFrame> _frames;
  late TrieNode _initialRoot;

  @override
  void initState() {
    super.initState();
    _wordController.text = 'care';
    _initialRoot = _buildTrie(_seedWords);
    _frames = <TrieFrame>[_initialFrame(_initialRoot)];
    _player.load(1);
  }

  @override
  void dispose() {
    _player.dispose();
    _wordController.dispose();
    super.dispose();
  }

  static TrieNode _buildTrie(List<String> words) {
    var root = const TrieNode();
    for (final word in words) {
      root = _insertInto(root, word, 0);
    }
    return root;
  }

  static TrieNode _insertInto(TrieNode node, String word, int index) {
    if (index == word.length) {
      if (node.terminal) return node;
      return TrieNode(terminal: true, children: node.children);
    }
    final ch = word[index];
    final child = node.children[ch] ?? const TrieNode();
    final updatedChild = _insertInto(child, word, index + 1);
    final children = Map<String, TrieNode>.of(node.children)
      ..[ch] = updatedChild;
    return TrieNode(terminal: node.terminal, children: children);
  }

  static TrieFrame _initialFrame(TrieNode root) => TrieFrame(
    root: root,
    path: const <String>{},
    codeLine: -1,
    note: '初始字典树包含单词 cat、car、cart、dog、dot：公共前缀共享同一条路径，例如 c → a 同时属于 cat、car、cart。',
    visits: 0,
  );

  void _message(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: DemoText(text)));
  }

  String? _readWord() {
    final word = _wordController.text.trim().toLowerCase();
    if (!RegExp(r'^[a-z]{1,8}$').hasMatch(word)) {
      _message('请输入由 1~8 个小写字母组成的单词');
      return null;
    }
    return word;
  }

  TrieNode? _nodeAt(TrieNode root, String prefix) {
    var node = root;
    for (var i = 0; i < prefix.length; i++) {
      final child = node.children[prefix[i]];
      if (child == null) return null;
      node = child;
    }
    return node;
  }

  TrieNode _replaceNode(TrieNode root, String prefix, TrieNode replacement) {
    if (prefix.isEmpty) return replacement;
    final ch = prefix[0];
    final child = root.children[ch];
    if (child == null) return root;
    final updatedChild = _replaceNode(child, prefix.substring(1), replacement);
    final children = Map<String, TrieNode>.of(root.children)
      ..[ch] = updatedChild;
    return TrieNode(terminal: root.terminal, children: children);
  }

  TrieNode _removePrefix(TrieNode root, String prefix) {
    if (prefix.isEmpty) return root;
    final ch = prefix[0];
    final child = root.children[ch];
    if (child == null) return root;
    if (prefix.length == 1) {
      final children = Map<String, TrieNode>.of(root.children)..remove(ch);
      return TrieNode(terminal: root.terminal, children: children);
    }
    final updatedChild = _removePrefix(child, prefix.substring(1));
    final children = Map<String, TrieNode>.of(root.children)
      ..[ch] = updatedChild;
    return TrieNode(terminal: root.terminal, children: children);
  }

  void _collectWords(TrieNode node, String prefix, List<String> out) {
    if (node.terminal) out.add(prefix);
    final keys = node.children.keys.toList()..sort();
    for (final ch in keys) {
      _collectWords(node.children[ch]!, '$prefix$ch', out);
    }
  }

  List<String> _wordsWithPrefix(TrieNode root, String prefix) {
    final node = _nodeAt(root, prefix);
    if (node == null) return const <String>[];
    final out = <String>[];
    _collectWords(node, prefix, out);
    return out;
  }

  void _appendFrames(List<TrieFrame> next) {
    if (next.isEmpty) return;
    final oldTotal = _frames.length;
    setState(() => _frames = <TrieFrame>[..._frames, ...next]);
    _player.appendFrom(oldTotal, _frames.length);
  }

  void _insertWord() {
    final word = _readWord();
    if (word == null) return;
    final currentRoot = _frames.last.root;
    var probe = currentRoot;
    var missing = 0;
    for (var i = 0; i < word.length; i++) {
      final child = probe.children[word[i]];
      if (child == null) {
        missing++;
        probe = const TrieNode();
      } else {
        probe = child;
      }
    }
    if (currentRoot.nodeCount + missing > _maxNodes) {
      _message('演示最多展示 $_maxNodes 个节点');
      return;
    }

    final frames = <TrieFrame>[];
    var root = currentRoot;
    var node = root;
    var prefix = '';
    final path = <String>{};
    var visits = 0;

    for (var i = 0; i < word.length; i++) {
      final ch = word[i];
      final nextPrefix = prefix + ch;
      final child = node.children[ch];
      visits++;
      if (child == null) {
        final newChild = const TrieNode();
        final updatedNode = TrieNode(
          terminal: node.terminal,
          children: <String, TrieNode>{...node.children, ch: newChild},
        );
        root = _replaceNode(root, prefix, updatedNode);
        node = newChild;
        path.add(nextPrefix);
        frames.add(
          TrieFrame(
            root: root,
            path: Set<String>.of(path),
            codeLine: 4,
            note:
                '字符 "$ch" 不存在于节点 "${prefix.isEmpty ? "root" : prefix}"：创建新节点，当前前缀 "$nextPrefix"。',
            visits: visits,
            activePrefix: nextPrefix,
            insertedPrefix: nextPrefix,
          ),
        );
      } else {
        node = child;
        path.add(nextPrefix);
        frames.add(
          TrieFrame(
            root: root,
            path: Set<String>.of(path),
            codeLine: 5,
            note: '字符 "$ch" 已存在：沿子节点移动到前缀 "$nextPrefix"。',
            visits: visits,
            activePrefix: nextPrefix,
          ),
        );
      }
      prefix = nextPrefix;
    }

    if (node.terminal) {
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 6,
          note: '单词 $word 已存在（isEnd = true），无需修改。',
          visits: visits,
          activePrefix: word,
          foundPrefix: word,
        ),
      );
    } else {
      root = _replaceNode(
        root,
        word,
        TrieNode(terminal: true, children: node.children),
      );
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 7,
          note: '把节点 "$word" 标记为单词结尾（isEnd = true），插入完成。',
          visits: visits,
          activePrefix: word,
          foundPrefix: word,
          insertedPrefix: word,
        ),
      );
    }
    _appendFrames(frames);
  }

  void _searchWord() {
    final word = _readWord();
    if (word == null) return;
    final root = _frames.last.root;
    final frames = <TrieFrame>[];
    var node = root;
    var prefix = '';
    final path = <String>{};
    var visits = 0;

    for (var i = 0; i < word.length; i++) {
      final ch = word[i];
      final nextPrefix = prefix + ch;
      visits++;
      final child = node.children[ch];
      if (child == null) {
        frames.add(
          TrieFrame(
            root: root,
            path: Set<String>.of(path),
            codeLine: 11,
            note: '在前缀 "$prefix" 下找不到字符 "$ch"：单词 $word 不存在。',
            visits: visits,
            activePrefix: prefix,
          ),
        );
        _appendFrames(frames);
        return;
      }
      node = child;
      prefix = nextPrefix;
      path.add(prefix);
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 12,
          note: '匹配字符 "$ch"：沿子节点移动到前缀 "$nextPrefix"。',
          visits: visits,
          activePrefix: nextPrefix,
        ),
      );
    }

    if (node.terminal) {
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 13,
          note: '到达单词结尾 "$word" 且 isEnd = true：查找成功。',
          visits: visits,
          activePrefix: word,
          foundPrefix: word,
        ),
      );
    } else {
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 13,
          note: '到达节点 "$word"，但 isEnd = false：它只是其他单词的前缀，不是完整单词。',
          visits: visits,
          activePrefix: word,
        ),
      );
    }
    _appendFrames(frames);
  }

  void _searchPrefix() {
    final prefixInput = _readWord();
    if (prefixInput == null) return;
    final root = _frames.last.root;
    final frames = <TrieFrame>[];
    var node = root;
    var prefix = '';
    final path = <String>{};
    var visits = 0;

    for (var i = 0; i < prefixInput.length; i++) {
      final ch = prefixInput[i];
      final nextPrefix = prefix + ch;
      visits++;
      final child = node.children[ch];
      if (child == null) {
        frames.add(
          TrieFrame(
            root: root,
            path: Set<String>.of(path),
            codeLine: 17,
            note: '在前缀 "$prefix" 下找不到字符 "$ch"：前缀 $prefixInput 不存在。',
            visits: visits,
            activePrefix: prefix,
          ),
        );
        _appendFrames(frames);
        return;
      }
      node = child;
      prefix = nextPrefix;
      path.add(prefix);
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 18,
          note: '匹配字符 "$ch"：沿子节点移动到前缀 "$nextPrefix"。',
          visits: visits,
          activePrefix: nextPrefix,
        ),
      );
    }

    final words = _wordsWithPrefix(root, prefixInput);
    frames.add(
      TrieFrame(
        root: root,
        path: Set<String>.of(path),
        codeLine: 19,
        note:
            '前缀 "$prefixInput" 存在，对应 ${words.length} 个单词：${words.join(', ')}。',
        visits: visits,
        activePrefix: prefixInput,
        foundPrefix: prefixInput,
      ),
    );
    _appendFrames(frames);
  }

  void _deleteWord() {
    final word = _readWord();
    if (word == null) return;
    final root = _frames.last.root;
    final frames = <TrieFrame>[];
    var node = root;
    var prefix = '';
    final path = <String>{};
    var visits = 0;

    for (var i = 0; i < word.length; i++) {
      final ch = word[i];
      final nextPrefix = prefix + ch;
      visits++;
      final child = node.children[ch];
      if (child == null) {
        frames.add(
          TrieFrame(
            root: root,
            path: Set<String>.of(path),
            codeLine: 21,
            note: '在前缀 "$prefix" 下找不到字符 "$ch"：单词 $word 不存在，无需删除。',
            visits: visits,
            activePrefix: prefix,
          ),
        );
        _appendFrames(frames);
        return;
      }
      node = child;
      prefix = nextPrefix;
      path.add(prefix);
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 21,
          note: '定位单词 $word：经过字符 "$ch"，到达前缀 "$nextPrefix"。',
          visits: visits,
          activePrefix: nextPrefix,
        ),
      );
    }

    if (!node.terminal) {
      frames.add(
        TrieFrame(
          root: root,
          path: Set<String>.of(path),
          codeLine: 21,
          note: '到达节点 "$word"，但 isEnd = false：该单词不存在，无需删除。',
          visits: visits,
          activePrefix: word,
        ),
      );
      _appendFrames(frames);
      return;
    }

    frames.add(
      TrieFrame(
        root: root,
        path: Set<String>.of(path),
        codeLine: 22,
        note: '找到单词 $word（isEnd = true），取消结尾标记。',
        visits: visits,
        activePrefix: word,
        foundPrefix: word,
      ),
    );

    var pruneRoot = _replaceNode(
      root,
      word,
      TrieNode(terminal: false, children: node.children),
    );
    frames.add(
      TrieFrame(
        root: pruneRoot,
        path: Set<String>.of(path),
        codeLine: 22,
        note: '把节点 "$word" 的 isEnd 置为 false。',
        visits: visits,
        activePrefix: word,
      ),
    );

    for (var length = word.length; length >= 1; length--) {
      final p = word.substring(0, length);
      final current = _nodeAt(pruneRoot, p);
      if (current == null) break;
      if (current.terminal || current.children.isNotEmpty) break;
      pruneRoot = _removePrefix(pruneRoot, p);
      final remainingPath = <String>{
        for (final item in path)
          if (item.length < length) item,
      };
      final parentPrefix = length == 1 ? '' : word.substring(0, length - 1);
      frames.add(
        TrieFrame(
          root: pruneRoot,
          path: remainingPath,
          codeLine: 23,
          note: '节点 "$p" 已无子节点且不是单词结尾：将它从父节点删除。',
          visits: visits,
          activePrefix: parentPrefix,
        ),
      );
    }

    frames.add(
      TrieFrame(
        root: pruneRoot,
        path: const <String>{},
        codeLine: 23,
        note: '单词 $word 删除完成：已取消 isEnd 标记，并自底向上清理不再被任何单词使用的节点。',
        visits: visits,
      ),
    );
    _appendFrames(frames);
  }

  void _randomInsert() {
    final root = _frames.last.root;
    final available = _sampleWords.where((word) {
      final node = _nodeAt(root, word);
      return node == null || !node.terminal;
    }).toList();
    if (available.isEmpty) {
      _message('示例词表已经全部插入');
      return;
    }
    _wordController.text = available[_random.nextInt(available.length)];
    _insertWord();
  }

  void _reset() {
    _wordController.text = 'care';
    setState(() => _frames = <TrieFrame>[_initialFrame(_initialRoot)]);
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
          title: S.content('demo.name.trie', '字典树（Trie）'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.text_fields_rounded,
              trailing: DemoText(
                'nodes = ${root.nodeCount} · words = ${root.wordCount}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _TrieView(frame: frame),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.warning, '当前节点'),
                      (AppColors.primary, '访问路径'),
                      (AppColors.tertiary, '找到 / 新增单词'),
                      (AppColors.violet, '单词结尾'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('节点数', '${root.nodeCount}'),
                      ('单词数', '${root.wordCount}'),
                      ('访问节点', '${frame.visits}'),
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
                        width: 150,
                        child: TextField(
                          controller: _wordController,
                          textInputAction: TextInputAction.done,
                          style: const TextStyle(fontSize: 13),
                          onSubmitted: (_) => _insertWord(),
                          decoration: InputDecoration(
                            labelText: S.demo('单词（a-z）'),
                            isDense: true,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '插入',
                        icon: Icons.add_rounded,
                        filled: true,
                        onPressed: _insertWord,
                      ),
                      DemoActionButton(
                        label: '查找',
                        icon: Icons.search_rounded,
                        onPressed: _searchWord,
                      ),
                      DemoActionButton(
                        label: '前缀',
                        icon: Icons.filter_alt_outlined,
                        onPressed: _searchPrefix,
                      ),
                      DemoActionButton(
                        label: '删除',
                        icon: Icons.delete_outline_rounded,
                        onPressed: _deleteWord,
                      ),
                      DemoActionButton(
                        label: '随机',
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
            PseudoCodeCard(lines: _pseudo, activeLine: frame.codeLine),
            const SizedBox(height: 12),
            const ComplexityCard(info: _complexity),
            const SizedBox(height: 12),
            AlgorithmIntroCard(
              title: S.aboutTitle(S.content('demo.name.trie', '字典树（Trie）')),
              text: '字典树（Trie，又称前缀树）把字符串按字符逐层存放在树中：根节点不代表字符，从根到某个节点的路径拼出该节点对应的前缀；节点上的 isEnd 标记表示是否存在以该前缀结尾的完整单词。多个单词共享公共前缀，因此插入、查找、前缀查询与删除都只需 O(L) 时间（L 为单词长度）；代价是空间换时间，最坏情况下每个字符都要一个节点。',
            ),
          ],
        );
      },
    );
  }
}

const double _kTrieNodeWidth = 40;
const double _kTrieNodeHeight = 30;
const double _kTrieLevelHeight = 62;
const double _kTrieSlotWidth = 54;

class _TrieView extends StatelessWidget {
  const _TrieView({required this.frame});

  final TrieFrame frame;

  int _leafCount(TrieNode node) {
    if (node.children.isEmpty) return 1;
    var total = 0;
    for (final child in node.children.values) {
      total += _leafCount(child);
    }
    return total;
  }

  int _maxDepth(TrieNode node) {
    var depth = 0;
    for (final child in node.children.values) {
      depth = max(depth, 1 + _maxDepth(child));
    }
    return depth;
  }

  List<MapEntry<String, TrieNode>> _sortedChildren(TrieNode node) {
    final entries = node.children.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return entries;
  }

  double _layout({
    required String prefix,
    required TrieNode node,
    required int depth,
    required double left,
    required double right,
    required Map<String, Offset> positions,
    required List<(Offset, Offset, String)> edges,
  }) {
    final y = 26 + depth * _kTrieLevelHeight;
    final children = _sortedChildren(node);
    if (children.isEmpty) {
      final x = (left + right) / 2;
      positions[prefix] = Offset(x, y);
      return x;
    }

    final totalLeaves = _leafCount(node);
    final usable = right - left;
    var cursor = left;
    double? firstX;
    var lastX = (left + right) / 2;
    for (final entry in children) {
      final childPrefix = prefix + entry.key;
      final share = usable * _leafCount(entry.value) / totalLeaves;
      final childX = _layout(
        prefix: childPrefix,
        node: entry.value,
        depth: depth + 1,
        left: cursor,
        right: cursor + share,
        positions: positions,
        edges: edges,
      );
      firstX ??= childX;
      lastX = childX;
      cursor += share;
    }
    final x = firstX == null ? (left + right) / 2 : (firstX + lastX) / 2;
    positions[prefix] = Offset(x, y);
    for (final entry in children) {
      edges.add((Offset(x, y), positions[prefix + entry.key]!, entry.key));
    }
    return x;
  }

  TrieNode _nodeAt(TrieNode root, String prefix) {
    var node = root;
    for (var i = 0; i < prefix.length; i++) {
      node = node.children[prefix[i]]!;
    }
    return node;
  }

  @override
  Widget build(BuildContext context) {
    final root = frame.root;
    final depth = _maxDepth(root);
    final leaves = _leafCount(root);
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
          final contentWidth = max(
            viewportWidth,
            leaves * _kTrieSlotWidth + 40,
          );
          final contentHeight = max(
            200.0,
            (depth + 1) * _kTrieLevelHeight + 36,
          );
          final positions = <String, Offset>{};
          final edges = <(Offset, Offset, String)>[];
          _layout(
            prefix: '',
            node: root,
            depth: 0,
            left: 20,
            right: contentWidth - 20,
            positions: positions,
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
                          painter: _TrieEdgePainter(edges: edges),
                        ),
                      ),
                      for (final entry in positions.entries)
                        Positioned(
                          left: entry.value.dx - _kTrieNodeWidth / 2,
                          top: entry.value.dy - _kTrieNodeHeight / 2,
                          width: _kTrieNodeWidth,
                          height: _kTrieNodeHeight,
                          child: _TrieNodeChip(
                            prefix: entry.key,
                            node: _nodeAt(root, entry.key),
                            frame: frame,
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

class _TrieEdgePainter extends CustomPainter {
  const _TrieEdgePainter({required this.edges});

  final List<(Offset, Offset, String)> edges;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = AppColors.outline
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    for (final (from, to, label) in edges) {
      final start = Offset(from.dx, from.dy + _kTrieNodeHeight / 2);
      final end = Offset(to.dx, to.dy - _kTrieNodeHeight / 2);
      canvas.drawLine(start, end, line);
      final mid = Offset.lerp(start, end, 0.5)!;
      final tp = TextPainter(
        text: TextSpan(
          text: S.demo(label),
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final rect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: mid,
          width: tp.width + 8,
          height: tp.height + 2,
        ),
        const Radius.circular(4),
      );
      canvas.drawRRect(
        rect,
        Paint()..color = AppColors.surface.withValues(alpha: 0.92),
      );
      canvas.drawRRect(
        rect,
        Paint()
          ..color = AppColors.outline.withValues(alpha: 0.7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.7,
      );
      tp.paint(canvas, mid - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant _TrieEdgePainter oldDelegate) => true;
}

class _TrieNodeChip extends StatelessWidget {
  const _TrieNodeChip({
    required this.prefix,
    required this.node,
    required this.frame,
  });

  final String prefix;
  final TrieNode node;
  final TrieFrame frame;

  @override
  Widget build(BuildContext context) {
    Color color;
    if (frame.foundPrefix == prefix || frame.insertedPrefix == prefix) {
      color = AppColors.tertiary;
    } else if (frame.activePrefix == prefix) {
      color = AppColors.warning;
    } else if (frame.path.contains(prefix)) {
      color = AppColors.primary;
    } else if (node.terminal) {
      color = AppColors.violet;
    } else if (prefix.isEmpty) {
      color = AppColors.secondary;
    } else {
      color = AppColors.outline;
    }
    final highlighted = color != AppColors.outline;
    final label = prefix.isEmpty ? 'root' : prefix.substring(prefix.length - 1);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: _kTrieNodeWidth,
          height: _kTrieNodeHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: highlighted
                ? color.withValues(alpha: 0.2)
                : AppColors.surfaceHigh,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: color.withValues(alpha: highlighted ? 0.95 : 0.75),
              width: highlighted ? 1.8 : 1.1,
            ),
            boxShadow: [
              if (highlighted)
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
            ],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: DemoText(
                label,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: prefix.isEmpty ? 9.5 : 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        if (node.terminal)
          Positioned(
            right: -2,
            top: -2,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.violet,
                border: Border.all(color: AppColors.surface, width: 1.4),
              ),
            ),
          ),
      ],
    );
  }
}
