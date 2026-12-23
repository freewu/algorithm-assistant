import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../l10n/app_strings.dart';
import '../../../state/settings_controller.dart';
import '../../../theme/app_theme.dart';
import '../core/step_player.dart';
import '../widgets/demo_kit.dart';
import '../widgets/frame_demo_view.dart';
import '../widgets/lab_widgets.dart';
import '../widgets/demo_text.dart';

enum StringExtraMode {
  longestCommonSubstring(
    'longest-common-substring',
    '最长公共子串',
    'Longest Common Substring',
    '二维 DP 找在两个字符串中都连续出现的最长子串',
  ),
  rabinKarp(
    'rabin-karp',
    'Rabin-Karp 字符串匹配',
    'Rabin-Karp String Matching',
    '滚动哈希快速筛选候选窗口，再验证字符',
  ),
  kmp(
    'kmp',
    'KMP 字符串匹配',
    'Knuth-Morris-Pratt String Matching',
    '利用前缀函数在失配时跳过已经匹配的前缀',
  );

  const StringExtraMode(this.id, this.label, this.english, this.tagline);

  final String id;
  final String label;
  final String english;
  final String tagline;
}

class StringStrip {
  const StringStrip({
    required this.title,
    required this.values,
    this.labels,
    this.active = const {},
    this.selected = const {},
    this.done = const {},
    this.danger = const {},
  });

  final String title;
  final List<String> values;
  final List<String>? labels;
  final Set<int> active;
  final Set<int> selected;
  final Set<int> done;
  final Set<int> danger;
}

class StringFrame {
  const StringFrame({
    required this.codeLine,
    required this.note,
    required this.result,
    this.strips = const [],
    this.matrix,
    this.rowHeaders,
    this.colHeaders,
    this.activeRow,
    this.activeCol,
    this.activeCell,
    this.selectedCells = const {},
    this.extra = const [],
  });

  final int codeLine;
  final String note;
  final String result;
  final List<StringStrip> strips;
  final List<List<String>>? matrix;
  final List<String>? rowHeaders;
  final List<String>? colHeaders;
  final int? activeRow;
  final int? activeCol;
  final int? activeCell;
  final Set<int> selectedCells;
  final List<(String, String)> extra;
}

/// 字符串算法：最长公共子串、Rabin-Karp、KMP。
class StringExtraPage extends StatefulWidget {
  const StringExtraPage({super.key, required this.initialMode});

  final StringExtraMode initialMode;

  @override
  State<StringExtraPage> createState() => _StringExtraPageState();
}

class _StringExtraPageState extends State<StringExtraPage> {
  final StepPlayer _player = StepPlayer(
    speed: currentSettings?.demoSpeed ?? 1.0,
  );
  late StringExtraMode _mode;
  late List<StringFrame> _frames;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
    _rebuild();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _rebuild() {
    _frames = _buildFrames(_mode);
    _player.load(_frames.length);
  }

  List<StringFrame> _buildFrames(StringExtraMode mode) {
    switch (mode) {
      case StringExtraMode.longestCommonSubstring:
        return _lcsubstrFrames();
      case StringExtraMode.rabinKarp:
        return _rabinKarpFrames();
      case StringExtraMode.kmp:
        return _kmpFrames();
    }
  }

  List<StringFrame> _lcsubstrFrames() {
    const a = 'ABABC';
    const b = 'BABCA';
    final n = a.length;
    final m = b.length;
    final dp = List<List<int>>.generate(
      n + 1,
      (_) => List<int>.filled(m + 1, 0),
    );
    final rowHeaders = <String>['', ...a.split('')];
    final colHeaders = <String>['', ...b.split('')];
    final frames = <StringFrame>[];
    var bestLen = 0;
    var bestAEnd = -1;
    var bestBEnd = -1;

    List<List<String>> matrix() => [
      for (var i = 0; i <= n; i++)
        [for (var j = 0; j <= m; j++) dp[i][j] == 0 ? '' : '${dp[i][j]}'],
    ];

    String substring() => bestLen == 0
        ? '（无）'
        : a.substring(bestAEnd - bestLen + 1, bestAEnd + 1);

    void add(
      int line,
      String note, {
      int? r,
      int? c,
      Set<int> selected = const {},
    }) {
      frames.add(
        StringFrame(
          codeLine: line,
          note: note,
          result: '最长公共子串长度 = $bestLen，内容 "${substring()}"',
          matrix: matrix(),
          rowHeaders: rowHeaders,
          colHeaders: colHeaders,
          activeRow: r,
          activeCol: c,
          activeCell: r == null || c == null ? null : r * (m + 1) + c,
          selectedCells: selected,
          extra: [('a', a), ('b', b), ('当前最优', substring())],
        ),
      );
    }

    frames.add(
      StringFrame(
        codeLine: 0,
        note: 'dp[i][j] 表示以 a[i-1] 和 b[j-1] 结尾的最长公共子串长度；与 LCS 不同，这里要求连续。',
        result: '最长公共子串长度 = 0',
        matrix: matrix(),
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        extra: [('a', a), ('b', b)],
      ),
    );

    for (var i = 1; i <= n; i++) {
      for (var j = 1; j <= m; j++) {
        if (a[i - 1] == b[j - 1]) {
          dp[i][j] = dp[i - 1][j - 1] + 1;
          if (dp[i][j] > bestLen) {
            bestLen = dp[i][j];
            bestAEnd = i - 1;
            bestBEnd = j - 1;
          }
          add(
            2,
            'a[${i - 1}] = b[${j - 1}] = "${a[i - 1]}"，dp[$i][$j] = dp[${i - 1}][${j - 1}] + 1 = ${dp[i][j]}。',
            r: i,
            c: j,
          );
        } else {
          dp[i][j] = 0;
          add(3, '字符不同，公共子串在这里断开，dp[$i][$j] = 0。', r: i, c: j);
        }
      }
    }
    frames.add(
      StringFrame(
        codeLine: 4,
        note: '所有状态计算完毕，表中最大值为 $bestLen，对应子串 "${substring()}"。',
        result: '最长公共子串 = "${substring()}"（长度 $bestLen）',
        matrix: matrix(),
        rowHeaders: rowHeaders,
        colHeaders: colHeaders,
        selectedCells: {
          for (var k = 1; k <= bestLen; k++)
            (bestAEnd - bestLen + k + 1) * (m + 1) +
                (bestBEnd - bestLen + k + 1),
        },
        extra: [('a', a), ('b', b), ('子串', substring())],
      ),
    );
    return frames;
  }

  List<StringFrame> _rabinKarpFrames() {
    const pattern = 'ABA';
    const text = 'ABABABA';
    const base = 10;
    const mod = 101;
    final pVals = [for (final ch in pattern.split('')) ch.codeUnitAt(0) - 64];
    final tVals = [for (final ch in text.split('')) ch.codeUnitAt(0) - 64];
    final m = pattern.length;
    var high = 1;
    for (var i = 0; i < m - 1; i++) {
      high = (high * base) % mod;
    }
    var pHash = 0;
    for (final v in pVals) {
      pHash = (pHash * base + v) % mod;
    }
    var tHash = 0;
    for (var i = 0; i < m && i < tVals.length; i++) {
      tHash = (tHash * base + tVals[i]) % mod;
    }
    final matches = <int>[];
    final frames = <StringFrame>[];

    StringStrip patternStrip({int? active}) => StringStrip(
      title: '模式串 pattern = "$pattern"',
      values: pattern.split(''),
      labels: List<String>.generate(m, (i) => '$i'),
      active: active == null ? const {} : {active},
      done: {for (var i = 0; i < m; i++) i},
    );

    StringStrip textStrip({int? start, List<int> active = const []}) =>
        StringStrip(
          title: '文本 text = "$text"',
          values: text.split(''),
          labels: List<String>.generate(text.length, (i) => '$i'),
          selected: start == null
              ? const {}
              : {for (var i = start; i < start + m && i < text.length; i++) i},
          active: active.toSet(),
          done: {for (var i = 0; i < math.max(0, start ?? 0); i++) i},
        );

    frames.add(
      StringFrame(
        codeLine: 0,
        note:
            '把字符映射为数字 1~26，使用多项式滚动哈希：hash = (c0·base^(m-1) + … + c_{m-1}) mod $mod。',
        result: 'patternHash = $pHash，windowHash = $tHash',
        strips: [patternStrip(), textStrip(start: 0)],
        extra: [('patternHash', '$pHash'), ('base / mod', '$base / $mod')],
      ),
    );

    for (var start = 0; start + m <= text.length; start++) {
      if (start > 0) {
        final out = tVals[start - 1];
        final incoming = tVals[start + m - 1];
        tHash =
            (((tHash - out * high) % mod + mod) % mod * base + incoming) % mod;
      }
      final hashEqual = tHash == pHash;
      final verified = <int>[];
      if (hashEqual) {
        var ok = true;
        for (var k = 0; k < m; k++) {
          if (text[start + k] != pattern[k]) {
            ok = false;
            break;
          }
          verified.add(start + k);
        }
        if (ok) matches.add(start);
        frames.add(
          StringFrame(
            codeLine: 2,
            note: ok
                ? '窗口 [$start, ${start + m - 1}] 的哈希等于模式串哈希，逐字符验证成功，匹配位置 $start。'
                : '窗口 [$start, ${start + m - 1}] 哈希碰撞，但逐字符验证失败，继续滑动。',
            result: '已找到匹配：${matches.isEmpty ? '无' : matches.join(', ')}',
            strips: [
              patternStrip(),
              textStrip(
                start: start,
                active: verified.isEmpty ? [start, start + m - 1] : verified,
              ),
            ],
            extra: [
              ('windowHash', '$tHash'),
              ('patternHash', '$pHash'),
              ('匹配位置', matches.isEmpty ? '无' : matches.join(', ')),
            ],
          ),
        );
      } else {
        frames.add(
          StringFrame(
            codeLine: 1,
            note:
                '窗口 [$start, ${start + m - 1}] 的哈希 $tHash ≠ 模式串哈希 $pHash，直接跳过，无需逐字符比较。',
            result: '已找到匹配：${matches.isEmpty ? '无' : matches.join(', ')}',
            strips: [
              patternStrip(),
              textStrip(start: start, active: [start, start + m - 1]),
            ],
            extra: [('windowHash', '$tHash'), ('patternHash', '$pHash')],
          ),
        );
      }
    }
    frames.add(
      StringFrame(
        codeLine: 3,
        note: '文本扫描结束，所有匹配位置为：${matches.isEmpty ? '无' : matches.join(', ')}。',
        result: '匹配次数 = ${matches.length}',
        strips: [patternStrip(), textStrip()],
        extra: [
          ('匹配位置', matches.isEmpty ? '无' : matches.join(', ')),
          ('模式串长度', '$m'),
        ],
      ),
    );
    return frames;
  }

  List<StringFrame> _kmpFrames() {
    const pattern = 'ABABC';
    const text = 'ABABABABC';
    final m = pattern.length;
    final n = text.length;
    final lps = List<int>.filled(m, 0);
    final frames = <StringFrame>[];

    StringStrip patternStrip({int? active, Set<int> selected = const {}}) =>
        StringStrip(
          title: '模式串 pattern = "$pattern"',
          values: pattern.split(''),
          labels: List<String>.generate(m, (i) => '$i'),
          active: active == null ? const {} : {active},
          selected: selected,
        );

    StringStrip lpsStrip({int? active}) => StringStrip(
      title: '前缀函数 lps / next 数组',
      values: [for (final v in lps) '$v'],
      labels: List<String>.generate(m, (i) => '$i'),
      active: active == null ? const {} : {active},
      selected: {
        for (var i = 0; i < m; i++)
          if (lps[i] > 0) i,
      },
    );

    StringStrip textStrip({int? active, Set<int> selected = const {}}) =>
        StringStrip(
          title: '文本 text = "$text"',
          values: text.split(''),
          labels: List<String>.generate(n, (i) => '$i'),
          active: active == null ? const {} : {active},
          selected: selected,
        );

    StringStrip matchedStrip(int len) => StringStrip(
      title: '当前已匹配长度 j = $len',
      values: [for (var i = 0; i < m; i++) i < len ? pattern[i] : '·'],
      labels: List<String>.generate(m, (i) => '$i'),
      selected: {for (var i = 0; i < len; i++) i},
    );

    frames.add(
      StringFrame(
        codeLine: 0,
        note: 'KMP 先对模式串计算前缀函数 lps：lps[i] 是 pattern[0..i] 的最长相等前后缀长度。',
        result: '计算 lps 数组',
        strips: [patternStrip(), lpsStrip()],
      ),
    );

    var j = 0;
    for (var i = 1; i < m; i++) {
      while (j > 0 && pattern[i] != pattern[j]) {
        j = lps[j - 1];
        frames.add(
          StringFrame(
            codeLine: 1,
            note:
                'pattern[$i] = "${pattern[i]}" 与 pattern[$j] = "${pattern[j]}" 不相等，j 回退到 lps[$j] = $j。',
            result: 'lps[$i] = $j',
            strips: [
              patternStrip(
                active: i,
                selected: {for (var k = 0; k < j; k++) k},
              ),
              lpsStrip(active: i),
            ],
          ),
        );
      }
      if (pattern[i] == pattern[j]) j++;
      lps[i] = j;
      frames.add(
        StringFrame(
          codeLine: 2,
          note:
              'pattern[$i] = "${pattern[i]}"${j > 0 ? ' 与 pattern[${j - 1}] 匹配，前缀长度增加为 $j' : ' 无法延长公共前后缀，lps[$i] = 0'}。',
          result: 'lps[$i] = $j',
          strips: [
            patternStrip(active: i, selected: {for (var k = 0; k < j; k++) k}),
            lpsStrip(active: i),
          ],
          extra: [('lps', lps.take(m).join(', '))],
        ),
      );
    }

    final matches = <int>[];
    j = 0;
    frames.add(
      StringFrame(
        codeLine: 3,
        note: 'lps 计算完成：${lps.join(', ')}。开始在文本上线性扫描。',
        result: 'lps = ${lps.join(', ')}',
        strips: [patternStrip(), lpsStrip(), textStrip()],
      ),
    );
    for (var i = 0; i < n; i++) {
      while (j > 0 && text[i] != pattern[j]) {
        j = lps[j - 1];
        frames.add(
          StringFrame(
            codeLine: 4,
            note:
                'text[$i] = "${text[i]}" 与 pattern[$j] 不相等，利用 lps 把 j 回退到 $j，不移动 i。',
            result: '当前已匹配 $j 个字符',
            strips: [
              patternStrip(
                active: j,
                selected: {for (var k = 0; k < j; k++) k},
              ),
              textStrip(active: i),
              matchedStrip(j),
            ],
          ),
        );
      }
      if (text[i] == pattern[j]) {
        j++;
        frames.add(
          StringFrame(
            codeLine: 5,
            note: 'text[$i] = "${text[i]}" 与 pattern[${j - 1}] 相等，已匹配长度变为 $j。',
            result: '当前已匹配 $j 个字符',
            strips: [
              patternStrip(
                active: j - 1,
                selected: {for (var k = 0; k < j; k++) k},
              ),
              textStrip(active: i),
              matchedStrip(j),
            ],
          ),
        );
      } else {
        frames.add(
          StringFrame(
            codeLine: 4,
            note: 'text[$i] = "${text[i]}" 与 pattern[$j] 不相等且 j = 0，i 继续向前移动。',
            result: '当前已匹配 0 个字符',
            strips: [
              patternStrip(),
              textStrip(active: i),
            ],
          ),
        );
      }
      if (j == m) {
        matches.add(i - m + 1);
        frames.add(
          StringFrame(
            codeLine: 6,
            note:
                '完整匹配模式串！匹配起点为 ${i - m + 1}，之后令 j = lps[${m - 1}] = ${lps[m - 1]} 继续搜索。',
            result: '匹配位置：${matches.join(', ')}',
            strips: [
              patternStrip(),
              textStrip(
                active: i,
                selected: {for (var k = i - m + 1; k <= i; k++) k},
              ),
              matchedStrip(m),
            ],
            extra: [('匹配位置', matches.join(', '))],
          ),
        );
        j = lps[j - 1];
      }
    }
    frames.add(
      StringFrame(
        codeLine: 7,
        note: '文本扫描完成，所有匹配起始位置为：${matches.isEmpty ? '无' : matches.join(', ')}。',
        result: '匹配次数 = ${matches.length}',
        strips: [patternStrip(), lpsStrip(), textStrip()],
        extra: [
          ('匹配位置', matches.isEmpty ? '无' : matches.join(', ')),
          ('lps', lps.join(', ')),
        ],
      ),
    );
    return frames;
  }

  List<String> get _pseudo {
    switch (_mode) {
      case StringExtraMode.longestCommonSubstring:
        return const [
          '初始化 dp[0][*] = dp[*][0] = 0',
          'for i = 1..n, j = 1..m:',
          '  if a[i-1] == b[j-1]:',
          '    dp[i][j] = dp[i-1][j-1] + 1',
          '  else dp[i][j] = 0',
          '返回矩阵中的最大值',
        ];
      case StringExtraMode.rabinKarp:
        return const [
          '计算 pattern 哈希与第一个窗口哈希',
          'for 每个窗口起点 s:',
          '  若 hash == patternHash: 逐字符验证',
          '  滑动窗口，用滚动公式更新哈希',
          '返回所有匹配位置',
        ];
      case StringExtraMode.kmp:
        return const [
          'lps[0] = 0; j = 0',
          'for i = 1..m-1:',
          '  while j>0 且 pattern[i] != pattern[j]: j = lps[j-1]',
          '  if pattern[i] == pattern[j]: j++',
          '  lps[i] = j',
          '扫描文本：失配时 j = lps[j-1]，匹配则 j++',
          '若 j == m: 记录匹配，j = lps[j-1]',
        ];
    }
  }

  ComplexityInfo get _complexity {
    switch (_mode) {
      case StringExtraMode.longestCommonSubstring:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n·m)'),
          ComplexityEntry('空间', 'O(n·m)'),
        ], note: '可以用滚动一维数组压缩空间；后缀自动机可在 O(n+m) 时间内求最长公共子串。');
      case StringExtraMode.rabinKarp:
        return const ComplexityInfo([
          ComplexityEntry('平均时间', 'O(n + m)'),
          ComplexityEntry('最坏时间', 'O(n·m)'),
          ComplexityEntry('空间', 'O(1)'),
        ], note: '滚动哈希让窗口滑动只需 O(1) 更新；哈希冲突时退化为逐字符验证。');
      case StringExtraMode.kmp:
        return const ComplexityInfo([
          ComplexityEntry('时间', 'O(n + m)'),
          ComplexityEntry('空间', 'O(m)'),
        ], note: '前缀函数保证扫描文本时 i 不回溯，每个字符最多被常数次比较。');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FrameDemoView<StringFrame>(
      title: S.content('demo.name.${_mode.id}', _mode.label),
      player: _player,
      frames: _frames,
      pseudo: _pseudo,
      complexity: _complexity,
      activeLine: (frame) => frame.codeLine,
      onRandom: () {
        setState(() {
          _frames = _buildFrames(_mode);
          _player.load(_frames.length);
        });
      },
      header: LabChoiceBar<StringExtraMode>(
        label: '算法',
        value: _mode,
        options: [
          for (final mode in StringExtraMode.values) (mode, mode.label),
        ],
        onChanged: (mode) {
          if (mode == _mode) return;
          setState(() {
            _mode = mode;
            _rebuild();
          });
        },
      ),
      legend: [
        (AppColors.primary, '当前比较'),
        (AppColors.orange, '匹配窗口'),
        (AppColors.tertiary, '已完成'),
      ],
      visualization: (context, frame, index) {
        return DemoCard(
          title: S.visualization,
          icon: Icons.text_fields_rounded,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (frame.matrix != null) _StringMatrix(frame: frame),
              for (final strip in frame.strips) ...[
                if (strip.title.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  DemoText(
                    strip.title,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                LabDataStrip(
                  values: strip.values,
                  labels: strip.labels,
                  active: strip.active,
                  selected: strip.selected,
                  done: strip.done,
                  danger: strip.danger,
                  cellWidth: 38,
                  cellHeight: 36,
                ),
              ],
              const SizedBox(height: 8),
              DemoNoteBox(text: frame.note),
              const SizedBox(height: 8),
              StatWrap(items: [('结果', frame.result), ...frame.extra]),
            ],
          ),
        );
      },
    );
  }
}

class _StringMatrix extends StatelessWidget {
  const _StringMatrix({required this.frame});

  final StringFrame frame;

  @override
  Widget build(BuildContext context) {
    final matrix = frame.matrix!;
    final cols = matrix.isEmpty ? 0 : matrix.first.length;
    final rowHeaders = frame.rowHeaders ?? const <String>[];
    final colHeaders = frame.colHeaders ?? const <String>[];
    final n = matrix.length;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(width: 28),
              for (var c = 0; c < cols; c++)
                SizedBox(
                  width: 34,
                  child: DemoText(
                    c < colHeaders.length ? colHeaders[c] : '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          for (var r = 0; r < n; r++)
            Row(
              children: [
                SizedBox(
                  width: 28,
                  child: DemoText(
                    r < rowHeaders.length ? rowHeaders[r] : '',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                for (var c = 0; c < cols; c++)
                  Builder(
                    builder: (context) {
                      final idx = r * cols + c;
                      final isCell = frame.activeCell == idx;
                      final isRow = frame.activeRow == r;
                      final isCol = frame.activeCol == c;
                      final isSelected = frame.selectedCells.contains(idx);
                      final bg = isCell
                          ? AppColors.primary.withValues(alpha: 0.24)
                          : isSelected
                          ? AppColors.tertiary.withValues(alpha: 0.18)
                          : isRow || isCol
                          ? AppColors.orange.withValues(alpha: 0.1)
                          : AppColors.surfaceHigh.withValues(alpha: 0.45);
                      return Container(
                        width: 32,
                        height: 28,
                        margin: const EdgeInsets.all(1),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: isCell
                                ? AppColors.primary
                                : AppColors.outline.withValues(alpha: 0.65),
                            width: isCell ? 1.5 : 0.8,
                          ),
                        ),
                        child: DemoText(
                          matrix[r][c],
                          style: TextStyle(
                            color: isCell
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
