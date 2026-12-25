import 'package:algorithm_assistant/app.dart';
import 'package:algorithm_assistant/l10n/app_strings.dart';
import 'package:algorithm_assistant/state/settings_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('首页展示底部导航与演示卡片', (WidgetTester tester) async {
    await tester.pumpWidget(
      AlgorithmAssistantApp(settings: SettingsController()),
    );
    await tester.pump();

    expect(find.text(S.appTitle), findsOneWidget);
    expect(find.text(S.navDemos), findsOneWidget);
    expect(find.text(S.navTemplates), findsOneWidget);
    expect(find.text(S.navLeetCode), findsOneWidget);
    expect(find.text(S.navSettings), findsOneWidget);
    expect(find.text('冒泡排序'), findsOneWidget);
  });
}
