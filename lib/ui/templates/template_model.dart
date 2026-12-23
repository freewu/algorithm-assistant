import '../demos/algorithm_info.dart';

/// 一份多语言代码模板。
class CodeTemplate {
  const CodeTemplate({
    required this.id,
    required this.title,
    required this.english,
    required this.summary,
    required this.category,
    required this.codes,
    this.demoId,
  });

  final String id;
  final String title;
  final String english;
  final String summary;
  final DemoCategory category;

  /// 关联的演示 id；有对应演示时模板卡片会显示「查看演示」。
  final String? demoId;

  /// 语言代码 -> 源码，语言代码与 `SettingsController.templateLanguages` 对应。
  final Map<String, String> codes;

  String codeFor(String language) => codes[language] ?? codes.values.first;

  int lineCountFor(String language) => codeFor(language).split('\n').length;
}
