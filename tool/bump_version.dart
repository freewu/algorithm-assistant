import 'dart:io';

/// 同步更新版本号：
///   dart run tool/bump_version.dart 1.1.0       -> pubspec 1.1.0+<旧 build + 1>
///   dart run tool/bump_version.dart 1.1.0+5     -> pubspec 1.1.0+5
///
/// 同时更新 `lib/ui/widgets/ui_kit.dart` 中的 `kAppVersion`。
void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln('用法: dart run tool/bump_version.dart <x.y.z[+build]>');
    exit(64);
  }
  final input = args.single.trim();
  final match = RegExp(r'^(\d+\.\d+\.\d+)(?:\+(\d+))?$').firstMatch(input);
  if (match == null) {
    stderr.writeln('版本号格式无效: $input（应为 x.y.z 或 x.y.z+build）');
    exit(64);
  }
  final semantic = match.group(1)!;
  final explicitBuild = match.group(2);

  final pubspecFile = File('pubspec.yaml');
  if (!pubspecFile.existsSync()) {
    stderr.writeln('未找到 pubspec.yaml，请在项目根目录运行');
    exit(66);
  }
  final pubspec = pubspecFile.readAsStringSync();
  final versionPattern = RegExp(
    r'^version:\s*(\d+\.\d+\.\d+)\+(\d+)\s*$',
    multiLine: true,
  );
  final current = versionPattern.firstMatch(pubspec);
  if (current == null) {
    stderr.writeln('pubspec.yaml 中未找到 version: x.y.z+build');
    exit(65);
  }
  final currentBuild = int.parse(current.group(2)!);
  final build = explicitBuild == null
      ? currentBuild + 1
      : int.parse(explicitBuild);
  final fullVersion = '$semantic+$build';

  final updatedPubspec = pubspec.replaceFirst(
    versionPattern,
    'version: $fullVersion',
  );
  pubspecFile.writeAsStringSync(updatedPubspec);

  final uiKitFile = File('lib/ui/widgets/ui_kit.dart');
  if (uiKitFile.existsSync()) {
    final source = uiKitFile.readAsStringSync();
    final appVersionPattern = RegExp(r"const String kAppVersion = '[^']*';");
    if (!appVersionPattern.hasMatch(source)) {
      stderr.writeln('lib/ui/widgets/ui_kit.dart 中未找到 kAppVersion');
      exit(65);
    }
    uiKitFile.writeAsStringSync(
      source.replaceFirst(
        appVersionPattern,
        "const String kAppVersion = '$semantic';",
      ),
    );
  } else {
    stderr.writeln('未找到 lib/ui/widgets/ui_kit.dart');
    exit(66);
  }

  stdout.writeln('版本号已更新为 $fullVersion（kAppVersion = $semantic）');
}
