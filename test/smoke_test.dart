import 'package:algorithm_assistant/app.dart';
import 'package:algorithm_assistant/l10n/app_strings.dart';
import 'package:algorithm_assistant/state/settings_controller.dart';
import 'package:algorithm_assistant/theme/app_theme.dart';
import 'package:algorithm_assistant/ui/demos/demo_catalog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('窄屏切换四个 tab', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      AlgorithmAssistantApp(settings: SettingsController()),
    );
    await tester.pump();

    expect(find.text(S.appTitle), findsOneWidget);
    expect(find.text('冒泡排序'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName == 'assets/leetcode.png',
      ),
      findsWidgets,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is ColorFiltered &&
            widget.colorFilter ==
                ColorFilter.mode(AppColors.textSecondary, BlendMode.srcIn),
      ),
      findsWidgets,
    );

    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    expect(find.text(S.templatesTitle), findsOneWidget);
    expect(find.text(S.templatesSubtitle), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text(S.templatesSearchHint), findsOneWidget);

    await tester.tap(find.text(S.navLeetCode));
    await tester.pumpAndSettle();
    expect(find.text(S.leetcodeTitle), findsOneWidget);
    expect(find.text(S.leetcodeSearchHint), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is ColorFiltered &&
            widget.colorFilter ==
                ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
      ),
      findsWidgets,
    );

    await tester.tap(find.text(S.navSettings));
    await tester.pumpAndSettle();
    expect(find.text(S.settingsSubtitle), findsOneWidget);
    expect(find.text(S.settingsThemeMode), findsOneWidget);

    await tester.tap(find.text(S.navDemos));
    await tester.pumpAndSettle();
    expect(find.text('冒泡排序'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text(S.demosSearchHint), findsOneWidget);
  });

  testWidgets('宽屏侧边栏', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      AlgorithmAssistantApp(settings: SettingsController()),
    );
    await tester.pump();

    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text(S.appTitle), findsOneWidget);
    expect(find.text(S.navDemos), findsOneWidget);
    expect(find.text(S.navTemplates), findsOneWidget);
    expect(find.text(S.navLeetCode), findsOneWidget);
    expect(find.text(S.navSettings), findsOneWidget);
    expect(find.text('冒泡排序'), findsOneWidget);
  });

  for (final demo in kDemos) {
    testWidgets('演示可打开：${demo.id}', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        AlgorithmAssistantApp(
          settings: SettingsController(),
          initialDemo: demo.id,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(BackButton), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
