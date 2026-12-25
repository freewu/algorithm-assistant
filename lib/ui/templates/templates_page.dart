import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../state/app_appearance.dart';
import '../../state/settings_controller.dart';
import '../../theme/app_theme.dart';
import '../demos/algorithm_info.dart';
import '../demos/demo_catalog.dart';
import '../widgets/search_category_bar.dart';
import '../widgets/ui_kit.dart';
import 'code_highlighter.dart';
import 'template_models.dart';

String _templateTitle(CodeTemplate template) {
  final demoId = template.demoId;
  final fallback = demoId == null
      ? template.title
      : S.content('demo.name.$demoId', template.title);
  return S.content('template.title.${template.id}', fallback);
}

String _templateSummary(CodeTemplate template) {
  final demoId = template.demoId;
  final fallback = demoId == null
      ? template.summary
      : S.content('demo.tagline.$demoId', template.summary);
  return S.content('template.summary.${template.id}', fallback);
}

/// 「模板」页：算法代码模板列表；点击卡片进入详情查看代码、切换语言与复制。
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
  String? _openTemplateId;
  final TextEditingController _searchController = TextEditingController();
  DemoCategory? _category;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDemo(String demoId) {
    final demo = demoById[demoId];
    if (demo != null) widget.onOpenDemo(demo);
  }

  Future<void> _togglePin(CodeTemplate template) async {
    final ok = await widget.settings.toggleTemplatePinned(template.id);
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(S.demoPinLimit(widget.settings.pinnedLimit)),
            duration: const Duration(seconds: 2),
          ),
        );
    }
  }

  CodeTemplate? _templateById(String? id) {
    if (id == null) return null;
    for (final template in kCodeTemplates) {
      if (template.id == id) return template;
    }
    return null;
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
        final openTemplate = _templateById(_openTemplateId);
        if (openTemplate != null) {
          return _TemplateDetailPage(
            key: ValueKey<String>('template-detail-${openTemplate.id}'),
            template: openTemplate,
            settings: settings,
            onBack: () => setState(() => _openTemplateId = null),
            onOpenDemo: openTemplate.demoId == null
                ? null
                : () => _openDemo(openTemplate.demoId!),
          );
        }

        final query = _query.trim().toLowerCase();
        final visible = kCodeTemplates
            .where((template) {
              if (_category != null && template.category != _category) {
                return false;
              }
              if (query.isEmpty) return true;
              return _templateTitle(template).toLowerCase().contains(query) ||
                  _templateSummary(template).toLowerCase().contains(query) ||
                  template.english.toLowerCase().contains(query) ||
                  template.id.toLowerCase().contains(query);
            })
            .toList(growable: false);
        final pinned = visible
            .where((template) => settings.pinnedTemplates.contains(template.id))
            .toList(growable: false);
        final others = visible
            .where(
              (template) => !settings.pinnedTemplates.contains(template.id),
            )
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
                Widget buildCard(
                  CodeTemplate template, {
                  required bool pinned,
                }) {
                  return SizedBox(
                    key: ValueKey<String>('template-card-${template.id}'),
                    width: itemWidth,
                    child: _TemplateCard(
                      template: template,
                      pinned: pinned,
                      onTogglePin: () => _togglePin(template),
                      onTap: () {
                        setState(() {
                          _openTemplateId = template.id;
                        });
                      },
                      onOpenDemo: template.demoId == null
                          ? null
                          : () => _openDemo(template.demoId!),
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 6, 14, 0),
                      child: SearchCategoryBar(
                        searchFieldKey: const ValueKey(
                          'templates-search-field',
                        ),
                        categoryKey: const ValueKey(
                          'templates-category-select',
                        ),
                        controller: _searchController,
                        query: _query,
                        hintText: S.templatesSearchHint,
                        onQueryChanged: (value) =>
                            setState(() => _query = value),
                        selectedCategory: _category,
                        onCategoryChanged: (category) {
                          setState(() => _category = category);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          S.templatesCount(visible.length),
                          key: const ValueKey('templates-count'),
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
                                      S.templatesEmpty,
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            else ...[
                              if (pinned.isNotEmpty) ...[
                                PinnedSectionHeader(
                                  title: S.templatesPinned,
                                  trailing: S.pinnedCount(
                                    pinned.length,
                                    settings.pinnedLimit,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: spacing,
                                  runSpacing: spacing,
                                  children: [
                                    for (final template in pinned)
                                      buildCard(template, pinned: true),
                                  ],
                                ),
                                const SizedBox(height: 18),
                              ],
                              if (others.isNotEmpty)
                                Wrap(
                                  spacing: spacing,
                                  runSpacing: spacing,
                                  children: [
                                    for (final template in others)
                                      buildCard(template, pinned: false),
                                  ],
                                ),
                            ],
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

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({
    required this.template,
    required this.pinned,
    required this.onTap,
    required this.onTogglePin,
    required this.onOpenDemo,
  });

  final CodeTemplate template;
  final bool pinned;
  final VoidCallback onTap;
  final VoidCallback onTogglePin;
  final VoidCallback? onOpenDemo;

  ButtonStyle _outlinedStyle() {
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: BorderSide(color: AppColors.primary.withValues(alpha: 0.55)),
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
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: PanelCard(
        padding: const EdgeInsets.all(13),
        title: '${_templateTitle(template)} · ${template.english}',
        icon: template.category.icon,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              key: ValueKey<String>('template-pin-${template.id}'),
              onPressed: onTogglePin,
              tooltip: pinned ? S.demoUnpin : S.demoPin,
              padding: const EdgeInsets.all(4),
              constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
              visualDensity: VisualDensity.compact,
              iconSize: 17,
              icon: Icon(
                pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                color: pinned ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 17,
              color: AppColors.textSecondary,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _templateSummary(template),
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
                        template.category.icon,
                        size: 12,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          template.category.localizedLabel,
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
                if (onOpenDemo != null)
                  OutlinedButton.icon(
                    onPressed: onOpenDemo,
                    style: _outlinedStyle(),
                    icon: const Icon(
                      Icons.play_circle_outline_rounded,
                      size: 15,
                    ),
                    label: Text(S.templatesOpenDemo),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TemplateDetailPage extends StatefulWidget {
  const _TemplateDetailPage({
    super.key,
    required this.template,
    required this.settings,
    required this.onBack,
    required this.onOpenDemo,
  });

  final CodeTemplate template;
  final SettingsController settings;
  final VoidCallback onBack;
  final VoidCallback? onOpenDemo;

  @override
  State<_TemplateDetailPage> createState() => _TemplateDetailPageState();
}

class _TemplateDetailPageState extends State<_TemplateDetailPage> {
  String? _languageOverride;

  String get _language => _languageOverride ?? widget.settings.templateLanguage;

  @override
  Widget build(BuildContext context) {
    final template = widget.template;
    final language = _language;
    final languageLabel = SettingsController.labelForTemplateLanguage(language);
    final code = template.codeFor(language);
    final title = '${_templateTitle(template)} · ${template.english}';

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
              '${template.category.localizedLabel} · $languageLabel',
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
                icon: template.category.icon,
                title: template.category.localizedLabel,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _templateSummary(template),
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                        height: 1.55,
                      ),
                    ),
                    if (widget.onOpenDemo != null) ...[
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          onPressed: widget.onOpenDemo,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: BorderSide(
                              color: AppColors.primary.withValues(alpha: 0.55),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            minimumSize: const Size(0, 34),
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            textStyle: const TextStyle(fontSize: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                          icon: const Icon(
                            Icons.play_circle_outline_rounded,
                            size: 16,
                          ),
                          label: Text(S.templatesOpenDemo),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              PanelCard(
                icon: Icons.code_rounded,
                title:
                    '$languageLabel · ${template.lineCountFor(language)} ${S.templatesLines}',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SelectField<String>(
                      key: ValueKey<String>(
                        'template-language-${template.id}-$language',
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
