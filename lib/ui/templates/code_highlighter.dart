import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

/// 代码词法单元类型，决定高亮配色。
enum CodeTokenKind {
  plain,
  keyword,
  type,
  string,
  number,
  comment,
  function,
  preprocessor,
}

/// 一段带类型的代码文本。
@immutable
class CodeToken {
  const CodeToken(this.text, this.kind);

  final String text;
  final CodeTokenKind kind;
}

const Set<String> _commonTypes = <String>{
  'bool',
  'boolean',
  'byte',
  'char',
  'double',
  'float',
  'int',
  'long',
  'short',
  'signed',
  'unsigned',
  'void',
  'String',
  'Object',
  'Integer',
  'Double',
  'Boolean',
  'Character',
  'List',
  'Map',
  'Set',
  'Array',
  'ArrayDeque',
  'Deque',
  'Queue',
  'PriorityQueue',
  'vector',
  'deque',
  'queue',
  'priority_queue',
  'pair',
  'map',
  'set',
  'unordered_map',
  'std',
  'string',
  'size_t',
  'auto',
  'var',
  'number',
  'array',
  'len',
};

const Set<String> _cppKeywords = <String>{
  'alignas',
  'alignof',
  'and',
  'and_eq',
  'asm',
  'break',
  'case',
  'catch',
  'class',
  'compl',
  'concept',
  'const',
  'consteval',
  'constexpr',
  'constinit',
  'const_cast',
  'continue',
  'co_await',
  'co_return',
  'co_yield',
  'decltype',
  'default',
  'delete',
  'do',
  'dynamic_cast',
  'else',
  'enum',
  'explicit',
  'export',
  'extern',
  'false',
  'final',
  'for',
  'friend',
  'goto',
  'if',
  'inline',
  'mutable',
  'namespace',
  'new',
  'noexcept',
  'not',
  'not_eq',
  'nullptr',
  'operator',
  'or',
  'or_eq',
  'override',
  'private',
  'protected',
  'public',
  'register',
  'reinterpret_cast',
  'requires',
  'return',
  'sizeof',
  'static',
  'static_assert',
  'static_cast',
  'struct',
  'switch',
  'template',
  'this',
  'thread_local',
  'throw',
  'true',
  'try',
  'typedef',
  'typeid',
  'typename',
  'union',
  'using',
  'virtual',
  'volatile',
  'while',
  'xor',
  'xor_eq',
  'include',
  'define',
  'ifdef',
  'ifndef',
  'endif',
  'pragma',
};

const Set<String> _javaKeywords = <String>{
  'abstract',
  'assert',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'default',
  'do',
  'else',
  'enum',
  'extends',
  'false',
  'final',
  'finally',
  'for',
  'goto',
  'if',
  'implements',
  'import',
  'instanceof',
  'interface',
  'native',
  'new',
  'null',
  'package',
  'private',
  'protected',
  'public',
  'record',
  'return',
  'static',
  'strictfp',
  'super',
  'switch',
  'synchronized',
  'this',
  'throw',
  'throws',
  'transient',
  'true',
  'try',
  'var',
  'volatile',
  'while',
  'yield',
  'sealed',
  'permits',
  'non-sealed',
};

const Set<String> _pythonKeywords = <String>{
  'and',
  'as',
  'assert',
  'async',
  'await',
  'break',
  'class',
  'continue',
  'def',
  'del',
  'elif',
  'else',
  'except',
  'False',
  'finally',
  'for',
  'from',
  'global',
  'if',
  'import',
  'in',
  'is',
  'lambda',
  'None',
  'nonlocal',
  'not',
  'or',
  'pass',
  'raise',
  'return',
  'True',
  'try',
  'while',
  'with',
  'yield',
  'match',
  'case',
  'self',
};

const Set<String> _jsKeywords = <String>{
  'as',
  'async',
  'await',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'debugger',
  'default',
  'delete',
  'do',
  'else',
  'export',
  'extends',
  'false',
  'finally',
  'for',
  'from',
  'function',
  'get',
  'if',
  'import',
  'in',
  'instanceof',
  'let',
  'new',
  'null',
  'of',
  'return',
  'set',
  'static',
  'super',
  'switch',
  'this',
  'throw',
  'true',
  'try',
  'typeof',
  'undefined',
  'var',
  'void',
  'while',
  'with',
  'yield',
};

const Set<String> _tsKeywords = <String>{
  'abstract',
  'any',
  'as',
  'async',
  'await',
  'boolean',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'debugger',
  'declare',
  'default',
  'delete',
  'do',
  'else',
  'enum',
  'export',
  'extends',
  'false',
  'finally',
  'for',
  'from',
  'function',
  'get',
  'if',
  'implements',
  'import',
  'in',
  'infer',
  'instanceof',
  'interface',
  'is',
  'keyof',
  'let',
  'namespace',
  'never',
  'new',
  'null',
  'number',
  'object',
  'of',
  'private',
  'protected',
  'public',
  'readonly',
  'return',
  'set',
  'static',
  'string',
  'super',
  'switch',
  'symbol',
  'this',
  'throw',
  'true',
  'try',
  'type',
  'typeof',
  'undefined',
  'unknown',
  'var',
  'void',
  'while',
  'with',
  'yield',
};

const Set<String> _goKeywords = <String>{
  'break',
  'case',
  'chan',
  'const',
  'continue',
  'default',
  'defer',
  'else',
  'fallthrough',
  'for',
  'func',
  'go',
  'goto',
  'if',
  'import',
  'interface',
  'map',
  'package',
  'range',
  'return',
  'select',
  'struct',
  'switch',
  'type',
  'var',
};

const Set<String> _phpKeywords = <String>{
  'array',
  'as',
  'bool',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'default',
  'do',
  'echo',
  'else',
  'elseif',
  'false',
  'float',
  'for',
  'foreach',
  'function',
  'global',
  'if',
  'include',
  'int',
  'isset',
  'namespace',
  'new',
  'null',
  'private',
  'protected',
  'public',
  'require',
  'return',
  'static',
  'string',
  'switch',
  'throw',
  'true',
  'try',
  'unset',
  'use',
  'void',
  'while',
};

const Set<String> _rubyKeywords = <String>{
  'and',
  'attr_accessor',
  'begin',
  'break',
  'case',
  'class',
  'def',
  'do',
  'else',
  'elsif',
  'end',
  'ensure',
  'false',
  'for',
  'if',
  'in',
  'lambda',
  'module',
  'next',
  'nil',
  'not',
  'or',
  'proc',
  'raise',
  'rescue',
  'return',
  'self',
  'super',
  'then',
  'true',
  'unless',
  'until',
  'when',
  'while',
  'yield',
};

const Set<String> _rustKeywords = <String>{
  'as',
  'async',
  'await',
  'break',
  'const',
  'continue',
  'crate',
  'dyn',
  'else',
  'enum',
  'extern',
  'false',
  'fn',
  'for',
  'if',
  'impl',
  'in',
  'let',
  'loop',
  'match',
  'mod',
  'move',
  'mut',
  'pub',
  'ref',
  'return',
  'self',
  'Self',
  'static',
  'struct',
  'super',
  'trait',
  'true',
  'type',
  'unsafe',
  'use',
  'where',
  'while',
};

const Set<String> _kotlinKeywords = <String>{
  'as',
  'break',
  'by',
  'catch',
  'class',
  'companion',
  'const',
  'constructor',
  'continue',
  'data',
  'do',
  'else',
  'enum',
  'false',
  'finally',
  'for',
  'fun',
  'if',
  'import',
  'in',
  'init',
  'interface',
  'internal',
  'is',
  'lateinit',
  'null',
  'object',
  'open',
  'override',
  'package',
  'private',
  'protected',
  'public',
  'return',
  'sealed',
  'super',
  'suspend',
  'this',
  'throw',
  'true',
  'try',
  'val',
  'var',
  'when',
  'where',
  'while',
};

const Set<String> _swiftKeywords = <String>{
  'as',
  'associatedtype',
  'async',
  'await',
  'break',
  'case',
  'catch',
  'class',
  'continue',
  'default',
  'defer',
  'deinit',
  'do',
  'else',
  'enum',
  'extension',
  'fallthrough',
  'false',
  'fileprivate',
  'final',
  'for',
  'func',
  'guard',
  'if',
  'import',
  'in',
  'init',
  'inout',
  'internal',
  'is',
  'let',
  'mutating',
  'nil',
  'open',
  'override',
  'private',
  'protocol',
  'public',
  'repeat',
  'return',
  'self',
  'Self',
  'some',
  'static',
  'struct',
  'super',
  'switch',
  'throw',
  'throws',
  'true',
  'try',
  'typealias',
  'var',
  'where',
  'while',
};

const Set<String> _pseudoKeywords = <String>{
  'if',
  'then',
  'else',
  'elif',
  'end',
  'for',
  'each',
  'in',
  'while',
  'do',
  'repeat',
  'until',
  'return',
  'function',
  'procedure',
  'call',
  'swap',
  'push',
  'pop',
  'enqueue',
  'dequeue',
  'traverse',
  'visit',
  'break',
  'continue',
  'true',
  'false',
  'null',
  'new',
  'and',
  'or',
  'not',
  'to',
  'from',
  'by',
  'step',
  'select',
  'insert',
  'delete',
  'update',
  'relax',
  'front',
  'rear',
  'top',
  'min',
  'max',
  'size',
  'length',
  'input',
  'output',
};

Set<String> _keywordsFor(String language) => switch (language) {
  'cpp' || 'c++' => _cppKeywords,
  'java' => _javaKeywords,
  'python' || 'py' => _pythonKeywords,
  'javascript' || 'js' => _jsKeywords,
  'typescript' || 'ts' => _tsKeywords,
  'go' || 'golang' => _goKeywords,
  'php' => _phpKeywords,
  'ruby' || 'rb' => _rubyKeywords,
  'rust' || 'rs' => _rustKeywords,
  'kotlin' || 'kt' => _kotlinKeywords,
  'swift' => _swiftKeywords,
  'pseudo' => _pseudoKeywords,
  _ => _jsKeywords,
};

bool _isIdentStart(int c) =>
    (c >= 65 && c <= 90) ||
    (c >= 97 && c <= 122) ||
    c == 95 ||
    c == 36; // A-Z a-z _ $

bool _isIdentPart(int c) => _isIdentStart(c) || (c >= 48 && c <= 57);

bool _isDigit(int c) => c >= 48 && c <= 57;

bool _isWhitespace(int c) => c == 32 || c == 9 || c == 10 || c == 13;

/// 将源码拆成带类型的词法单元，拼接后与输入完全一致。
List<CodeToken> tokenizeCode(String code, String language) {
  final lang = language.toLowerCase();
  final keywords = _keywordsFor(lang);
  final isPython = lang == 'python' || lang == 'py';
  final isPseudo = lang == 'pseudo';
  final isHashComment =
      isPython || isPseudo || lang == 'ruby' || lang == 'rb' || lang == 'php';
  final supportsSlashComments =
      !isPython && !isPseudo && lang != 'ruby' && lang != 'rb';
  final supportsBacktick = const <String>{
    'javascript',
    'js',
    'typescript',
    'ts',
  }.contains(lang);
  final tokens = <CodeToken>[];
  final plain = StringBuffer();

  void flushPlain() {
    if (plain.isNotEmpty) {
      tokens.add(CodeToken(plain.toString(), CodeTokenKind.plain));
      plain.clear();
    }
  }

  void add(CodeTokenKind kind, String text) {
    flushPlain();
    tokens.add(CodeToken(text, kind));
  }

  var i = 0;
  final n = code.length;
  while (i < n) {
    final c = code.codeUnitAt(i);

    // 行注释
    if (isHashComment && c == 35) {
      final start = i;
      while (i < n && code.codeUnitAt(i) != 10) {
        i++;
      }
      add(CodeTokenKind.comment, code.substring(start, i));
      continue;
    }
    if (supportsSlashComments && c == 47 && i + 1 < n) {
      final next = code.codeUnitAt(i + 1);
      if (next == 47) {
        final start = i;
        while (i < n && code.codeUnitAt(i) != 10) {
          i++;
        }
        add(CodeTokenKind.comment, code.substring(start, i));
        continue;
      }
      // 块注释
      if (next == 42) {
        final start = i;
        i += 2;
        while (i + 1 < n &&
            !(code.codeUnitAt(i) == 42 && code.codeUnitAt(i + 1) == 47)) {
          i++;
        }
        i = i + 1 < n ? i + 2 : n;
        add(CodeTokenKind.comment, code.substring(start, i));
        continue;
      }
    }

    // C/C++ 预处理指令整行着色
    if ((lang == 'cpp' || lang == 'c++') && c == 35) {
      final start = i;
      while (i < n && code.codeUnitAt(i) != 10) {
        i++;
      }
      add(CodeTokenKind.preprocessor, code.substring(start, i));
      continue;
    }

    // 字符串 / 字符字面量
    if (c == 34 || c == 39 || (supportsBacktick && c == 96)) {
      final quote = c;
      // Python 三引号
      final triple =
          isPython &&
          i + 2 < n &&
          code.codeUnitAt(i + 1) == quote &&
          code.codeUnitAt(i + 2) == quote;
      final start = i;
      if (triple) {
        i += 3;
        while (i + 2 < n &&
            !(code.codeUnitAt(i) == quote &&
                code.codeUnitAt(i + 1) == quote &&
                code.codeUnitAt(i + 2) == quote)) {
          i++;
        }
        i = i + 2 < n ? i + 3 : n;
      } else {
        i++;
        while (i < n) {
          final ch = code.codeUnitAt(i);
          if (ch == 92) {
            i += 2;
            continue;
          }
          i++;
          if (ch == quote || ch == 10) break;
        }
        if (i > n) i = n;
      }
      add(CodeTokenKind.string, code.substring(start, i));
      continue;
    }

    // 数字
    if (_isDigit(c)) {
      final start = i;
      i++;
      while (i < n) {
        final ch = code.codeUnitAt(i);
        final isHex = code.substring(start, i).toLowerCase().startsWith('0x');
        final isDigit = _isDigit(ch);
        final isHexLetter =
            isHex && ((ch >= 65 && ch <= 70) || (ch >= 97 && ch <= 102));
        if (isDigit ||
            isHexLetter ||
            ch == 46 ||
            ch == 95 ||
            (!isPseudo && (ch == 102 || ch == 117 || ch == 108))) {
          i++;
        } else {
          break;
        }
      }
      add(CodeTokenKind.number, code.substring(start, i));
      continue;
    }

    // 标识符 / 关键字 / 类型 / 函数名
    if (_isIdentStart(c)) {
      final start = i;
      i++;
      while (i < n && _isIdentPart(code.codeUnitAt(i))) {
        i++;
      }
      final word = code.substring(start, i);
      final lookup = isPseudo ? word.toLowerCase() : word;
      if (keywords.contains(lookup)) {
        add(CodeTokenKind.keyword, word);
      } else if (_commonTypes.contains(word)) {
        add(CodeTokenKind.type, word);
      } else {
        var j = i;
        while (j < n && _isWhitespace(code.codeUnitAt(j))) {
          j++;
        }
        final isCall = j < n && code.codeUnitAt(j) == 40;
        if (isCall) {
          add(CodeTokenKind.function, word);
        } else {
          plain.write(word);
        }
      }
      continue;
    }

    plain.writeCharCode(c);
    i++;
  }
  flushPlain();
  return tokens;
}

/// 生成高亮后的 [InlineSpan] 列表，作为 `Text.rich` 的子节点使用。
List<InlineSpan> highlightCodeSpans(
  String code,
  String language, {
  TextStyle? baseStyle,
}) {
  final tokens = tokenizeCode(code, language);
  final spans = <InlineSpan>[];
  for (final token in tokens) {
    final accent = _spanStyle(token.kind);
    spans.add(TextSpan(text: token.text, style: accent));
  }
  return spans;
}

TextStyle? _spanStyle(CodeTokenKind kind) {
  return switch (kind) {
    CodeTokenKind.plain => null,
    CodeTokenKind.keyword => TextStyle(
      color: AppColors.primary,
      fontWeight: FontWeight.w600,
    ),
    CodeTokenKind.type => TextStyle(
      color: AppColors.secondary,
      fontWeight: FontWeight.w500,
    ),
    CodeTokenKind.string => TextStyle(color: AppColors.tertiary),
    CodeTokenKind.number => TextStyle(color: AppColors.warning),
    CodeTokenKind.comment => TextStyle(
      color: AppColors.textSecondary,
      fontStyle: FontStyle.italic,
    ),
    CodeTokenKind.function => TextStyle(
      color: AppColors.violet,
      fontWeight: FontWeight.w500,
    ),
    CodeTokenKind.preprocessor => TextStyle(color: AppColors.warning),
  };
}

/// 带语法高亮的代码文本组件。
class HighlightedCode extends StatelessWidget {
  const HighlightedCode({
    super.key,
    required this.code,
    required this.language,
    this.style,
    this.showLineNumbers = false,
  });

  final String code;
  final String language;
  final TextStyle? style;
  final bool showLineNumbers;

  @override
  Widget build(BuildContext context) {
    final highlighted = Text.rich(
      TextSpan(children: highlightCodeSpans(code, language, baseStyle: style)),
      style: style,
    );
    if (!showLineNumbers) return highlighted;
    final lineCount = code.split('\n').length;
    final numbers = List<String>.generate(
      lineCount,
      (index) => '${index + 1}',
    ).join('\n');
    final numberStyle = (style ?? const TextStyle()).copyWith(
      color: AppColors.textSecondary,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          numbers,
          key: const ValueKey<String>('code-line-numbers'),
          textAlign: TextAlign.right,
          softWrap: false,
          style: numberStyle,
        ),
        const SizedBox(width: 12),
        highlighted,
      ],
    );
  }
}
