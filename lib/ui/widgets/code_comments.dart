import '../../l10n/app_language.dart';

/// 返回某编程语言的单行注释前缀。
String commentPrefixFor(String language) {
  return switch (language) {
    'python' || 'ruby' => '#',
    _ => '//',
  };
}

/// 为代码顶部添加算法核心点注释。
///
/// 简体 / 繁体中文界面使用中文注释，其他语言界面使用英文注释；
/// 注释按编程语言自动采用 `//` 或 `#`，PHP 代码会把注释放在 `<?php` 之后。
String localizedCodeWithComments({
  required String code,
  required String programmingLanguage,
  required AppLanguage uiLanguage,
  required String commentZh,
  required String commentEn,
}) {
  final isChinese =
      uiLanguage == AppLanguage.zhHans || uiLanguage == AppLanguage.zhHant;
  final note = (isChinese ? commentZh : commentEn).trim();
  if (note.isEmpty) return code;

  final prefix = commentPrefixFor(programmingLanguage);
  final commentBlock = note
      .split('\n')
      .map((line) {
        final trimmed = line.trimRight();
        return trimmed.isEmpty ? prefix : '$prefix $trimmed';
      })
      .join('\n');

  final body = code.startsWith('\n') ? code.substring(1) : code;
  if (programmingLanguage == 'php') {
    final header = RegExp(r'^(\s*<\?php[^\n]*\n?)').firstMatch(body);
    if (header != null) {
      return '${header.group(1)}$commentBlock\n${body.substring(header.end)}';
    }
  }
  return '$commentBlock\n$body';
}
