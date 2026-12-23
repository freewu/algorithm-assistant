import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class _TrieNode {
  _TrieNode(this.id, this.label);

  final int id;
  final String label;
  final Map<String, _TrieNode> children = <String, _TrieNode>{};
  int? terminal;
}

class TrieNodeSnapshot {
  const TrieNodeSnapshot({
    required this.id,
    required this.label,
    required this.terminal,
    required this.active,
    required this.children,
  });

  final int id;
  final String label;
  final int? terminal;
  final bool active;
  final List<TrieNodeSnapshot> children;
}

class SuffixTreeFrame {
  const SuffixTreeFrame({
    required this.root,
    required this.nodeCount,
    required this.activeId,
    required this.currentSuffix,
    required this.charIndex,
    required this.codeLine,
    required this.note,
  });

  final TrieNodeSnapshot root;
  final int nodeCount;
  final int? activeId;
  final int? currentSuffix;
  final int? charIndex;
  final int codeLine;
  final String note;
}

/// 后缀树演示：以朴素后缀 Trie 的逐步插入展示构建过程。
class SuffixTreePage extends StatefulWidget {
  const SuffixTreePage({super.key});

  @override
  State<SuffixTreePage> createState() => _SuffixTreePageState();
}

class _SuffixTreePageState extends State<SuffixTreePage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    '// 朴素后缀 Trie 构建（后缀树的未压缩形式）',
    'root = new Node()',
    'for i in 0..n-1:',
    '  node = root;  suffix = s[i..]',
    '  for j in i..n-1:',
    '    if child(node, s[j]) 不存在:',
    '      child = new Node(s[j]); node.addChild(child)',
    '    node = child(node, s[j])',
    '  node.markTerminal(i)   // 标记后缀 s[i..] 的终点',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('朴素后缀 Trie 构建', 'O(n²) 节点 / 时间（最坏）'),
      ComplexityEntry('压缩后缀树（Ukkonen）', 'O(n)'),
      ComplexityEntry('空间', 'O(n) 后缀树；O(n²) 朴素 Trie'),
      ComplexityEntry('用途', '后缀查询、LCP、模式匹配、压缩索引'),
    ],
    note: '后缀树（Suffix Tree）是包含字符串所有后缀的紧凑 Trie。朴素后缀 Trie 直接逐字符插入所有后缀，节点数最坏可达 O(n²)；真正的后缀树把只有一个孩子的链压缩成一条边，并配合后缀链接可在 O(n) 时间内构建（如 Ukkonen 算法）。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _textController = TextEditingController(
    text: 'banana',
  );
  late String _text;
  late List<SuffixTreeFrame> _frames;

  @override
  void initState() {
    super.initState();
    _text = 'banana';
    _frames = _buildFrames(_text);
    _player.load(_frames.length);
  }

  @override
  void dispose() {
    _player.dispose();
    _textController.dispose();
    super.dispose();
  }

  List<SuffixTreeFrame> _buildFrames(String text) {
    var nextId = 0;
    final root = _TrieNode(nextId++, 'root');
    var nodeCount = 1;
    final frames = <SuffixTreeFrame>[];

    TrieNodeSnapshot snapshot(_TrieNode node, int? activeId) {
      return TrieNodeSnapshot(
        id: node.id,
        label: node.label,
        terminal: node.terminal,
        active: node.id == activeId,
        children: node.children.values
            .map((c) => snapshot(c, activeId))
            .toList(),
      );
    }

    void addFrame({
      required int? activeId,
      required int? suffix,
      required int? charIndex,
      required int codeLine,
      required String note,
    }) {
      frames.add(
        SuffixTreeFrame(
          root: snapshot(root, activeId),
          nodeCount: nodeCount,
          activeId: activeId,
          currentSuffix: suffix,
          charIndex: charIndex,
          codeLine: codeLine,
          note: note,
        ),
      );
    }

    addFrame(
      activeId: root.id,
      suffix: null,
      charIndex: null,
      codeLine: 1,
      note: '初始化根节点 root（不存储字符），准备依次插入字符串 "$text" 的全部 ${text.length} 个后缀。',
    );
    for (var i = 0; i < text.length; i++) {
      final suffix = text.substring(i);
      addFrame(
        activeId: root.id,
        suffix: i,
        charIndex: -1,
        codeLine: 3,
        note: '开始插入后缀 i=$i："$suffix"，从根节点出发。',
      );
      var node = root;
      for (var j = i; j < text.length; j++) {
        final ch = text[j];
        final parent = node;
        final existing = node.children[ch];
        if (existing == null) {
          final child = _TrieNode(nextId++, ch);
          parent.children[ch] = child;
          nodeCount++;
          node = child;
          addFrame(
            activeId: node.id,
            suffix: i,
            charIndex: j,
            codeLine: 7,
            note:
                '字符 "$ch"（后缀第 ${j - i + 1} 个字符）在节点 "${parent.label}" 下不存在，新建子节点 "$ch" 并移动过去；当前节点总数 $nodeCount。',
          );
        } else {
          node = existing;
          addFrame(
            activeId: node.id,
            suffix: i,
            charIndex: j,
            codeLine: 8,
            note: '字符 "$ch" 已存在对应子节点，沿既有的 "$ch" 边向下移动（后缀第 ${j - i + 1} 个字符）。',
          );
        }
      }
      node.terminal = i;
      addFrame(
        activeId: node.id,
        suffix: i,
        charIndex: text.length - 1,
        codeLine: 9,
        note: '后缀 i=$i "$suffix" 已全部插入，把当前节点标记为后缀终点 #$i。',
      );
    }
    frames.add(
      SuffixTreeFrame(
        root: snapshot(root, null),
        nodeCount: nodeCount,
        activeId: null,
        currentSuffix: null,
        charIndex: null,
        codeLine: 9,
        note:
            '全部后缀插入完成：共 $nodeCount 个节点。每个带 #i 角标的节点代表后缀 "$text"[i..] 的结束位置；从根到该节点的路径拼起来就是对应后缀。',
      ),
    );
    return frames;
  }

  LabTreeNode _toTree(TrieNodeSnapshot node) {
    return LabTreeNode(
      label: node.label,
      badge: node.terminal == null ? null : '#${node.terminal}',
      color: node.active
          ? AppColors.primary
          : node.terminal != null
          ? AppColors.tertiary
          : AppColors.secondary,
      highlighted: node.active,
      children: node.children.map(_toTree).toList(),
    );
  }

  void _applyText() {
    final next = _textController.text.trim();
    if (next.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: DemoText('请输入非空字符串')));
      return;
    }
    if (next.length > 7) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: DemoText('后缀树演示最多支持 7 个字符')));
      return;
    }
    setState(() {
      _text = next;
      _frames = _buildFrames(_text);
    });
    _player.load(_frames.length);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _player,
      builder: (context, _) {
        final index = _player.index.clamp(0, _frames.length - 1);
        final frame = _frames[index];
        final depth = _depth(frame.root);
        return DemoPageScaffold(
          title: S.content('demo.name.suffix-tree', '后缀树'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.account_tree_rounded,
              trailing: DemoText(
                '节点数 ${frame.nodeCount}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DemoText(
                    '字符串：$_text',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  LabTreeView(
                    root: _toTree(frame.root),
                    height: (depth + 1) * 52.0 + 40,
                    nodeWidth: 42,
                    levelHeight: 52,
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  LegendRow(
                    items: [
                      (AppColors.primary, '当前所在节点'),
                      (AppColors.tertiary, '后缀终点（#i）'),
                      (AppColors.secondary, '普通前缀节点'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('字符串长度', '${_text.length}'),
                      ('节点总数', '${frame.nodeCount}'),
                      (
                        '当前后缀',
                        frame.currentSuffix == null
                            ? '—'
                            : '#${frame.currentSuffix} : "${_text.substring(frame.currentSuffix!)}"',
                      ),
                      (
                        '当前字符位置',
                        frame.charIndex == null
                            ? '—'
                            : frame.charIndex! < 0
                            ? '起点'
                            : '${frame.charIndex}',
                      ),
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
                        width: 180,
                        child: TextField(
                          controller: _textController,
                          maxLength: 7,
                          decoration: InputDecoration(
                            labelText: S.demo('输入字符串（≤7 字符）'),
                            isDense: true,
                            counterText: '',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '构建后缀树',
                        icon: Icons.build_circle_outlined,
                        filled: true,
                        onPressed: _applyText,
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
              title: S.aboutTitle(S.content('demo.name.suffix-tree', '后缀树')),
              text: '后缀树（Suffix Tree）是包含一个字符串所有后缀的紧凑前缀树，可以在 O(m) 时间内回答长度为 m 的模式匹配，也是后缀数组、LCP、最长重复子串等算法的核心结构。本演示用未压缩的后缀 Trie 展示逐个插入后缀的直观过程。',
            ),
          ],
        );
      },
    );
  }

  int _depth(TrieNodeSnapshot node) {
    var d = 0;
    for (final child in node.children) {
      final cd = 1 + _depth(child);
      if (cd > d) d = cd;
    }
    return d;
  }
}
