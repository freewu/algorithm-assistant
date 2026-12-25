import '../../l10n/app_language.dart';
import 'leetcode_type.dart';

/// 一道 LeetCode Top 100 题目：题解注解 + 11 种语言实现。
class LeetCodeProblem {
  const LeetCodeProblem({
    required this.id,
    required this.number,
    required this.title,
    required this.titleZh,
    required this.slug,
    required this.type,
    required this.sourceUrl,
    required this.annotationZh,
    required this.annotationEn,
    required this.codes,
  });

  final String id;
  final int number;
  final String title;

  /// 中文官方标题。
  final String titleZh;
  final String slug;

  /// 算法类型（单一主要类型，用于类型筛选与卡片展示）。
  final LeetCodeType type;

  /// 题目在 LeetCode 上的官方 slug（用于拼接原题地址）。
  /// 原题地址：简体中文模式走 leetcode.cn，其他语言走 leetcode.com。
  String leetcodeUrlFor(AppLanguage language) => language == AppLanguage.zhHans
      ? 'https://leetcode.cn/problems/$slug/'
      : 'https://leetcode.com/problems/$slug/';

  /// 上游数据来源链接（freewu/algorithms 中对应的 Go 实现）。
  final String sourceUrl;

  final String annotationZh;
  final String annotationEn;

  /// 语言代码 -> 源码，语言代码与 `SettingsController.templateLanguages` 对应。
  final Map<String, String> codes;

  String titleFor(AppLanguage language) =>
      language == AppLanguage.zhHans || language == AppLanguage.zhHant
      ? titleZh
      : title;

  String annotationFor(AppLanguage language) =>
      language == AppLanguage.zhHans || language == AppLanguage.zhHant
      ? annotationZh
      : annotationEn;

  String codeFor(String language) => codes[language] ?? codes['go']!;

  int lineCountFor(String language) => codeFor(language).split('\n').length;
}

const String kLeetCodeSourceRepository = 'https://github.com/freewu/algorithms';
