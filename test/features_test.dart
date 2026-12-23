import 'package:algorithm_assistant/app.dart';
import 'package:algorithm_assistant/l10n/app_language.dart';
import 'package:algorithm_assistant/l10n/app_strings.dart';
import 'package:algorithm_assistant/services/settings_store.dart';
import 'package:algorithm_assistant/state/settings_controller.dart';
import 'package:algorithm_assistant/theme/app_theme.dart';
import 'package:algorithm_assistant/ui/templates/code_highlighter.dart';
import 'package:algorithm_assistant/ui/templates/template_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _MemorySettingsStore extends SettingsStore {
  final Map<String, String> values = <String, String>{};

  @override
  Future<Map<String, String>> readAll() async => Map<String, String>.of(values);

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }
}

void main() {
  tearDown(() => applyAppLanguage(AppLanguage.zhHans));

  test('应用主题色统一为品牌橙 #ff7500', () {
    expect(kDarkPalette.primary, const Color(0xFFFF7500));
    expect(kLightPalette.primary, const Color(0xFFFF7500));

    AppColors.apply(kLightPalette);
    expect(AppColors.primary, const Color(0xFFFF7500));
    AppColors.apply(kDarkPalette);
  });

  test('代码词法切分保留原文并识别关键字/类型/数字/注释', () {
    const code = 'int x = 42; // 注释\nif (x > 0) { return x; }';
    final tokens = tokenizeCode(code, 'java');
    expect(tokens.map((t) => t.text).join(), code);
    expect(
      tokens.any((t) => t.kind == CodeTokenKind.type && t.text == 'int'),
      isTrue,
    );
    expect(
      tokens.any((t) => t.kind == CodeTokenKind.number && t.text == '42'),
      isTrue,
    );
    expect(
      tokens.any((t) => t.kind == CodeTokenKind.comment && t.text == '// 注释'),
      isTrue,
    );
    expect(
      tokens.any((t) => t.kind == CodeTokenKind.keyword && t.text == 'return'),
      isTrue,
    );
  });

  test('所有模板与语言的代码高亮后文本完全不丢失', () {
    for (final template in kCodeTemplates) {
      for (final language in SettingsController.templateLanguages) {
        final code = template.codeFor(language);
        final tokens = tokenizeCode(code, language);
        expect(tokens.map((t) => t.text).join(), code);
        expect(
          tokens.any(
            (t) =>
                t.kind == CodeTokenKind.keyword ||
                t.kind == CodeTokenKind.preprocessor ||
                t.kind == CodeTokenKind.comment,
          ),
          isTrue,
          reason: '${template.id}/$language 应识别出高亮 token',
        );
      }
    }
  });

  testWidgets('代码高亮使用 AppColors 且随浅深主题切换', (WidgetTester tester) async {
    AppColors.apply(kDarkPalette);
    expect(
      highlightCodeSpans(
        'return 1;',
        'javascript',
      ).whereType<TextSpan>().first.style?.color,
      AppColors.primary,
    );

    AppColors.apply(kLightPalette);
    expect(
      highlightCodeSpans(
        'return 1;',
        'javascript',
      ).whereType<TextSpan>().first.style?.color,
      AppColors.primary,
    );
    expect(AppColors.primary, kLightPalette.primary);
    AppColors.apply(kDarkPalette);
  });

  testWidgets('切换语言后界面与 S 文案即时更新为英文', (WidgetTester tester) async {
    final store = _MemorySettingsStore();
    final settings = SettingsController(store: store);
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();

    expect(find.text('演示'), findsOneWidget);
    settings.setLanguage(AppLanguage.en);
    await tester.pumpAndSettle();

    expect(appLanguage, AppLanguage.en);
    expect(find.text('Demos'), findsOneWidget);
    expect(find.text('Templates'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(S.trayShowWindow, 'Show main window');
    expect(S.trayLanguage, 'Language');

    settings.setLanguage(AppLanguage.zhHans);
    await tester.pumpAndSettle();
    expect(find.text('演示'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('模板页展开代码展示高亮代码块', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();

    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    expect(find.byType(HighlightedCode), findsNothing);

    await tester.tap(find.text(S.templatesShowCode).first);
    await tester.pumpAndSettle();
    expect(find.byType(HighlightedCode), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });
}
