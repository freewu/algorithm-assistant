import 'app_language.dart';
import 'demo_strings.dart';

/// 将演示详情页中的中文源文案翻译为当前语言。
///
/// 先做精确匹配；若命中带 `⟦n⟧` 占位符的模板，则提取运行期动态值后回填，
/// 这样帧数据里保存的原始说明无需在切换语言时重新生成。
String translateDemoText(String input, AppLanguage language) {
  if (input.isEmpty || language == AppLanguage.zhHans) return input;
  final exact = kDemoExact[input];
  if (exact != null) return _pick(exact, language);

  final cache = _caches.putIfAbsent(language, () => <String, String>{});
  final cached = cache[input];
  if (cached != null) return cached;

  final translated = _translateTemplate(input, language);
  if (cache.length >= 4096) cache.clear();
  cache[input] = translated;
  return translated;
}

String _pick(DemoTranslation translation, AppLanguage language) =>
    switch (language) {
      AppLanguage.zhHans => throw StateError(
        'Simplified Chinese is the source language',
      ),
      AppLanguage.zhHant => translation.zhHant,
      AppLanguage.en => translation.en,
      AppLanguage.ja => translation.ja,
      AppLanguage.es => translation.es,
    };

final Map<AppLanguage, Map<String, String>> _caches =
    <AppLanguage, Map<String, String>>{};

final List<_CompiledTemplate> _templates = <_CompiledTemplate>[
  for (final entry in kDemoTemplates.entries)
    _CompiledTemplate.compile(entry.key, entry.value),
];

final Map<String, List<_CompiledTemplate>> _templatesByFirst =
    <String, List<_CompiledTemplate>>{};
final List<_CompiledTemplate> _templatesNoPrefix = <_CompiledTemplate>[];
bool _templateIndexReady = false;

void _ensureTemplateIndex() {
  if (_templateIndexReady) return;
  _templateIndexReady = true;
  for (final template in _templates) {
    if (template.firstLiteral.isEmpty) {
      _templatesNoPrefix.add(template);
    } else {
      final ch = template.firstLiteral[0];
      _templatesByFirst
          .putIfAbsent(ch, () => <_CompiledTemplate>[])
          .add(template);
    }
  }
}

String _translateTemplate(String input, AppLanguage language) {
  _ensureTemplateIndex();
  final candidates = <_CompiledTemplate>[];
  if (input.isNotEmpty) {
    final bucket = _templatesByFirst[input[0]];
    if (bucket != null) candidates.addAll(bucket);
  }
  candidates.addAll(_templatesNoPrefix);
  for (final template in candidates) {
    final match = template.pattern.firstMatch(input);
    if (match == null) continue;
    final captures = <String>[];
    for (var i = 1; i <= match.groupCount; i++) {
      captures.add(match.group(i) ?? '');
    }
    final translatedCaptures = <String>[
      for (final capture in captures)
        capture != input && _cjk.hasMatch(capture)
            ? translateDemoText(capture, language)
            : capture,
    ];
    return template.fill(
      _pick(template.translation, language),
      translatedCaptures,
    );
  }
  return input;
}

final RegExp _cjk = RegExp(r'[\u4e00-\u9fff]');

final RegExp _placeholder = RegExp(r'⟦(\d+)⟧');

class _CompiledTemplate {
  _CompiledTemplate(
    this.firstLiteral,
    this.pattern,
    this.translation,
    this.groupByPlaceholder,
  );

  final String firstLiteral;
  final RegExp pattern;
  final DemoTranslation translation;
  final Map<int, int> groupByPlaceholder;

  factory _CompiledTemplate.compile(
    String source,
    DemoTranslation translation,
  ) {
    final buf = StringBuffer('^');
    final groupByPlaceholder = <int, int>{};
    var cursor = 0;
    var group = 0;
    for (final match in _placeholder.allMatches(source)) {
      buf.write(RegExp.escape(source.substring(cursor, match.start)));
      final index = int.tryParse(match.group(1) ?? '');
      if (index != null) {
        groupByPlaceholder[index] = group;
      }
      buf.write('(.*?)');
      group++;
      cursor = match.end;
    }
    buf.write(RegExp.escape(source.substring(cursor)));
    buf.write(r'$');
    return _CompiledTemplate(
      source.startsWith('⟦') ? '' : source,
      RegExp(buf.toString(), dotAll: true),
      translation,
      groupByPlaceholder,
    );
  }

  String fill(String translation, List<String> captures) {
    return translation.replaceAllMapped(_placeholder, (match) {
      final index = int.tryParse(match.group(1) ?? '');
      final group = index == null ? null : groupByPlaceholder[index];
      if (group == null || group < 0 || group >= captures.length) return '';
      return captures[group];
    });
  }
}
