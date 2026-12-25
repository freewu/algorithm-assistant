import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../state/settings_controller.dart';
import '../../theme/app_theme.dart';
import '../templates/code_highlighter.dart';
import 'code_comments.dart';
import 'ui_kit.dart';

/// 代码展示卡片：顶部左侧语言下拉、右侧复制按钮，下方高亮代码块。
class CodeViewerCard extends StatelessWidget {
  const CodeViewerCard({
    super.key,
    required this.code,
    required this.language,
    required this.commentZh,
    required this.commentEn,
    required this.showLineNumbers,
    required this.languageSelectKey,
    required this.onLanguageChanged,
    this.splitSummary = false,
  });

  final String code;
  final String language;
  final String commentZh;
  final String commentEn;
  final bool showLineNumbers;
  final Key languageSelectKey;
  final ValueChanged<String> onLanguageChanged;
  final bool splitSummary;

  @override
  Widget build(BuildContext context) {
    final displayCode = localizedCodeWithComments(
      code: code,
      programmingLanguage: language,
      uiLanguage: appLanguage,
      commentZh: commentZh,
      commentEn: commentEn,
      splitSummary: splitSummary,
    );
    return PanelCard(
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SizedBox(
                width: 108,
                height: 34,
                child: DropdownButtonFormField<String>(
                  key: languageSelectKey,
                  initialValue: language,
                  isDense: true,
                  isExpanded: true,
                  menuMaxHeight: 360,
                  borderRadius: BorderRadius.circular(10),
                  dropdownColor: AppColors.surfaceHigher,
                  icon: Icon(
                    Icons.expand_more_rounded,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 0,
                    ),
                  ),
                  items: [
                    for (final lang in SettingsController.templateLanguages)
                      DropdownMenuItem<String>(
                        value: lang,
                        child: Text(
                          SettingsController.labelForTemplateLanguage(lang),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (next) {
                    if (next != null) onLanguageChanged(next);
                  },
                ),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () {
                  copyText(context, displayCode, S.templatesCopied);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  minimumSize: const Size(0, 34),
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                icon: const Icon(Icons.copy_rounded, size: 15),
                label: Text(S.templatesCopy),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.outline.withValues(alpha: 0.7),
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: HighlightedCode(
                code: displayCode,
                language: language,
                showLineNumbers: showLineNumbers,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  height: 1.55,
                  fontFamily: 'monospace',
                  fontFamilyFallback: const ['Courier New', 'Menlo'],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
