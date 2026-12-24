import 'dart:convert';
import 'dart:io';

/// 本地开发运行入口：未指定设备时默认运行当前系统对应的桌面平台应用。
///
/// - Windows -> `-d windows`，macOS -> `-d macos`，Linux -> `-d linux`；
/// - 指定移动端设备（Android / iOS）时自动使用 `lib/main_mobile.dart` 入口，
///   避免引入桌面托盘相关的 FFI 依赖；
/// - 其它平台（Windows / macOS / Linux / Web）使用 `lib/main.dart`。
Future<void> main(List<String> args) async {
  final requested = args.isEmpty ? '' : args.first.trim();
  final device = requested.isEmpty ? _hostPlatformDevice() : requested;
  final target = _resolveTarget(device);
  stdout.writeln('[dev] 运行平台设备：$device，入口：$target');

  final flutterArgs = <String>[
    'run',
    '-d',
    device,
    '--target',
    target,
    ...args.skip(1),
  ];
  final process = await Process.start(
    'flutter',
    flutterArgs,
    mode: ProcessStartMode.inheritStdio,
    runInShell: Platform.isWindows,
  );
  final code = await process.exitCode;
  if (code != 0) exitCode = code;
}

String _hostPlatformDevice() {
  if (Platform.isWindows) return 'windows';
  if (Platform.isMacOS) return 'macos';
  if (Platform.isLinux) return 'linux';
  return 'chrome';
}

String _resolveTarget(String device) {
  // 默认桌面平台直接使用桌面入口，无需查询设备列表。
  if (device == 'windows' || device == 'macos' || device == 'linux') {
    return 'lib/main.dart';
  }
  final targetPlatform = _lookupTargetPlatform(device);
  if (targetPlatform != null &&
      (targetPlatform.startsWith('android') ||
          targetPlatform.startsWith('ios'))) {
    return 'lib/main_mobile.dart';
  }
  return 'lib/main.dart';
}

String? _lookupTargetPlatform(String device) {
  try {
    final result = Process.runSync('flutter', const [
      'devices',
      '--machine',
    ], runInShell: Platform.isWindows);
    if (result.exitCode != 0) return null;
    final decoded = jsonDecode(result.stdout.toString());
    if (decoded is! List) return null;
    for (final item in decoded) {
      if (item is Map && item['id'] == device) {
        final platform = item['targetPlatform'];
        return platform is String ? platform : null;
      }
    }
  } catch (_) {
    // 设备查询失败时回退到桌面/Web 入口。
  }
  return null;
}
