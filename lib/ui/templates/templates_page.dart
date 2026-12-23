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

/// 「模板」页：多语言算法代码模板，四列卡片布局，可切换代码语言、复制并跳转演示。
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
  final Set<String> _expanded = <String>{};
  final Map<String, String> _languageOverrides = <String, String>{};

  void _openDemo(String demoId) {
    final demo = demoById[demoId];
    if (demo != null) widget.onOpenDemo(demo);
  }

  int _columnsFor(double width) {
    if (width >= 900) return 4;
    if (width >= 660) return 3;
    if (width >= 440) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _listenable,
      builder: (context, _) {
        final settings = widget.settings;
        final defaultLanguage = settings.templateLanguage;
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
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns = _columnsFor(constraints.maxWidth - 28);
                const spacing = 12.0;
                final itemWidth = columns == 1
                    ? constraints.maxWidth - 28
                    : ((constraints.maxWidth - 28 - spacing * (columns - 1)) /
                              columns)
                          .floorToDouble();
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(14, 6, 14, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              S.templatesCount(kCodeTemplates.length),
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
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final template in kCodeTemplates)
                            SizedBox(
                              key: ValueKey<String>(
                                'template-card-${template.id}',
                              ),
                              width: itemWidth,
                              child: _TemplateCard(
                                template: template,
                                language:
                                    _languageOverrides[template.id] ??
                                    defaultLanguage,
                                expanded: _expanded.contains(template.id),
                                onLanguageChanged: (code) {
                                  setState(() {
                                    _languageOverrides[template.id] = code;
                                  });
                                },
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
                                    template.codeFor(
                                      _languageOverrides[template.id] ??
                                          defaultLanguage,
                                    ),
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
                    ],
                  ),
                );
              },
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
    required this.onLanguageChanged,
    required this.onToggle,
    required this.onCopy,
    required this.onOpenDemo,
  });

  final CodeTemplate template;
  final String language;
  final bool expanded;
  final ValueChanged<String> onLanguageChanged;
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
          SelectField<String>(
            key: ValueKey<String>('template-language-${template.id}-$language'),
            label: S.templatesLanguage,
            value: language,
            items: SettingsController.templateLanguages,
            labelOf: SettingsController.labelForTemplateLanguage,
            onChanged: onLanguageChanged,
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
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 260),
                child: SingleChildScrollView(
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
              ),
            ),
          ],
        ],
      ),
    );
  }
}
