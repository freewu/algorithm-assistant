import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../state/app_appearance.dart';
import '../../state/settings_controller.dart';
import '../../theme/app_theme.dart';
import '../templates/code_highlighter.dart';
import '../widgets/ui_kit.dart';
import 'leetcode_data.dart';
import 'leetcode_model.dart';

/// 「力扣」页：LeetCode Top 100 题解列表；点击卡片查看解题注解与 11 种语言实现。
class LeetCodePage extends StatefulWidget {
  const LeetCodePage({super.key, required this.settings});

  final SettingsController settings;

  @override
  State<LeetCodePage> createState() => _LeetCodePageState();
}

class _LeetCodePageState extends State<LeetCodePage> {
  late final Listenable _listenable = Listenable.merge([
    widget.settings,
    appAppearanceRevision,
  ]);
  String? _openProblemId;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  LeetCodeProblem? _problemById(String? id) {
    if (id == null) return null;
    for (final problem in kLeetCodeProblems) {
      if (problem.id == id) return problem;
    }
    return null;
  }

  int _columnsFor(double width) {
    if (width >= 900) return 4;
    if (width >= 660) return 3;
    if (width >= 440) return 2;
    return 1;
  }

  bool _matches(LeetCodeProblem problem, String query) {
    if (query.isEmpty) return true;
    return problem.number.toString() == query ||
        problem.number.toString().contains(query) ||
        problem.title.toLowerCase().contains(query) ||
        problem.titleZh.toLowerCase().contains(query) ||
        problem.slug.contains(query) ||
        problem.annotationZh.toLowerCase().contains(query) ||
        problem.annotationEn.toLowerCase().contains(query);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _listenable,
      builder: (context, _) {
        final settings = widget.settings;
        final openProblem = _problemById(_openProblemId);
        if (openProblem != null) {
          return _LeetCodeDetailPage(
            key: ValueKey<String>('leetcode-detail-${openProblem.id}'),
            problem: openProblem,
            settings: settings,
            onBack: () => setState(() => _openProblemId = null),
          );
        }

        final query = _query.trim().toLowerCase();
        final visible = kLeetCodeProblems
            .where((problem) => _matches(problem, query))
            .toList(growable: false);

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 66,
            titleSpacing: 16,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.leetcodeTitle,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  S.leetcodeSubtitle,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          body: SafeArea(
            top: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Android 首帧可能以 0 宽度布局，直接返回空占位，避免计算出负的卡片宽度。
                if (constraints.maxWidth <= 28) {
                  return const SizedBox.shrink();
                }
                final columns = _columnsFor(constraints.maxWidth - 28);
                const spacing = 12.0;
                final itemWidth = columns == 1
                    ? constraints.maxWidth - 28
                    : ((constraints.maxWidth - 28 - spacing * (columns - 1)) /
                              columns)
                          .floorToDouble();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 6, 14, 0),
                      child: SizedBox(
                        height: 44,
                        child: TextField(
                          key: const ValueKey('leetcode-search-field'),
                          controller: _searchController,
                          onChanged: (value) => setState(() => _query = value),
                          textAlignVertical: TextAlignVertical.center,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            height: 1.2,
                          ),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 0,
                            ),
                            hintText: S.leetcodeSearchHint,
                            hintMaxLines: 1,
                            hintStyle: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12.5,
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              size: 18,
                              color: AppColors.textSecondary,
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 44,
                            ),
                            suffixIcon: _query.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: S.clear,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 36,
                                      minHeight: 44,
                                    ),
                                    icon: Icon(
                                      Icons.close_rounded,
                                      size: 17,
                                      color: AppColors.textSecondary,
                                    ),
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() => _query = '');
                                    },
                                  ),
                            suffixIconConstraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 44,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          S.leetcodeCount(visible.length),
                          key: const ValueKey('leetcode-count'),
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 10.5,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(14, 0, 14, 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (visible.isEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 48,
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.inbox_outlined,
                                      size: 36,
                                      color: AppColors.textSecondary,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      S.leetcodeEmpty,
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            else
                              Wrap(
                                spacing: spacing,
                                runSpacing: spacing,
                                children: [
                                  for (final problem in visible)
                                    SizedBox(
                                      key: ValueKey<String>(
                                        'leetcode-card-${problem.id}',
                                      ),
                                      width: itemWidth,
                                      child: _LeetCodeCard(
                                        problem: problem,
                                        onTap: () {
                                          setState(() {
                                            _openProblemId = problem.id;
                                          });
                                        },
                                      ),
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _LeetCodeCard extends StatelessWidget {
  const _LeetCodeCard({required this.problem, required this.onTap});

  final LeetCodeProblem problem;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final annotation = problem.annotationFor(appLanguage);
    final preview = annotation.replaceAll('\n', ' ');
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: PanelCard(
        padding: const EdgeInsets.all(13),
        title: '${problem.number}. ${problem.titleFor(appLanguage)}',
        icon: Icons.code_rounded,
        trailing: Icon(
          Icons.chevron_right_rounded,
          size: 17,
          color: AppColors.textSecondary,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              preview,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceHigh,
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: AppColors.outline.withValues(alpha: 0.8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        size: 12,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          S.leetcodeAnnotation,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.32),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.translate_rounded,
                        size: 12,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          S.leetcodeLanguages(problem.codes.length),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LeetCodeDetailPage extends StatefulWidget {
  const _LeetCodeDetailPage({
    super.key,
    required this.problem,
    required this.settings,
    required this.onBack,
  });

  final LeetCodeProblem problem;
  final SettingsController settings;
  final VoidCallback onBack;

  @override
  State<_LeetCodeDetailPage> createState() => _LeetCodeDetailPageState();
}

class _LeetCodeDetailPageState extends State<_LeetCodeDetailPage> {
  String? _languageOverride;

  String get _language => _languageOverride ?? widget.settings.templateLanguage;

  @override
  Widget build(BuildContext context) {
    final problem = widget.problem;
    final language = _language;
    final languageLabel = SettingsController.labelForTemplateLanguage(language);
    final code = problem.codeFor(language);
    final title = '${problem.number}. ${problem.titleFor(appLanguage)}';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary),
          onPressed: widget.onBack,
        ),
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${S.navLeetCode} · $languageLabel',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11.5,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Center(
              child: FilledButton.icon(
                onPressed: () {
                  copyText(context, code, S.templatesCopied);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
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
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PanelCard(
                icon: Icons.lightbulb_outline_rounded,
                title: S.leetcodeAnnotation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      problem.annotationFor(appLanguage),
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                        height: 1.65,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Divider(
                      height: 1,
                      color: AppColors.outline.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.link_rounded,
                          size: 15,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: SelectableText(
                            problem.sourceUrl,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10.5,
                              height: 1.35,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: S.leetcodeSource,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          icon: Icon(
                            Icons.copy_rounded,
                            size: 15,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () => copyText(
                            context,
                            problem.sourceUrl,
                            S.leetcodeSourceCopied,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              PanelCard(
                icon: Icons.code_rounded,
                title:
                    '$languageLabel · ${problem.lineCountFor(language)} ${S.templatesLines}',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SelectField<String>(
                      key: ValueKey<String>(
                        'leetcode-language-${problem.id}-$language',
                      ),
                      label: S.templatesLanguage,
                      value: language,
                      items: SettingsController.templateLanguages,
                      labelOf: SettingsController.labelForTemplateLanguage,
                      onChanged: (next) {
                        setState(() {
                          _languageOverride = next;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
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
                          code: code,
                          language: language,
                          showLineNumbers:
                              widget.settings.templateShowLineNumbers,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
