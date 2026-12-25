import 'package:algorithm_assistant/app.dart';
import 'package:algorithm_assistant/l10n/app_language.dart';
import 'package:algorithm_assistant/l10n/app_strings.dart';
import 'package:algorithm_assistant/services/settings_store.dart';
import 'package:algorithm_assistant/state/settings_controller.dart';
import 'package:algorithm_assistant/theme/app_theme.dart';
import 'package:algorithm_assistant/ui/demos/algorithm_info.dart';
import 'package:algorithm_assistant/ui/demos/demo_catalog.dart';
import 'package:algorithm_assistant/ui/demos/structures/b_plus_tree_page.dart';
import 'package:algorithm_assistant/ui/demos/structures/bloom_filter_page.dart';
import 'package:algorithm_assistant/ui/demos/structures/b_tree_page.dart';
import 'package:algorithm_assistant/ui/demos/structures/bst_page.dart';
import 'package:algorithm_assistant/ui/demos/structures/red_black_tree_page.dart';
import 'package:algorithm_assistant/ui/demos/structures/trie_page.dart';
import 'package:algorithm_assistant/ui/leetcode/leetcode_data.dart';
import 'package:algorithm_assistant/ui/leetcode/leetcode_page.dart';
import 'package:algorithm_assistant/ui/leetcode/leetcode_type.dart';
import 'package:algorithm_assistant/ui/templates/code_highlighter.dart';
import 'package:algorithm_assistant/ui/templates/template_models.dart';
import 'package:algorithm_assistant/ui/templates/templates_page.dart';
import 'package:algorithm_assistant/ui/widgets/code_comments.dart';
import 'package:algorithm_assistant/ui/widgets/ui_kit.dart';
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

  testWidgets('模板列表点击卡片进入详情展示高亮代码块', (WidgetTester tester) async {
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
    expect(find.byType(SelectField<String>), findsNothing);
    expect(find.text(S.templatesCopy), findsNothing);

    final bubbleCard = find.byKey(const ValueKey('template-card-bubble-sort'));
    expect(
      find.descendant(of: bubbleCard, matching: find.textContaining('Go')),
      findsNothing,
    );
    expect(
      find.descendant(
        of: bubbleCard,
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Text &&
              widget.data != null &&
              RegExp(r'\d+\s*' + RegExp.escape(S.templatesLines))
                  .hasMatch(widget.data!),
        ),
      ),
      findsNothing,
    );

    await tester.tap(bubbleCard);
    await tester.pumpAndSettle();
    expect(find.byType(HighlightedCode), findsOneWidget);
    expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);
    expect(find.text(S.templatesCopy), findsOneWidget);
    final goCode = tester
        .widget<HighlightedCode>(find.byType(HighlightedCode))
        .code;
    expect(goCode, contains('    // 相邻比较与交换'));
    expect(goCode, contains('        // 带提前结束优化'));
    expect(goCode, contains('package main'));
    final lineNumbersFinder = find.byKey(const ValueKey('code-line-numbers'));
    expect(lineNumbersFinder, findsOneWidget);
    final lineNumbersText = tester.widget<Text>(lineNumbersFinder).data!;
    expect(lineNumbersText.split('\n').length, goCode.split('\n').length);
    expect(lineNumbersText, startsWith('1\n2\n3'));

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(HighlightedCode), findsNothing);
    expect(find.byKey(const ValueKey('code-line-numbers')), findsNothing);
    expect(
      find.byKey(const ValueKey('template-card-bubble-sort')),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  test('模板默认语言为 Go 且所有模板覆盖全部语言', () {
    final settings = SettingsController(store: _MemorySettingsStore());
    expect(settings.templateLanguage, 'go');
    expect(
      SettingsController.templateLanguages,
      containsAll(<String>[
        'go',
        'php',
        'javascript',
        'typescript',
        'ruby',
        'rust',
        'kotlin',
        'swift',
        'cpp',
        'python',
        'java',
      ]),
    );
    for (final template in kCodeTemplates) {
      for (final language in SettingsController.templateLanguages) {
        expect(
          template.codes.containsKey(language),
          isTrue,
          reason: '${template.id} 缺少 $language 代码',
        );
        expect(
          template.codeFor(language).trim(),
          isNotEmpty,
          reason: '${template.id}/$language 代码为空',
        );
      }
    }
    settings.dispose();
  });

  test('模板库覆盖所有演示且模板 id 唯一', () {
    expect(kCodeTemplates.length, greaterThanOrEqualTo(kDemos.length));
    expect(
      kCodeTemplates.map((template) => template.id).toSet().length,
      kCodeTemplates.length,
    );
    final linkedDemoIds = <String>{
      for (final template in kCodeTemplates)
        if (template.demoId != null) template.demoId!,
    };
    for (final demo in kDemos) {
      expect(
        linkedDemoIds.contains(demo.id),
        isTrue,
        reason: '演示 ${demo.id} 缺少对应模板',
      );
    }
    for (final template in kCodeTemplates) {
      if (template.demoId != null) {
        expect(
          demoById.containsKey(template.demoId),
          isTrue,
          reason: '模板 ${template.id} 关联了不存在的演示 ${template.demoId}',
        );
      }
    }
  });

  testWidgets('新增模板标题与摘要复用演示文案的多语言翻译', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(
      AlgorithmAssistantApp(
        settings: settings,
        initialLanguage: AppLanguage.en,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();

    final selectionCard = find.byKey(
      const ValueKey('template-card-selection-sort'),
    );
    expect(selectionCard, findsOneWidget);
    expect(
      find.descendant(
        of: selectionCard,
        matching: find.text('Selection Sort · Selection Sort'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: selectionCard,
        matching: find.text('Pick the minimum each round; fewest swaps'),
      ),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('窗口标题包含版本号', (WidgetTester tester) async {
    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pump();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, '${S.appTitle} v$kAppVersion');
    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('演示页支持按名称和介绍搜索', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '冒泡');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('demo-card-bubble-sort')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('demo-card-selection-sort')),
      findsNothing,
    );

    final target = kDemos.firstWhere((demo) => demo.id == 'knapsack');
    final description = S.content(
      'demo.description.${target.id}',
      target.description,
    );
    await tester.enterText(find.byType(TextField), description);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('demo-card-knapsack')), findsOneWidget);
    expect(find.byKey(const ValueKey('demo-card-bubble-sort')), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('演示页与模板页宽屏一排四张卡片', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();

    final demoKeys = <String>[
      'bubble-sort',
      'selection-sort',
      'insertion-sort',
      'merge-sort',
      'quick-sort',
    ];
    final demoTops = <double>[
      for (final id in demoKeys)
        tester.getTopLeft(find.byKey(ValueKey('demo-card-$id'))).dy,
    ];
    expect(demoTops.sublist(0, 4).toSet().length, 1);
    expect(demoTops[4], greaterThan(demoTops[0]));

    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    final templateIds = kCodeTemplates.take(5).map((t) => t.id).toList();
    final templateTops = <double>[
      for (final id in templateIds)
        tester.getTopLeft(find.byKey(ValueKey('template-card-$id'))).dy,
    ];
    expect(templateTops.sublist(0, 4).toSet().length, 1);
    expect(templateTops[4], greaterThan(templateTops[0]));

    expect(find.byType(SelectField<String>), findsNothing);
    expect(find.text(S.templatesCopy), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('模板详情默认展示 Go 代码并可切换语言与跟随设置默认语言', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('template-card-bubble-sort')));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('template-language-bubble-sort-go')),
      findsOneWidget,
    );
    expect(find.text(S.templatesLanguage), findsNothing);
    expect(find.text(S.templatesCopy), findsOneWidget);
    expect(find.textContaining(S.templatesLines), findsNothing);
    expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
    final goCode = tester
        .widget<HighlightedCode>(find.byType(HighlightedCode))
        .code;
    expect(goCode, contains('package main'));
    expect(goCode, contains('func bubbleSort'));

    await tester.tap(
      find.byKey(const ValueKey('template-language-bubble-sort-go')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rust').last);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('template-language-bubble-sort-rust')),
      findsOneWidget,
    );
    final rustCode = tester
        .widget<HighlightedCode>(find.byType(HighlightedCode))
        .code;
    expect(rustCode, contains('fn bubble_sort'));

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    settings.setTemplateLanguage('swift');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('template-card-quick-sort')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('template-language-quick-sort-swift')),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('模板详情非中文界面使用英文核心点注释', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(
      AlgorithmAssistantApp(
        settings: settings,
        initialLanguage: AppLanguage.ja,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('template-card-bubble-sort')));
    await tester.pumpAndSettle();
    final code = tester
        .widget<HighlightedCode>(find.byType(HighlightedCode))
        .code;
    expect(code, contains('// Compare and swap neighbors'));
    expect(code, contains('func bubbleSort'));
    expect(code, contains('package main'));
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  test('代码注释按语言本地化且适配编程语言注释语法', () {
    String build(String language, AppLanguage uiLanguage, String code) {
      return localizedCodeWithComments(
        code: code,
        programmingLanguage: language,
        uiLanguage: uiLanguage,
        commentZh: '核心思路：测试',
        commentEn: 'Core idea: test',
      );
    }

    expect(
      build('python', AppLanguage.zhHans, 'def f():\n    x = 1\n    return x'),
      'def f():\n    # 测试\n    x = 1\n    return x',
    );
    expect(
      build('ruby', AppLanguage.zhHant, 'def f\n  x = 1\nend'),
      'def f\n  # 测试\n  x = 1\nend',
    );
    expect(
      build('rust', AppLanguage.en, 'fn main() {\n    let x = 1;\n}'),
      'fn main() {\n    // test\n    let x = 1;\n}',
    );
    expect(
      build('typescript', AppLanguage.ja, 'function f() {\n    return 1;\n}'),
      'function f() {\n    // test\n    return 1;\n}',
    );
    expect(
      build('swift', AppLanguage.es, 'func f() {\n    return 1\n}'),
      'func f() {\n    // test\n    return 1\n}',
    );
    expect(
      build('php', AppLanguage.en, '<?php\nfunction f() {\n    return 1;\n}'),
      '<?php\nfunction f() {\n    // test\n    return 1;\n}',
    );
    expect(
      build(
        'go',
        AppLanguage.en,
        'package main\n\nfunc main() {\n    x := 1\n}',
      ),
      'package main\n\nfunc main() {\n    // test\n    x := 1\n}',
    );
  });

  test('代码注释内联插入到对应语句上方且按界面语言切换', () {
    const code =
        'def twoSum(nums, target):\n'
        '    seen = {}\n'
        '    for i, num in enumerate(nums):\n'
        '        diff = target - num\n'
        '        if diff in seen:\n'
        '            return [seen[diff], i]\n'
        '        seen[num] = i\n'
        '    return []';
    const annotationZh =
        '核心思路：使用哈希表记录已遍历元素的值与下标。\n'
        '关键步骤：\n'
        '1. 初始化空哈希表 map。\n'
        '2. 遍历数组，计算差值 diff。\n'
        '3. 在哈希表中查找 diff，若存在则返回。\n'
        '4. 最后返回空列表。\n'
        '时间复杂度：O(n)。';
    const annotationEn =
        'Core idea: Use a hash map to store seen values and indices.\n'
        'Key steps:\n'
        '1. Initialize an empty hash map.\n'
        '2. Iterate over the array and compute diff.\n'
        '3. Check if diff exists in the map and return it.\n'
        '4. Finally return an empty list.\n'
        'Time complexity: O(n).';

    final zh = localizedCodeWithComments(
      code: code,
      programmingLanguage: 'python',
      uiLanguage: AppLanguage.zhHans,
      commentZh: annotationZh,
      commentEn: annotationEn,
    );
    expect(
      zh,
      contains(
        '    # 使用哈希表记录已遍历元素的值与下标\n'
        '    # 初始化空哈希表 map\n'
        '    seen = {}',
      ),
    );
    expect(
      zh,
      contains(
        '    # 遍历数组，计算差值 diff\n'
        '    for i, num in enumerate(nums):',
      ),
    );
    expect(
      zh,
      contains(
        '        # 在哈希表中查找 diff，若存在则返回\n'
        '        if diff in seen:',
      ),
    );
    expect(zh, contains('    # 最后返回空列表\n    return []'));
    expect(zh, isNot(contains('时间复杂度')));
    expect(zh, isNot(contains('Core idea')));

    final ja = localizedCodeWithComments(
      code: code,
      programmingLanguage: 'python',
      uiLanguage: AppLanguage.ja,
      commentZh: annotationZh,
      commentEn: annotationEn,
    );
    expect(
      ja,
      contains('    # Use a hash map to store seen values and indices'),
    );
    expect(ja, contains('    # Initialize an empty hash map\n    seen = {}'));
    expect(
      ja,
      contains(
        '        # Check if diff exists in the map and return it\n'
        '        if diff in seen:',
      ),
    );
    expect(ja, isNot(contains('核心思路')));
    expect(ja, isNot(contains('Time complexity')));
  });

  test('模板摘要注释按分句内联插入并过滤复杂度说明', () {
    const code =
        'def bubble_sort(a):\n'
        '    n = len(a)\n'
        '    for i in range(n - 1):\n'
        '        swapped = False\n'
        '        if not swapped:\n'
        '            break\n'
        '    return a';
    final zh = localizedCodeWithComments(
      code: code,
      programmingLanguage: 'python',
      uiLanguage: AppLanguage.zhHans,
      commentZh: '核心思路：相邻比较与交换；带提前结束优化；时间复杂度 O(n²)。',
      commentEn: 'Core idea: Compare and swap neighbors with an early-exit optimization.',
      splitSummary: true,
    );
    expect(zh, contains('    # 相邻比较与交换\n    n = len(a)'));
    expect(zh, contains('        # 带提前结束优化\n        swapped = False'));
    expect(zh, isNot(contains('时间复杂度')));

    final en = localizedCodeWithComments(
      code: code,
      programmingLanguage: 'python',
      uiLanguage: AppLanguage.en,
      commentZh: '核心思路：相邻比较与交换；带提前结束优化。',
      commentEn: 'Core idea: Compare and swap neighbors with an early-exit optimization.',
      splitSummary: true,
    );
    expect(
      en,
      contains(
        '    # Compare and swap neighbors with an early-exit optimization',
      ),
    );
    expect(en, isNot(contains('Core idea')));
    expect(en, isNot(contains('核心思路')));
  });

  testWidgets('模板代码行号可在设置中开关且默认展示', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    expect(settings.templateShowLineNumbers, isTrue);
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('template-card-bubble-sort')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('code-line-numbers')), findsOneWidget);

    await tester.tap(find.text(S.navSettings));
    await tester.pumpAndSettle();
    final switchFinder = find.byKey(
      const ValueKey('settings-template-line-numbers'),
    );
    await tester.scrollUntilVisible(
      switchFinder,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(switchFinder).value, isTrue);
    await tester.tap(switchFinder);
    await tester.pumpAndSettle();
    expect(settings.templateShowLineNumbers, isFalse);

    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    expect(find.byType(HighlightedCode), findsOneWidget);
    expect(find.byKey(const ValueKey('code-line-numbers')), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('演示页分类与搜索同行并可按分类筛选', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(
      AlgorithmAssistantApp(
        settings: settings,
        initialLanguage: AppLanguage.en,
      ),
    );
    await tester.pumpAndSettle();

    final search = find.byKey(const ValueKey('demos-search-field'));
    final select = find.byKey(const ValueKey('demos-category-select'));
    expect(search, findsOneWidget);
    expect(select, findsOneWidget);
    expect(
      tester.getCenter(search).dy,
      closeTo(tester.getCenter(select).dy, 1),
    );
    final searchRect = tester.getRect(search);
    final selectRect = tester.getRect(select);
    expect(searchRect.height, closeTo(selectRect.height, 0.01));
    expect(searchRect.top, closeTo(selectRect.top, 0.01));
    expect(searchRect.bottom, closeTo(selectRect.bottom, 0.01));
    expect(searchRect.height, closeTo(44, 0.01));
    final countFinder = find.byKey(const ValueKey('demos-count'));
    expect(countFinder, findsOneWidget);
    expect(tester.getRect(countFinder).right, closeTo(selectRect.right, 0.5));
    expect(
      find.ancestor(
        of: find.byIcon(Icons.expand_more_rounded),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is SizedBox && widget.width == 18 && widget.height == 44,
        ),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    // 搜索框、分类下拉与数量固定在顶部，不随列表滚动移动
    expect(search.hitTestable(), findsOneWidget);
    expect(select.hitTestable(), findsOneWidget);
    expect(countFinder.hitTestable(), findsOneWidget);
    expect(tester.getRect(search).top, closeTo(searchRect.top, 0.01));
    expect(tester.getRect(countFinder).right, closeTo(selectRect.right, 0.5));
    await tester.drag(find.byType(ListView), const Offset(0, 300));
    await tester.pumpAndSettle();
    expect(search.hitTestable(), findsOneWidget);
    expect(tester.getRect(search).top, closeTo(searchRect.top, 0.01));

    await tester.tap(select);
    await tester.pumpAndSettle();
    await tester.tap(find.text(DemoCategory.search.localizedLabel).last);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('demo-card-binary-search')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('demo-card-bubble-sort')), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.tap(select);
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.demosAll).last);
    await tester.pumpAndSettle();
    await tester.enterText(search, 'Bubble');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('demo-card-bubble-sort')), findsOneWidget);
    expect(find.byKey(const ValueKey('demo-card-binary-search')), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('模板页支持同行搜索与分类筛选', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(
      AlgorithmAssistantApp(
        settings: settings,
        initialLanguage: AppLanguage.en,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();

    final search = find.byKey(const ValueKey('templates-search-field'));
    final select = find.byKey(const ValueKey('templates-category-select'));
    expect(search, findsOneWidget);
    expect(select, findsOneWidget);
    expect(
      tester.getCenter(search).dy,
      closeTo(tester.getCenter(select).dy, 1),
    );
    final searchRect = tester.getRect(search);
    final selectRect = tester.getRect(select);
    expect(searchRect.height, closeTo(selectRect.height, 0.01));
    expect(searchRect.top, closeTo(selectRect.top, 0.01));
    expect(searchRect.bottom, closeTo(selectRect.bottom, 0.01));
    expect(searchRect.height, closeTo(44, 0.01));
    final countFinder = find.byKey(const ValueKey('templates-count'));
    expect(countFinder, findsOneWidget);
    expect(tester.getRect(countFinder).right, closeTo(selectRect.right, 0.5));
    expect(tester.takeException(), isNull);

    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    // 搜索框、分类下拉与数量固定在顶部，不随列表滚动移动
    expect(
      find.byKey(const ValueKey('templates-search-field')).hitTestable(),
      findsOneWidget,
    );
    expect(select.hitTestable(), findsOneWidget);
    expect(countFinder.hitTestable(), findsOneWidget);
    expect(tester.getRect(search).top, closeTo(searchRect.top, 0.01));
    expect(tester.getRect(countFinder).right, closeTo(selectRect.right, 0.5));

    await tester.enterText(search, 'Bubble');
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('template-card-bubble-sort')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('template-card-selection-sort')),
      findsNothing,
    );

    await tester.enterText(search, 'not-exist-template');
    await tester.pumpAndSettle();
    expect(find.text(S.templatesEmpty), findsOneWidget);

    await tester.enterText(search, '');
    await tester.pumpAndSettle();
    await tester.tap(select);
    await tester.pumpAndSettle();
    await tester.tap(find.text(DemoCategory.search.localizedLabel).last);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('template-card-binary-search')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('template-card-bubble-sort')),
      findsNothing,
    );
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('二叉搜索树插入新值后保留已有节点并重新布局', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppColors.apply(kDarkPalette);

    await tester.pumpWidget(const MaterialApp(home: BstPage()));
    await tester.pumpAndSettle();

    final field = find.byType(TextField).first;
    final insert = find.widgetWithText(FilledButton, '插入');
    for (final value in ['50', '30', '70', '20', '40', '35', '45']) {
      await tester.enterText(field, value);
      await tester.tap(insert);
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));
      await tester.pump(const Duration(seconds: 4));
    }
    await tester.enterText(field, '');
    await tester.pump();

    for (final value in ['50', '30', '70', '20', '40', '35', '45']) {
      expect(
        find.descendant(of: find.byType(Stack), matching: find.text(value)),
        findsOneWidget,
        reason: '插入后节点 $value 应保留在树中',
      );
    }

    Offset centerOf(String value) => tester.getCenter(
      find.descendant(of: find.byType(Stack), matching: find.text(value)),
    );
    final root = centerOf('50');
    final left = centerOf('30');
    final right = centerOf('70');
    final leftLeft = centerOf('20');
    expect(left.dy, greaterThan(root.dy));
    expect(right.dy, greaterThan(root.dy));
    expect(left.dx, lessThan(root.dx));
    expect(right.dx, greaterThan(root.dx));
    expect(leftLeft.dy, greaterThan(left.dy));
    expect(leftLeft.dx, lessThan(left.dx));
    expect(centerOf('35').dy, greaterThan(centerOf('40').dy));
    expect(centerOf('35').dx, lessThan(centerOf('40').dx));
    expect(tester.takeException(), isNull);
  });

  testWidgets('字典树支持插入、查找、前缀查询与删除单词', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppColors.apply(kDarkPalette);

    await tester.pumpWidget(const MaterialApp(home: TriePage()));
    await tester.pumpAndSettle();

    final field = find.byType(TextField).first;
    final insert = find.widgetWithText(FilledButton, '插入');
    final search = find.widgetWithText(OutlinedButton, '查找');
    final prefix = find.widgetWithText(OutlinedButton, '前缀');
    final delete = find.widgetWithText(OutlinedButton, '删除');
    expect(find.text('e'), findsNothing);

    await tester.enterText(field, 'care');
    await tester.tap(insert);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(
      find.descendant(of: find.byType(Stack), matching: find.text('e')),
      findsOneWidget,
    );

    await tester.enterText(field, 'care');
    await tester.tap(search);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('查找成功'), findsOneWidget);

    await tester.enterText(field, 'ca');
    await tester.tap(prefix);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('前缀 "ca" 存在'), findsOneWidget);

    await tester.enterText(field, 'car');
    await tester.tap(delete);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('单词 car 删除完成'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('B 树支持插入、分裂与查找', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppColors.apply(kDarkPalette);

    await tester.pumpWidget(const MaterialApp(home: BTreePage()));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('初始 B 树由键 10, 20, 30, 40, 50, 60, 70'),
      findsOneWidget,
    );
    final field = find.byType(TextField).first;
    final insert = find.widgetWithText(FilledButton, '插入');
    final search = find.widgetWithText(OutlinedButton, '查找');

    await tester.enterText(field, '25');
    await tester.tap(insert);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('把 25 按序插入叶子节点，得到 [25, 30]。'), findsOneWidget);

    await tester.enterText(field, '80');
    await tester.tap(insert);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('把 80 按序插入叶子节点，得到 [70, 80]。'), findsOneWidget);
    expect(
      find.descendant(of: find.byType(Stack), matching: find.text('60')),
      findsOneWidget,
    );

    await tester.enterText(field, '40');
    await tester.tap(search);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('在节点 [20, 40, 60] 中找到目标 40。'), findsOneWidget);

    await tester.enterText(field, '99');
    await tester.tap(search);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('到达叶子节点 [70, 80]，树中不存在 99。'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('B+ 树支持插入分裂、查找与范围查询', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppColors.apply(kDarkPalette);

    await tester.pumpWidget(const MaterialApp(home: BPlusTreePage()));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('初始 B+ 树由键 10, 20, 30, 40, 50, 60, 70'),
      findsOneWidget,
    );
    final field = find.byType(TextField).first;
    final insert = find.widgetWithText(FilledButton, '插入');
    final search = find.widgetWithText(OutlinedButton, '查找');
    final range = find.widgetWithText(OutlinedButton, '范围查询');

    await tester.enterText(field, '65');
    await tester.tap(insert);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(
      find.textContaining(
        '叶子节点键数超过 3：拆分为 [50, 60] 与 [65, 70]，提升右半首键 65 到父节点，插入完成。',
      ),
      findsOneWidget,
    );

    await tester.enterText(field, '65');
    await tester.tap(search);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('在叶子节点 [65, 70] 中找到键 65。'), findsOneWidget);

    await tester.tap(range);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(
      find.textContaining('范围查询 [20, 60] 完成：共找到 5 个键：20, 30, 40, 50, 60。'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField).at(1), '70');
    await tester.enterText(find.byType(TextField).at(2), '10');
    await tester.tap(range);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.textContaining('范围起点不能大于终点'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('红黑树支持插入、重着色、旋转与查找', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(600, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppColors.apply(kDarkPalette);

    await tester.pumpWidget(const MaterialApp(home: RedBlackTreePage()));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('初始红黑树由键 30, 20, 40, 10, 25, 35, 50'),
      findsOneWidget,
    );
    final field = find.byType(TextField).first;
    final insert = find.widgetWithText(FilledButton, '插入');
    final search = find.widgetWithText(OutlinedButton, '查找');

    await tester.enterText(field, '45');
    await tester.tap(insert);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('插入 45 完成：发生 0 次旋转、3 次重着色'), findsOneWidget);
    expect(
      find.descendant(of: find.byType(Stack), matching: find.text('45')),
      findsOneWidget,
    );

    await tester.enterText(field, '48');
    await tester.tap(insert);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('插入 48 完成：发生 2 次旋转、2 次重着色'), findsOneWidget);

    await tester.enterText(field, '48');
    await tester.tap(search);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('在节点 48 中找到目标 48。'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('布隆过滤器支持查询并识别假阳性', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppColors.apply(kDarkPalette);

    await tester.pumpWidget(const MaterialApp(home: BloomFilterPage()));
    await tester.pumpAndSettle();

    expect(find.textContaining('初始位数组已插入键 12、25、37、48'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, '查询'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('这是一次假阳性（误判）'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'abc');
    await tester.tap(find.widgetWithText(OutlinedButton, '查询'));
    await tester.pump();
    expect(find.text('请输入有效的整数键'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('模板页在 0 宽度首帧不抛出负宽度异常', (WidgetTester tester) async {
    AppColors.apply(kDarkPalette);
    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(
      MaterialApp(
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 0,
            height: 844,
            child: TemplatesPage(settings: settings, onOpenDemo: (_) {}),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    settings.dispose();
  });

  test('力扣题解数据完整：106 题、11 种语言、注解与数据来源', () {
    expect(kLeetCodeProblems.length, 106);
    final ids = kLeetCodeProblems.map((p) => p.id).toSet();
    expect(ids.length, kLeetCodeProblems.length);
    final languages = SettingsController.templateLanguages;
    expect(languages.length, 11);
    for (final problem in kLeetCodeProblems) {
      expect(problem.title.trim(), isNotEmpty);
      expect(problem.titleZh.trim(), isNotEmpty);
      expect(problem.annotationZh.trim(), isNotEmpty);
      expect(problem.annotationEn.trim(), isNotEmpty);
      expect(
        problem.sourceUrl,
        startsWith('https://github.com/freewu/algorithms/blob/main/'),
      );
      expect(problem.codes.length, 11);
      for (final language in languages) {
        expect(
          problem.codes[language]?.trim(),
          isNotEmpty,
          reason: '${problem.id} 缺少 $language 实现',
        );
        expect(problem.lineCountFor(language), greaterThan(0));
      }
    }
    for (final type in LeetCodeType.values) {
      expect(
        kLeetCodeProblems.any((problem) => problem.type == type),
        isTrue,
        reason: '没有任何题目使用类型 ${type.name}',
      );
    }
    final first = kLeetCodeProblems.first;
    expect(first.number, 1);
    expect(first.title, 'Two Sum');
    expect(first.titleZh, '两数之和');
    expect(first.annotationFor(AppLanguage.zhHans), first.annotationZh);
    expect(first.annotationFor(AppLanguage.en), first.annotationEn);
    expect(first.slug, 'two-sum');
    expect(
      first.leetcodeUrlFor(AppLanguage.zhHans),
      'https://leetcode.cn/problems/two-sum/',
    );
    for (final language in const [
      AppLanguage.zhHant,
      AppLanguage.en,
      AppLanguage.ja,
      AppLanguage.es,
    ]) {
      expect(
        first.leetcodeUrlFor(language),
        'https://leetcode.com/problems/two-sum/',
      );
    }
  });

  testWidgets('力扣页支持搜索、查看注解与切换 11 种语言代码', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();

    await tester.tap(find.text(S.navLeetCode));
    await tester.pumpAndSettle();
    expect(find.text(S.leetcodeTitle), findsOneWidget);
    expect(find.text(S.leetcodeSubtitle), findsOneWidget);
    expect(
      find.text(S.leetcodeCount(kLeetCodeProblems.length)),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('leetcode-card-lc-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('leetcode-type-select')), findsOneWidget);
    expect(find.text(LeetCodeType.hashTable.localizedLabel), findsWidgets);
    // 卡片底部只保留算法类型 tag，不再展示“解题注解”“11 种语言”
    expect(find.text(S.leetcodeAnnotation), findsNothing);
    expect(find.textContaining('11 种语言'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('leetcode-type-select')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(LeetCodeType.array.localizedLabel).last);
    await tester.pumpAndSettle();
    final arrayCount = kLeetCodeProblems
        .where((problem) => problem.type == LeetCodeType.array)
        .length;
    expect(arrayCount, greaterThan(0));
    expect(find.text(S.leetcodeCount(arrayCount)), findsOneWidget);
    expect(find.byKey(const ValueKey('leetcode-card-lc-31')), findsOneWidget);
    expect(find.byKey(const ValueKey('leetcode-card-lc-1')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('leetcode-type-select')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.leetcodeAllTypes).last);
    await tester.pumpAndSettle();
    expect(
      find.text(S.leetcodeCount(kLeetCodeProblems.length)),
      findsOneWidget,
    );

    await tester.enterText(
      find.byKey(const ValueKey('leetcode-search-field')),
      'Two Sum',
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leetcode-card-lc-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('leetcode-card-lc-2')), findsNothing);
    expect(find.text(S.leetcodeCount(1)), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('leetcode-card-lc-1')));
    await tester.pumpAndSettle();
    expect(find.text(S.leetcodeCode), findsNothing);
    expect(find.text(S.leetcodeAnnotation), findsOneWidget);
    expect(find.text(S.templatesLanguage), findsNothing);
    expect(find.text(S.templatesCopy), findsOneWidget);
    expect(
      tester.getTopLeft(find.byType(HighlightedCode)).dy,
      lessThan(tester.getTopLeft(find.text(S.leetcodeAnnotation)).dy),
    );
    expect(
      find.text('${S.navLeetCode} · ${LeetCodeType.hashTable.localizedLabel}'),
      findsOneWidget,
    );
    expect(find.text('https://leetcode.cn/problems/two-sum/'), findsOneWidget);
    expect(find.text(S.leetcodeProblemLink), findsOneWidget);
    expect(
      find.textContaining('https://github.com/freewu/algorithms'),
      findsNothing,
    );
    final languageSelect = find.byKey(
      const ValueKey('leetcode-language-select-lc-1-go'),
    );
    expect(languageSelect, findsOneWidget);
    expect(tester.getSize(languageSelect).width, lessThanOrEqualTo(120));
    final copyButton = find.widgetWithText(FilledButton, S.templatesCopy);
    expect(copyButton, findsOneWidget);
    expect(
      tester.getTopLeft(languageSelect).dx,
      lessThan(tester.getTopLeft(copyButton).dx),
    );
    expect(
      tester.getCenter(languageSelect).dy,
      closeTo(tester.getCenter(copyButton).dy, 2),
    );
    expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
    final goCode = tester
        .widget<HighlightedCode>(find.byType(HighlightedCode))
        .code;
    expect(goCode, contains('    // 使用哈希表记录已遍历元素的值与下标'));
    expect(goCode, contains('func twoSum'));

    await tester.tap(languageSelect);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rust').last);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('leetcode-language-select-lc-1-rust')),
      findsOneWidget,
    );
    final rustCode = tester
        .widget<HighlightedCode>(find.byType(HighlightedCode))
        .code;
    expect(rustCode, contains('impl Solution'));
    expect(rustCode, isNot(goCode));
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('力扣原题地址在英文模式走 leetcode.com', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(
      AlgorithmAssistantApp(
        settings: settings,
        initialLanguage: AppLanguage.en,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.navLeetCode));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('leetcode-card-lc-1')));
    await tester.pumpAndSettle();
    expect(find.text('https://leetcode.com/problems/two-sum/'), findsOneWidget);
    expect(find.textContaining('leetcode.cn'), findsNothing);
    final enCode = tester
        .widget<HighlightedCode>(find.byType(HighlightedCode))
        .code;
    expect(
      enCode,
      contains('    // Use a hash map to store previously seen values'),
    );
    expect(enCode, contains('    // Initialize an empty hash map'));
    expect(enCode, contains('func twoSum'));
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  test('模板与力扣置顶按上限持久化并可分别取消', () async {
    final store = _MemorySettingsStore();
    final settings = SettingsController(store: store);
    expect(await settings.toggleTemplatePinned('bubble-sort'), isTrue);
    expect(await settings.toggleTemplatePinned('selection-sort'), isTrue);
    expect(await settings.toggleTemplatePinned('insertion-sort'), isTrue);
    expect(await settings.toggleTemplatePinned('merge-sort'), isFalse);
    expect(await settings.toggleLeetCodePinned('lc-1'), isTrue);
    expect(settings.pinnedTemplates, [
      'bubble-sort',
      'selection-sort',
      'insertion-sort',
    ]);
    expect(settings.pinnedLeetCode, ['lc-1']);
    expect(settings.pinnedDemos, isEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 150));
    expect(
      store.values['pinned_templates'],
      'bubble-sort,selection-sort,insertion-sort',
    );
    expect(store.values['pinned_leetcode'], 'lc-1');

    settings.setPinnedLimit(2);
    expect(settings.pinnedTemplates, ['bubble-sort', 'selection-sort']);
    expect(settings.pinnedLeetCode, ['lc-1']);

    expect(await settings.toggleTemplatePinned('bubble-sort'), isTrue);
    expect(settings.pinnedTemplates, ['selection-sort']);
    await Future<void>.delayed(const Duration(milliseconds: 150));

    final restored = SettingsController(store: store);
    await restored.load();
    expect(restored.pinnedTemplates, ['selection-sort']);
    expect(restored.pinnedLeetCode, ['lc-1']);
    expect(restored.pinnedDemos, isEmpty);
    expect(restored.pinnedLimit, 2);
    restored.dispose();
    settings.dispose();
  });

  testWidgets('模板与力扣卡片可置顶并显示置顶分组', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final store = _MemorySettingsStore();
    final settings = SettingsController(store: store);
    await tester.pumpWidget(AlgorithmAssistantApp(settings: settings));
    await tester.pumpAndSettle();

    await tester.tap(find.text(S.navTemplates));
    await tester.pumpAndSettle();
    expect(find.text(S.templatesPinned), findsNothing);
    await tester.tap(find.byKey(const ValueKey('template-pin-bubble-sort')));
    await tester.pumpAndSettle();
    expect(find.text(S.templatesPinned), findsOneWidget);
    expect(store.values['pinned_templates'], 'bubble-sort');

    await tester.tap(find.text(S.navLeetCode));
    await tester.pumpAndSettle();
    expect(find.text(S.leetcodePinned), findsNothing);
    await tester.tap(find.byKey(const ValueKey('leetcode-pin-lc-1')));
    await tester.pumpAndSettle();
    expect(find.text(S.leetcodePinned), findsOneWidget);
    expect(store.values['pinned_leetcode'], 'lc-1');
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    settings.dispose();
  });

  testWidgets('力扣页在 0 宽度首帧不抛出负宽度异常', (WidgetTester tester) async {
    AppColors.apply(kDarkPalette);
    final settings = SettingsController(store: _MemorySettingsStore());
    await tester.pumpWidget(
      MaterialApp(
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 0,
            height: 844,
            child: LeetCodePage(settings: settings),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    settings.dispose();
  });
}
