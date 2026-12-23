import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../state/app_appearance.dart';
import '../../state/settings_controller.dart';
import '../../theme/app_theme.dart';
import '../demos/algorithm_info.dart';
import '../demos/demo_catalog.dart';
import '../widgets/ui_kit.dart';
import 'code_highlighter.dart';
import 'template_models.dart';

/// 「模板」页：多语言算法代码模板，可搜索、复制并跳转对应演示。
class TemplatesPage extends StatefulWidget {
  const TemplatesPage({
    super.key,
    required this.settings,
    required this.onOpenDemo,
  });

  final SettingsController settings;
  final ValueChanged<AlgorithmInfo> onOpenDemo;

  @override
  State<TemplatesPage> createState() => _TemplatesPageState();
}

class _TemplatesPageState extends State<TemplatesPage> {
  late final Listenable _listenable = Listenable.merge([
    widget.settings,
    appAppearanceRevision,
  ]);
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  final Set<String> _expanded = <String>{};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CodeTemplate> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return kCodeTemplates;
    return kCodeTemplates
        .where((template) {
          final title = S.content(
            'template.title.${template.id}',
            template.title,
          );
          final summary = S.content(
            'template.summary.${template.id}',
            template.summary,
          );
          return title.toLowerCase().contains(query) ||
              template.english.toLowerCase().contains(query) ||
              summary.toLowerCase().contains(query) ||
              template.id.contains(query) ||
              template.category.localizedLabel.toLowerCase().contains(query);
        })
        .toList(growable: false);
  }

  void _openDemo(String demoId) {
    final demo = demoById[demoId];
    if (demo != null) widget.onOpenDemo(demo);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _listenable,
      builder: (context, _) {
        final settings = widget.settings;
        final language = settings.templateLanguage;
        final filtered = _filtered;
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
                  S.templatesTitle,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  S.templatesSubtitle,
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
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 860),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(14, 6, 14, 28),
                  children: [
                    TextField(
                      controller: _searchController,
                      onChanged: (value) => setState(() => _query = value),
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                      ),
                      decoration: InputDecoration(
                        hintText: S.templatesSearchHint,
                        hintStyle: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                        ),
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          size: 18,
                          color: AppColors.textSecondary,
                        ),
                        suffixIcon: _query.isEmpty
                            ? null
                            : IconButton(
                                tooltip: S.clear,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 36,
                                  minHeight: 36,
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
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: SelectField<String>(
                            label: S.templatesLanguage,
                            value: language,
                            items: SettingsController.templateLanguages,
                            labelOf:
                                SettingsController.labelForTemplateLanguage,
                            onChanged: settings.setTemplateLanguage,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            S.templatesCount(filtered.length),
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11.5,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (filtered.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 48),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 36,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              S.templatesEmpty,
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      for (final template in filtered)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _TemplateCard(
                            template: template,
                            language: language,
                            expanded: _expanded.contains(template.id),
                            onToggle: () {
                              setState(() {
                                if (!_expanded.remove(template.id)) {
                                  _expanded.add(template.id);
                                }
                              });
                            },
                            onCopy: () {
                              copyText(
                                context,
                                template.codeFor(language),
                                S.templatesCopied,
                              );
                            },
                            onOpenDemo: template.demoId == null
                                ? null
                                : () => _openDemo(template.demoId!),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({
    required this.template,
    required this.language,
    required this.expanded,
    required this.onToggle,
    required this.onCopy,
    required this.onOpenDemo,
  });

  final CodeTemplate template;
  final String language;
  final bool expanded;
  final VoidCallback onToggle;
  final VoidCallback onCopy;
  final VoidCallback? onOpenDemo;

  ButtonStyle _outlinedStyle() {
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.textPrimary,
      side: BorderSide(color: AppColors.outline),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      minimumSize: const Size(0, 32),
      visualDensity: VisualDensity.compact,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      textStyle: const TextStyle(fontSize: 11.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final code = template.codeFor(language);
    return PanelCard(
      padding: const EdgeInsets.all(13),
      title:
          '${S.content('template.title.${template.id}', template.title)} · ${template.english}',
      icon: template.category.icon,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            S.content('template.summary.${template.id}', template.summary),
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                      template.category.icon,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      template.category.localizedLabel,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${template.lineCountFor(language)} ${S.templatesLines}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              OutlinedButton.icon(
                onPressed: onToggle,
                style: _outlinedStyle(),
                icon: Icon(
                  expanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  size: 15,
                ),
                label: Text(
                  expanded ? S.templatesHideCode : S.templatesShowCode,
                ),
              ),
              FilledButton.icon(
                onPressed: onCopy,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  minimumSize: const Size(0, 32),
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  textStyle: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                icon: const Icon(Icons.copy_rounded, size: 14),
                label: Text(S.templatesCopy),
              ),
              if (onOpenDemo != null)
                OutlinedButton.icon(
                  onPressed: onOpenDemo,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: BorderSide(
                      color: AppColors.primary.withValues(alpha: 0.55),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    minimumSize: const Size(0, 32),
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    textStyle: const TextStyle(fontSize: 11.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  icon: const Icon(Icons.play_circle_outline_rounded, size: 15),
                  label: Text(S.templatesOpenDemo),
                ),
            ],
          ),
          if (expanded) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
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
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11.5,
                    height: 1.55,
                    fontFamily: 'monospace',
                    fontFamilyFallback: const ['Courier New', 'Menlo'],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
