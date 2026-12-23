import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/app_appearance.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

class SuffixArrayFrame {
  const SuffixArrayFrame({
    required this.sa,
    required this.rank,
    required this.k,
    required this.codeLine,
    required this.note,
  });

  final List<int> sa;
  final List<int> rank;
  final int k;
  final int codeLine;
  final String note;
}

/// 后缀数组（Suffix Array）演示：倍增加速的前缀排序。
class SuffixArrayPage extends StatefulWidget {
  const SuffixArrayPage({super.key});

  @override
  State<SuffixArrayPage> createState() => _SuffixArrayPageState();
}

class _SuffixArrayPageState extends State<SuffixArrayPage>
    with AppAppearanceAware {
  static const _pseudo = <String>[
    'sa = [0..n-1]; rank = 按首字符初始化的名次',
    'k = 1',
    'while k < n:',
    '  按二元组 (rank[i], rank[i+k]) 对 sa 排序',
    '  依据排序结果重新压缩分配 rank',
    '  if rank 全部不同: break',
    '  k = k * 2',
    'return sa      // 后缀数组',
  ];

  static const _complexity = ComplexityInfo(
    [
      ComplexityEntry('倍增 + 排序', 'O(n log² n)'),
      ComplexityEntry('倍增 + 基数排序', 'O(n log n)'),
      ComplexityEntry('空间', 'O(n)'),
      ComplexityEntry('用途', '后缀数组、LCP、字符串匹配与压缩'),
    ],
    note: '后缀数组 sa 保存字符串所有后缀按字典序排序后的起始下标。倍增算法每轮把排序键从长度 k 扩展到 2k：每个后缀的键是 (rank[i], rank[i+k])，排序后压缩成新名次，重复直到所有后缀名次互不相同。',
  );

  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  final TextEditingController _textController = TextEditingController(
    text: 'banana',
  );
  late String _text;
  late List<SuffixArrayFrame> _frames;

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

  List<SuffixArrayFrame> _buildFrames(String text) {
    final n = text.length;
    if (n <= 1) {
      return [
        SuffixArrayFrame(
          sa: List<int>.generate(n, (i) => i),
          rank: List<int>.filled(n, 0),
          k: 0,
          codeLine: 0,
          note: '字符串长度不足 2，后缀数组就是 [0]。',
        ),
      ];
    }
    final chars = List<int>.generate(n, (i) => text.codeUnitAt(i));
    final uniqueChars = chars.toSet().toList()..sort();
    var rank = List<int>.generate(n, (i) => uniqueChars.indexOf(chars[i]));
    var sa = List<int>.generate(n, (i) => i)
      ..sort((a, b) {
        final cmp = rank[a].compareTo(rank[b]);
        return cmp != 0 ? cmp : a.compareTo(b);
      });
    final frames = <SuffixArrayFrame>[
      SuffixArrayFrame(
        sa: List<int>.of(sa),
        rank: List<int>.of(rank),
        k: 0,
        codeLine: 0,
        note: '初始：按单个字符给出名次 rank，并按首字符排序后缀。sa = $sa，rank = $rank（后缀只比较首字符）。',
      ),
    ];
    var k = 1;
    while (k < n) {
      final prevRank = List<int>.of(rank);
      final indices = List<int>.generate(n, (i) => i);
      indices.sort((a, b) {
        final a1 = prevRank[a];
        final b1 = prevRank[b];
        if (a1 != b1) return a1.compareTo(b1);
        final a2 = a + k < n ? prevRank[a + k] : -1;
        final b2 = b + k < n ? prevRank[b + k] : -1;
        if (a2 != b2) return a2.compareTo(b2);
        return a.compareTo(b);
      });
      sa = indices;
      final nextRank = List<int>.filled(n, 0);
      for (var i = 1; i < n; i++) {
        final prev = sa[i - 1];
        final cur = sa[i];
        final prevPair = (
          prevRank[prev],
          prev + k < n ? prevRank[prev + k] : -1,
        );
        final curPair = (prevRank[cur], cur + k < n ? prevRank[cur + k] : -1);
        nextRank[cur] = nextRank[prev] + (prevPair == curPair ? 0 : 1);
      }
      rank = nextRank;
      frames.add(
        SuffixArrayFrame(
          sa: List<int>.of(sa),
          rank: List<int>.of(rank),
          k: k,
          codeLine: 4,
          note:
              '第 $k 轮倍增：用 (rank[i], rank[i+$k]) 排序并重新分配名次，当前 sa = $sa，rank = $rank。',
        ),
      );
      if (rank.reduce((a, b) => a > b ? a : b) >= n - 1) break;
      k *= 2;
    }
    frames.add(
      SuffixArrayFrame(
        sa: List<int>.of(sa),
        rank: List<int>.of(rank),
        k: k,
        codeLine: 7,
        note:
            '所有后缀名次互不相同，排序完成：sa = $sa，即按字典序排列的后缀起始下标为 ${sa.map((i) => '"${text.substring(i)}"').join(', ')}。',
      ),
    );
    return frames;
  }

  void _applyText() {
    final next = _textController.text.trim();
    if (next.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: DemoText('请输入非空字符串')));
      return;
    }
    if (next.length > 8) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: DemoText('演示最多支持 8 个字符')));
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
        return DemoPageScaffold(
          title: S.content('demo.name.suffix-array', '后缀数组'),
          children: [
            DemoCard(
              title: S.visualization,
              icon: Icons.sort_by_alpha_rounded,
              trailing: DemoText(
                'k = ${frame.k}',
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
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: LabDataStrip(
                      values: frame.sa.map((i) => _text.substring(i)).toList(),
                      labels: frame.sa.map((i) => '#$i').toList(),
                      cellWidth: 64,
                      cellHeight: 40,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DemoText(
                    'rank 数组（按原字符串下标）',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: LabDataStrip(
                      values: frame.rank.map((r) => '$r').toList(),
                      labels: List<String>.generate(_text.length, (i) => '$i'),
                      cellWidth: 44,
                      cellHeight: 36,
                    ),
                  ),
                  const SizedBox(height: 10),
                  DemoNoteBox(text: frame.note),
                  const SizedBox(height: 10),
                  StatWrap(
                    items: [
                      ('字符串', _text),
                      ('长度 n', '${_text.length}'),
                      ('当前倍增 k', '${frame.k}'),
                      ('不同名次数', '${frame.rank.toSet().length}'),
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
                          maxLength: 8,
                          decoration: InputDecoration(
                            labelText: S.demo('输入字符串（≤8 字符）'),
                            isDense: true,
                            counterText: '',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      DemoActionButton(
                        label: '构建后缀数组',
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
              title: S.aboutTitle(S.content('demo.name.suffix-array', '后缀数组')),
              text: '后缀数组（Suffix Array）把字符串所有后缀按字典序排序后，记录它们的起始下标。它是后缀树/后缀自动机的紧凑替代品，配合 LCP 数组可以高效完成模式匹配、最长公共子串、不同子串计数等任务。',
            ),
          ],
        );
      },
    );
  }
}
