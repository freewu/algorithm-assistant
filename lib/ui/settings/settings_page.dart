import 'package:flutter/material.dart';

import '../../l10n/app_i18n.dart';
import '../../state/app_appearance.dart';
import '../../state/settings_controller.dart';
import '../../theme/app_theme.dart';
import '../widgets/ui_kit.dart';

/// 「设置」页：外观、演示偏好、置顶、模板语言与关于。
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.settings});

  final SettingsController settings;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final Listenable _listenable = Listenable.merge([
    widget.settings,
    appAppearanceRevision,
  ]);

  static const List<int> _baseSizeOptions = <int>[8, 12, 16, 20, 24, 30, 40];

  String _speedLabel(double value) {
    if (value == value.roundToDouble()) return '${value.toInt()}×';
    return '${value.toStringAsFixed(1)}×';
  }

  Future<void> _confirmReset() async {
    final settings = widget.settings;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          surfaceTintColor: Colors.transparent,
          title: Text(
            S.settingsReset,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            S.settingsResetConfirm,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
              height: 1.55,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
              ),
              child: Text(S.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: AppColors.onError,
              ),
              child: Text(S.confirm),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;
    settings.resetToDefaults();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(S.settingsResetDone),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _listenable,
      builder: (context, _) {
        final settings = widget.settings;
        final hintStyle = TextStyle(
          color: AppColors.textSecondary,
          fontSize: 11,
          height: 1.5,
        );

        final baseSpeeds = SettingsController.speedOptions;
        final speeds = baseSpeeds.contains(settings.demoSpeed)
            ? baseSpeeds
            : (<double>[...baseSpeeds, settings.demoSpeed]..sort());
        final sizes = <int>{..._baseSizeOptions, settings.demoSize}.toList()
          ..sort();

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
                  S.settingsTitle,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  S.settingsSubtitle,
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
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 28),
              children: [
                SettingsSectionHeader(
                  title: S.settingsAppearance,
                  hint: S.settingsAppearanceHint,
                ),
                const SizedBox(height: 8),
                SettingsCard(
                  icon: Icons.palette_outlined,
                  title: S.settingsAppearance,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SelectField<AppThemeMode>(
                        label: S.settingsThemeMode,
                        value: settings.themeMode,
                        items: AppThemeMode.values,
                        labelOf: themeModeLabel,
                        onChanged: settings.setThemeMode,
                      ),
                      const SizedBox(height: 12),
                      SelectField<AppLanguage>(
                        label: S.settingsLanguage,
                        value: settings.language,
                        items: AppLanguage.values,
                        labelOf: (language) =>
                            '${language.nativeLabel} · ${language.englishLabel}',
                        onChanged: settings.setLanguage,
                      ),
                      const SizedBox(height: 8),
                      Text(S.settingsLanguageHint, style: hintStyle),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SettingsSectionHeader(
                  title: S.settingsDemoPrefs,
                  hint: S.settingsDemoPrefsHint,
                ),
                const SizedBox(height: 8),
                SettingsCard(
                  icon: Icons.tune_rounded,
                  title: S.settingsDemoPrefs,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SelectField<double>(
                        label: S.settingsDemoSpeed,
                        value: settings.demoSpeed,
                        items: speeds,
                        labelOf: _speedLabel,
                        onChanged: settings.setDemoSpeed,
                      ),
                      const SizedBox(height: 12),
                      SelectField<int>(
                        label: S.settingsDemoSize,
                        value: settings.demoSize,
                        items: sizes,
                        labelOf: (size) => '$size',
                        onChanged: settings.setDemoSize,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SettingsCard(
                  icon: Icons.push_pin_outlined,
                  title: S.settingsPinned,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SelectField<int>(
                        label: S.settingsPinnedLimit,
                        value: settings.pinnedLimit,
                        items: SettingsController.pinnedLimitOptions,
                        labelOf: S.pinnedLimitOption,
                        onChanged: settings.setPinnedLimit,
                      ),
                      const SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final entry in <(String, int)>[
                            (S.navDemos, settings.pinnedDemos.length),
                            (S.navTemplates, settings.pinnedTemplates.length),
                            (S.navLeetCode, settings.pinnedLeetCode.length),
                          ])
                            Padding(
                              padding: const EdgeInsets.only(bottom: 2),
                              child: Text(
                                '${entry.$1} · ${S.pinnedCount(entry.$2, settings.pinnedLimit)}',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(S.settingsPinnedHint, style: hintStyle),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SettingsCard(
                  icon: Icons.code_rounded,
                  title: S.settingsTemplate,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SelectField<String>(
                        value: settings.templateLanguage,
                        items: SettingsController.templateLanguages,
                        labelOf: SettingsController.labelForTemplateLanguage,
                        onChanged: settings.setTemplateLanguage,
                      ),
                      const SizedBox(height: 8),
                      Text(S.settingsTemplateHint, style: hintStyle),
                      const SizedBox(height: 10),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.outline.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  S.settingsTemplateLineNumbers,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  S.settingsTemplateLineNumbersHint,
                                  style: hintStyle,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Switch(
                            key: const ValueKey<String>(
                              'settings-template-line-numbers',
                            ),
                            value: settings.templateShowLineNumbers,
                            onChanged: settings.setTemplateShowLineNumbers,
                            activeThumbColor: AppColors.onPrimary,
                            activeTrackColor: AppColors.primary,
                            inactiveThumbColor: AppColors.textSecondary,
                            inactiveTrackColor: AppColors.surfaceHigh,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SettingsCard(
                  icon: Icons.info_outline_rounded,
                  title: S.settingsAbout,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        S.aboutDescription,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _InfoRow(label: S.aboutVersion, value: kAppVersion),
                      const SizedBox(height: 7),
                      _InfoRow(label: S.aboutRepo, value: kRepositoryUrl),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          onPressed: () => copyText(
                            context,
                            kRepositoryUrl,
                            S.aboutLinkCopied,
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textPrimary,
                            side: BorderSide(color: AppColors.outline),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            visualDensity: VisualDensity.compact,
                            textStyle: const TextStyle(fontSize: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          icon: Icon(
                            Icons.copy_rounded,
                            size: 15,
                            color: AppColors.textSecondary,
                          ),
                          label: Text(S.aboutRepoAction),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _confirmReset,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: BorderSide(
                      color: AppColors.error.withValues(alpha: 0.55),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  icon: const Icon(Icons.restart_alt_rounded, size: 18),
                  label: Text(S.settingsReset),
                ),
                const SizedBox(height: 14),
                Text(
                  S.settingsFootnote,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10.5,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 46,
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11.5,
              height: 1.45,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              height: 1.45,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}
