import '../../l10n/app_language.dart';

/// 返回某编程语言的单行注释前缀。
String commentPrefixFor(String language) {
  return switch (language) {
    'python' || 'ruby' => '#',
    _ => '//',
  };
}

/// 为代码内联注入算法核心点注释。
///
/// 简体 / 繁体中文界面使用中文注释，其他语言界面使用英文注释；
/// 注释按编程语言自动采用 `//` 或 `#`，并插入到对应语句上方。
/// 当 [splitSummary] 为 true 时按模板摘要的分句拆分为多条短注释；
/// 否则按题解注解的“核心思路 / 关键步骤”拆分为多条注释。
String localizedCodeWithComments({
  required String code,
  required String programmingLanguage,
  required AppLanguage uiLanguage,
  required String commentZh,
  required String commentEn,
  bool splitSummary = false,
}) {
  final isChinese =
      uiLanguage == AppLanguage.zhHans || uiLanguage == AppLanguage.zhHant;
  final note = (isChinese ? commentZh : commentEn).trim();
  if (note.isEmpty) return code;

  final comments = splitSummary
      ? _parseTemplateComments(note, isChinese)
      : _parseAnnotationComments(note, isChinese);
  if (comments.isEmpty) return code;
  return _insertComments(code, programmingLanguage, comments);
}

(RegExp, RegExp) _rule(String step, String line) =>
    (RegExp(step, caseSensitive: false), RegExp(line, caseSensitive: false));

final List<(RegExp, RegExp)> _placementRules = [
  _rule(
    r'(初始化|创建|建立|新建|构造|\binit\w*|\binitial\w*|\bcreate\b|\bnew\b)',
    r'(=|\bnew\b|\bmake\b|:=|\bMap\b|\bHashMap\b|unordered_map|\bdict\b|\bset\b|\bvector\b|\bList\b|\barray\b|dummy|head|prev|cur)',
  ),
  _rule(
    r'(遍历|扫描|循环|迭代|\biterate\b|\btraverse\b|\bscan\b|\bloop\b|\beach\b|\bvisit\b|for each)',
    r'^\s*(for|while|foreach)\b|\.each\b|\.forEach\b|each_with_index',
  ),
  _rule(
    r'(计算|差值|\bdiff\w*|\bcomplement\b|\bcompute\w*|\bcalculate\w*|求和|累加|前缀)',
    r'(diff|complement|target\s*[-+]|[-+]\s*\w+|sum|mid|balance|count|score|prefix)',
  ),
  _rule(
    r'(判断|检查|若|如果|存在|查找|\bif\b|\bcheck\w*|\bexist\w*|\bfound\b|\bcontains\b|\blook\b|条件)',
    r'^\s*(if|elif|else if)\b|\bif\b|\bcase\b',
  ),
  _rule(
    r'(更新|记录|存储|存入|插入|加入|保存|标记|\bupdate\w*|\brecord\w*|\bstore\w*|\binsert\w*|\badd\w*|\bput\b|\bset\b|\bmark\w*|\bvisit\w*|\bsave\b)',
    r'(=|\+=|-=|\+\+|--|\.(put|set|insert|add|append|push|push_back|pushBack)\b|\[.*\]\s*=)',
  ),
  _rule(r'(交换|\bswap\b)', r'\bswap\b|\[\w+\].*=.*\['),
  _rule(
    r'(递归|回溯|\brecur\w*|\bbacktrack\w*|\bdfs\b)',
    r'\b(dfs|backtrack|recur|solve|helper|search)\s*\(|return\s+\w+\(',
  ),
  _rule(r'(返回|\breturn\b|结果|\bresult\b|\banswer\b)', r'^\s*return\b'),
  _rule(
    r'(最后|最终|遍历结束|扫描结束|结束时|\bfinally\b|at the end|\bverify\b|为空|\bis empty\b)',
    r'^\s*return\b',
  ),
  _rule(
    r'(移动|收缩|扩展|指针|\bleft\b|\bright\b|窗口|\bwindow\b|\bshrink\b|\bmove\b|\bpointer\b)',
    r'(left|right|slow|fast|\b[lr]\s*[+\-]=|\b[i]\s*[+\-]=|\b[j]\s*[+\-]=)',
  ),
  _rule(
    r'(提前结束|提前退出|优化|\bearly\b|\boptimi\w*|\bswapped\b)',
    r'(swapped|break|\bflag\b|\bearly\b)',
  ),
  _rule(r'(哨兵|\bsentinel\b|\bdummy\b)', r'(dummy|sentinel|Node\(0|Node\{\})'),
  _rule(
    r'(哈希表|哈希|散列|\bhash\w*|\bmap\w*|字典|\bdict\w*|\bdictionary\b)',
    r'(map|dict|HashMap|unordered_map|\bmp\b|seen|visited|cache\s*=|count)',
  ),
  _rule(r'(栈|\bstack\b)', r'(stack|push|pop)'),
  _rule(r'(队列|\bqueue\b)', r'(queue|enqueue|dequeue|offer|poll)'),
  _rule(r'(二分|折半|\bbinary\b|\bmid\b|中点)', r'(mid|binary|left.*right|lo.*hi)'),
  _rule(r'(排序|\bsort\w*)', r'(sort|sorted|order)'),
  _rule(
    r'(\bget\b|读取|查询)',
    r'(cache\[key\]|mp\[key\]|map\[key\]|\.get\(|getNode|node\.val|node->val)',
  ),
  _rule(
    r'(\bput\b|写入|更新值|新建节点|更新节点)',
    r'(node\.val\s*=|node->val\s*=|cache\[key\]\s*=|mp\[key\]\s*=|map\[key\]\s*=|Node\(key|Node\{key|new Node\(key)',
  ),
];

String _normalize(String text) => text.replaceAll(RegExp(r'\s+'), ' ').trim();

String _trimEnds(String text) => text
    .replaceAll(RegExp(r'^[\s，,。.;；:：\-]+'), '')
    .replaceAll(RegExp(r'[\s，,。.;；:：\-]+$'), '');

String _stripComplexity(String text, bool zh) {
  final markers = zh
      ? ['时间复杂度', '空间复杂度']
      : ['Time complexity', 'Space complexity'];
  var cut = text.length;
  final lower = text.toLowerCase();
  for (final marker in markers) {
    final index = zh
        ? text.indexOf(marker)
        : lower.indexOf(marker.toLowerCase());
    if (index >= 0 && index < cut) cut = index;
  }
  return text.substring(0, cut).trim();
}

String _stripCommentLabel(String text) {
  return text.replaceFirst(
    RegExp(
      r'^(核心思路[：:]|核心思路是|Core idea[:：]\s*|Core idea is\s+)',
      caseSensitive: false,
    ),
    '',
  );
}

List<String> _parseAnnotationComments(String text, bool zh) {
  final core = _cleanCore(text, zh);
  final steps = _splitSteps(text, zh);
  return [if (core.isNotEmpty) core, ...steps];
}

String _cleanCore(String text, bool zh) {
  var value = _stripComplexity(text.trim(), zh);
  value = _stripCommentLabel(value);
  final end = zh
      ? RegExp('。').firstMatch(value)
      : RegExp(r'\.\s+').firstMatch(value);
  if (end != null) value = value.substring(0, end.start);
  return _trimEnds(_normalize(value));
}

List<String> _splitSteps(String text, bool zh) {
  var value = _stripComplexity(text.trim(), zh);
  final markerPatterns = zh
      ? [r'关键步骤[：:]?', r'Key steps[:：]?']
      : [r'Key steps[:：]?', r'关键步骤[：:]?'];
  String? section;
  for (final pattern in markerPatterns) {
    final match = RegExp(pattern, caseSensitive: false).firstMatch(value);
    if (match != null) {
      section = value.substring(match.end);
      break;
    }
  }
  if (section == null) {
    final end = zh
        ? RegExp('。').firstMatch(value)
        : RegExp(r'\.\s+(?=[A-Z])').firstMatch(value);
    section = end == null ? '' : value.substring(end.end);
  }
  section = _trimEnds(_stripComplexity(section, zh));
  if (section.isEmpty) return [];

  final numberMatches = RegExp(r'(?:^|[\s；;。])(\d+)[.、]\s*')
      .allMatches(section)
      .toList();
  if (numberMatches.length >= 2) {
    final items = <String>[];
    for (var i = 0; i < numberMatches.length; i++) {
      final start = numberMatches[i].end;
      final end = i + 1 < numberMatches.length
          ? numberMatches[i + 1].start
          : section.length;
      final item = _trimEnds(_normalize(section.substring(start, end)));
      if (item.isNotEmpty) items.add(item);
    }
    if (items.length > 1) {
      final result = <String>[];
      for (final item in items) {
        result.addAll(_splitPiece(item, zh));
      }
      return result.take(5).toList();
    }
  }

  final pieces = <String>[];
  for (final chunk in section.split(RegExp(r'[；;]'))) {
    final trimmedChunk = _trimEnds(chunk);
    if (trimmedChunk.isEmpty) continue;
    final sentences = zh
        ? trimmedChunk.split('。')
        : trimmedChunk.split(RegExp(r'\.\s+(?=[A-Z])|\.\s*$'));
    for (final sentence in sentences) {
      final normalized = _normalize(sentence);
      if (normalized.isEmpty) continue;
      final cleaned = _trimEnds(normalized);
      if (cleaned.isNotEmpty) pieces.add(cleaned);
    }
  }
  if (pieces.isEmpty) {
    final cleaned = _trimEnds(_normalize(section));
    if (cleaned.isNotEmpty) pieces.add(cleaned);
  }
  final result = <String>[];
  for (final piece in pieces) {
    result.addAll(_splitPiece(piece, zh));
  }
  return result.take(5).toList();
}

List<String> _splitPiece(String piece, bool zh) {
  if (piece.length <= 110) return [piece];
  final sentences = zh
      ? piece.split('。')
      : piece.split(RegExp(r'\.\s+(?=[A-Z])|\.\s*$'));
  if (sentences.length > 1) {
    final chunks = <String>[];
    var buffer = '';
    for (final raw in sentences) {
      final sentence = _trimEnds(_normalize(raw));
      if (sentence.isEmpty) continue;
      final separator = zh ? '。' : '. ';
      final candidate = buffer.isEmpty
          ? sentence
          : '$buffer$separator$sentence';
      if (buffer.isNotEmpty && candidate.length > 110) {
        chunks.add(buffer);
        buffer = sentence;
      } else {
        buffer = candidate;
      }
    }
    if (buffer.isNotEmpty) chunks.add(buffer);
    final result = <String>[];
    for (final chunk in chunks) {
      final cleaned = _trimEnds(chunk);
      if (cleaned.isEmpty) continue;
      result.addAll(_splitLongComment(cleaned, zh));
    }
    return result;
  }
  return _splitLongComment(piece, zh);
}

List<String> _splitLongComment(String item, bool zh, {int limit = 110}) {
  if (item.length <= limit) return [item];
  final parts = <String>[];
  var depth = 0;
  var current = '';
  var i = 0;
  while (i < item.length) {
    final ch = item[i];
    if (ch == '（' || ch == '(') depth++;
    if (ch == '）' || ch == ')') depth = depth > 0 ? depth - 1 : 0;
    var separator = false;
    if (depth == 0) {
      if (zh && (ch == '，' || ch == ',')) {
        separator = true;
      } else if (!zh &&
          ch == ',' &&
          i + 1 < item.length &&
          item[i + 1] == ' ') {
        separator = true;
      }
    }
    if (separator) {
      if (current.trim().isNotEmpty) {
        parts.add(_trimEnds(current));
      }
      current = '';
      i += zh ? 1 : 2;
      continue;
    }
    current += ch;
    i++;
  }
  if (current.trim().isNotEmpty) parts.add(_trimEnds(current));
  if (parts.length <= 1) return [item];

  final merged = <String>[];
  var buffer = '';
  for (final part in parts) {
    if (part.isEmpty) continue;
    if (buffer.isNotEmpty && buffer.length < 12) {
      buffer += (zh ? '，' : ', ') + part;
    } else {
      if (buffer.isNotEmpty) merged.add(buffer);
      buffer = part;
    }
  }
  if (buffer.isNotEmpty) merged.add(buffer);
  if (merged.length > 2) {
    return [merged.first, merged.skip(1).join(zh ? '，' : ', ')];
  }
  return merged;
}

List<String> _parseTemplateComments(String text, bool zh) {
  var value = _normalize(text);
  value = _stripCommentLabel(value);
  value = _trimEnds(value);
  if (value.isEmpty) return [];
  final clauses = <String>[];
  for (final group in value.split(RegExp(r'[；;]'))) {
    if (group.trim().isEmpty) continue;
    clauses.addAll(
      group
          .split(RegExp(r'[，,]'))
          .map((part) => part.trim())
          .where((part) => part.isNotEmpty),
    );
  }
  final complexity = RegExp(
    r'^(平均|最坏|最好|时间|空间|复杂度|时间复杂度|空间复杂度|O\(|average|worst|best|time|space)',
    caseSensitive: false,
  );
  var kept = clauses
      .where((clause) => clause.isNotEmpty && !complexity.hasMatch(clause))
      .map(_trimEnds)
      .where((clause) => clause.isNotEmpty)
      .toList();
  if (kept.isEmpty) kept = [_trimEnds(value)];
  return kept.take(3).toList();
}

String _insertComments(String code, String language, List<String> comments) {
  var body = code.startsWith('\n') ? code.substring(1) : code;
  final lines = body.split('\n');
  final decl = _findDeclaration(lines, language);
  if (decl < 0) return code;

  var start = decl + 1;
  var end = lines.length;
  if (language == 'go') {
    end = lines.length;
  } else {
    final enclosing = _findEnclosingClassRange(lines, decl, language);
    if (enclosing != null) {
      start = decl + 1;
      end = enclosing.$2;
    } else {
      final range = _functionRange(lines, decl, language);
      start = range.$1;
      end = range.$2;
    }
  }
  if (end <= start) return code;

  final candidates = <int>[];
  for (var i = start; i < end; i++) {
    if (_isDeclarationLine(lines[i], language)) continue;
    if (_isCandidateLine(lines[i])) candidates.add(i);
  }
  if (candidates.isEmpty) return code;

  final inserts = <int, List<String>>{};
  final used = <int>{};
  final first = candidates.first;
  inserts.putIfAbsent(first, () => []).add(comments.first);
  var last = first - 1;

  var coreOnly = true;
  final finalPattern = RegExp(
    r'(最后|最终|遍历结束|扫描结束|结束时|\bfinally\b|at the end|\bverify\b|为空|\bis empty\b)',
    caseSensitive: false,
  );
  final returnLinePattern = RegExp(r'^\s*return\b');
  int lastReturnIndex = -1;
  for (final index in candidates) {
    if (returnLinePattern.hasMatch(lines[index])) lastReturnIndex = index;
  }
  for (var ci = 1; ci < comments.length; ci++) {
    final comment = comments[ci];
    var best = -1;
    var bestScore = 0;
    final finalBonus = finalPattern.hasMatch(comment) ? 3 : 0;
    for (final index in candidates) {
      if (used.contains(index)) continue;
      if (index == first && !coreOnly) continue;
      var score = 0;
      for (final rule in _placementRules) {
        if (rule.$1.hasMatch(comment) && rule.$2.hasMatch(lines[index])) {
          score++;
        }
      }
      if (finalBonus > 0 && returnLinePattern.hasMatch(lines[index])) {
        score += finalBonus;
        if (index == lastReturnIndex) score++;
      }
      if (score > bestScore) {
        best = index;
        bestScore = score;
      }
    }
    int? target;
    if (best >= 0) {
      target = best;
    } else {
      final threshold = last < first ? first : last;
      final after = candidates
          .where((index) => index > threshold && !used.contains(index))
          .toList();
      if (after.isNotEmpty) target = after.first;
    }
    if (target != null) {
      if (target == first) coreOnly = false;
      used.add(target);
      if (target > last) last = target;
      inserts.putIfAbsent(target, () => []).add(comment);
    }
    if (ci == 1) {
      coreOnly = false;
      used.add(first);
    }
  }

  final prefix = commentPrefixFor(language);
  final output = <String>[];
  for (var i = 0; i < lines.length; i++) {
    final injected = inserts[i];
    if (injected != null) {
      final indent = ' ' * _indentOf(lines[i]);
      for (final comment in injected) {
        for (final part in _wrapComment(comment)) {
          output.add('$indent$prefix $part');
        }
      }
    }
    output.add(lines[i]);
  }
  body = output.join('\n');
  return body;
}

int _indentOf(String line) {
  var i = 0;
  while (i < line.length && (line[i] == ' ' || line[i] == '\t')) {
    i++;
  }
  return i;
}

List<String> _wrapComment(String comment, {int width = 70}) {
  final chunks = <String>[];
  for (final segment in comment.split('\n')) {
    final trimmed = segment.trim();
    if (trimmed.isEmpty) continue;
    if (trimmed.length <= width) {
      chunks.add(trimmed);
      continue;
    }
    var current = '';
    final tokens = RegExp(r'[^，,。.;；：:、\s]+[，,。.;；：:、]?|\s+')
        .allMatches(trimmed);
    for (final tokenMatch in tokens) {
      final token = tokenMatch.group(0)!;
      if (current.length + token.length > width && current.trim().isNotEmpty) {
        chunks.add(current.trim());
        current = '';
      }
      current += token;
    }
    if (current.trim().isNotEmpty) chunks.add(current.trim());
  }
  return chunks.isEmpty ? [''] : chunks;
}

bool _isCandidateLine(String line) {
  final t = line.trim();
  if (t.isEmpty) return false;
  if (t.startsWith('//') ||
      t.startsWith('/*') ||
      t.startsWith('*') ||
      t.startsWith('*/') ||
      t.startsWith('#') ||
      t.startsWith('@') ||
      t.startsWith('<?php') ||
      t.startsWith('}')) {
    return false;
  }
  if (t == '{' ||
      t == '};' ||
      t == ');' ||
      t == ')' ||
      t == 'else {' ||
      t == 'try {' ||
      t == 'finally {') {
    return false;
  }
  if (RegExp(
    r'^(#include|#define|using\s+namespace|using\s+\w+\s*=|import\s|package\s|from\s)',
  ).hasMatch(t)) {
    return false;
  }
  if (RegExp(
    r'^(class|struct|interface|enum|impl|object|public\s+class|public\s+struct|data\s+class|type\s+\w+\s+struct)\b',
  ).hasMatch(t)) {
    return false;
  }
  if (RegExp(r'^(public|private|protected):$').hasMatch(t)) {
    return false;
  }
  return true;
}

bool _isDeclarationLine(String line, String language) {
  final t = line.trim();
  if (t.isEmpty) return false;
  if (language == 'python') {
    return RegExp(r'^(async\s+)?def\s+\w+').hasMatch(t);
  }
  if (language == 'ruby') return RegExp(r'^def\s+').hasMatch(t);
  if (language == 'javascript' || language == 'typescript') {
    return RegExp(r'^(export\s+)?(async\s+)?function\s+\w+').hasMatch(t) ||
        RegExp(r'^(var|let|const)\s+\w+\s*=\s*(async\s*)?(function|\()')
            .hasMatch(t);
  }
  if (language == 'php') {
    return RegExp(
      r'^(public\s+|private\s+|protected\s+)?(static\s+)?function\s+\w+',
    ).hasMatch(t);
  }
  if (language == 'go') {
    return RegExp(r'^func\s+(\([^)]*\)\s*)?\w+').hasMatch(t);
  }
  if (language == 'rust') {
    return RegExp(r'^(pub\s+)?(async\s+)?fn\s+\w+').hasMatch(t);
  }
  if (language == 'kotlin') {
    return RegExp(r'^(override\s+|private\s+|public\s+|internal\s+)?fun\s+\w+')
        .hasMatch(t);
  }
  if (language == 'swift') {
    return RegExp(r'^(public\s+|private\s+|static\s+)?func\s+\w+').hasMatch(t);
  }
  if (language == 'cpp' || language == 'java') {
    if (RegExp(r'^(if|for|while|switch|catch|else|return|new|delete)\b')
        .hasMatch(t)) {
      return false;
    }
    if (!(t.contains('(') && t.contains(')'))) return false;
    if (RegExp(
      r'^(class|struct|enum|interface|template|namespace|typedef|using)\b',
    ).hasMatch(t)) {
      return false;
    }
    if (t.endsWith(';') && !t.contains('{')) return false;
    return t.contains('{') || RegExp(r'\)\s*$').hasMatch(t);
  }
  return false;
}

int _findDeclaration(List<String> lines, String language) {
  final braceLang = language != 'python' && language != 'ruby';
  var depth = 0;
  var found = -1;
  var bestLevel = 1 << 30;
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    if (_isDeclarationLine(line, language)) {
      final level = braceLang ? depth : _indentOf(line);
      if (found < 0 || level < bestLevel) {
        found = i;
        bestLevel = level;
      }
    }
    if (braceLang) {
      final counts = _braceCounts(line);
      depth += counts.$1 - counts.$2;
    }
  }
  return found;
}

(int, int) _functionRange(List<String> lines, int decl, String language) {
  if (language == 'python' || language == 'ruby') {
    final baseIndent = _indentOf(lines[decl]);
    for (var i = decl + 1; i < lines.length; i++) {
      final trimmed = lines[i].trim();
      if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
      if (_indentOf(lines[i]) <= baseIndent) return (decl + 1, i);
    }
    return (decl + 1, lines.length);
  }
  var depth = 0;
  var started = false;
  for (var i = decl; i < lines.length; i++) {
    final counts = _braceCounts(lines[i]);
    if (!started && counts.$1 > 0) started = true;
    depth += counts.$1 - counts.$2;
    if (started && depth <= 0) return (decl + 1, i);
  }
  return (decl + 1, lines.length);
}

(int, int)? _findEnclosingClassRange(
  List<String> lines,
  int decl,
  String language,
) {
  final classPattern = RegExp(
    r'^(?:public\s+|private\s+|protected\s+|internal\s+|abstract\s+|final\s+|sealed\s+|data\s+|open\s+)*(class|struct|interface|enum|object|impl|trait)\b|^type\s+\w+\s+struct\b',
  );
  for (var i = decl - 1; i >= 0; i--) {
    if (!classPattern.hasMatch(lines[i].trim())) continue;
    final range = _blockRangeFromLine(lines, i, language);
    if (range != null && decl >= range.$1 && decl < range.$2) return range;
  }
  return null;
}

(int, int)? _blockRangeFromLine(
  List<String> lines,
  int startLine,
  String language,
) {
  if (language == 'python' || language == 'ruby') {
    final baseIndent = _indentOf(lines[startLine]);
    for (var i = startLine + 1; i < lines.length; i++) {
      final trimmed = lines[i].trim();
      if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
      if (_indentOf(lines[i]) <= baseIndent) return (startLine + 1, i);
    }
    return (startLine + 1, lines.length);
  }
  var depth = 0;
  var started = false;
  for (var i = startLine; i < lines.length; i++) {
    final counts = _braceCounts(lines[i]);
    if (!started && counts.$1 > 0) started = true;
    depth += counts.$1 - counts.$2;
    if (started && depth <= 0) {
      if (i == startLine) return null;
      return (startLine + 1, i);
    }
  }
  return (startLine + 1, lines.length);
}

(int, int) _braceCounts(String line) {
  var opens = 0;
  var closes = 0;
  String? quote;
  var i = 0;
  while (i < line.length) {
    final ch = line[i];
    if (quote != null) {
      if (ch == r'\') {
        i += 2;
        continue;
      }
      if (ch == quote) quote = null;
      i++;
      continue;
    }
    if (ch == "'" || ch == '"') {
      quote = ch;
      i++;
      continue;
    }
    if (ch == '/' && i + 1 < line.length && line[i + 1] == '/') break;
    if (ch == '{') opens++;
    if (ch == '}') closes++;
    i++;
  }
  return (opens, closes);
}
