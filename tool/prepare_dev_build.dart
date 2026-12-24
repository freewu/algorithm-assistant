import 'dart:io';

/// 运行 `just dev` 前自检 Dart 增量编译缓存，避免「最新提交没有被编译」。
///
/// Flutter 会把增量编译产物缓存在两处：
///   - `build/*.cache.dill.track.dill`（常驻前端编译器的增量 dill）
///   - `.dart_tool/flutter_build/<hash>/`（flutter_build 各 target 的 stamp 与产物）
///
/// 正常情况 Flutter 会按输入文件变化自动重建，但增量缓存偶尔会落后于源码，
/// 导致刚拉取/提交的代码没有进入本次构建。这里比对源码与缓存的时间戳：
/// 只要最新源码比某份缓存更新，就清理这份过期缓存，强制下一次运行完整重编译；
/// 没有新提交时不做任何清理，`just dev` 依旧走增量编译。
///
/// 用法：
///   dart tool/prepare_dev_build.dart         # 仅清理过期缓存
///   dart tool/prepare_dev_build.dart --all   # 无条件清理全部 Dart 编译缓存
void main(List<String> args) {
  final force = args.contains('--all') || args.contains('-a');
  final root = Directory.current;
  final newestSource = _newestSourceTime(root);
  final details = <String>[];

  try {
    if (force) {
      details.addAll(_purgeAll(root));
    } else {
      details.addAll(_purgeStale(root, newestSource));
    }
  } catch (error) {
    // 清理失败不应阻塞开发运行，只给出提示。
    stderr.writeln('[prepare_dev_build] 清理编译缓存时出错，已忽略：$error');
    return;
  }

  if (details.isEmpty) {
    stdout.writeln('[prepare_dev_build] 增量编译缓存有效，跳过清理。');
  } else {
    stdout.writeln(
      '[prepare_dev_build] 已清理 ${details.length} 项过期编译缓存，'
      '本次运行会重新编译最新代码：',
    );
    for (final item in details) {
      stdout.writeln('  - $item');
    }
  }
}

/// 项目最新源码时间：只统计会进入 Dart 编译产物的输入（lib / assets / web / pubspec.yaml）。
DateTime _newestSourceTime(Directory root) {
  var newest = DateTime.fromMillisecondsSinceEpoch(0);
  void consider(FileSystemEntity entity) {
    try {
      final stat = entity.statSync();
      if (stat.modified.isAfter(newest)) {
        newest = stat.modified;
      }
    } catch (_) {
      // 忽略读取失败的条目（例如符号链接失效）。
    }
  }

  for (final path in <String>['lib', 'assets', 'web']) {
    final dir = Directory('${root.path}/$path');
    if (!dir.existsSync()) continue;
    for (final entity in dir.listSync(recursive: true, followLinks: false)) {
      if (entity is File) consider(entity);
    }
  }
  for (final name in <String>['pubspec.yaml', 'pubspec.lock']) {
    final file = File('${root.path}/$name');
    if (file.existsSync()) consider(file);
  }
  return newest;
}

List<String> _purgeStale(Directory root, DateTime newestSource) {
  final details = <String>[];

  final buildDir = Directory('${root.path}/build');
  if (buildDir.existsSync()) {
    for (final entity in buildDir.listSync()) {
      if (entity is! File) continue;
      if (!entity.path.endsWith('.cache.dill.track.dill')) continue;
      if (_lastModified(entity).isBefore(newestSource)) {
        entity.deleteSync();
        details.add('build/${_baseName(entity.path)}');
      }
    }
  }

  final cacheRoot = Directory('${root.path}/.dart_tool/flutter_build');
  if (cacheRoot.existsSync()) {
    for (final entity in cacheRoot.listSync()) {
      if (entity is! Directory) continue;
      if (_newestIn(entity).isBefore(newestSource)) {
        entity.deleteSync(recursive: true);
        details.add('.dart_tool/flutter_build/${_baseName(entity.path)}');
      }
    }
  }

  return details;
}

List<String> _purgeAll(Directory root) {
  final details = <String>[];

  final buildDir = Directory('${root.path}/build');
  if (buildDir.existsSync()) {
    for (final entity in buildDir.listSync()) {
      if (entity is! File) continue;
      if (!entity.path.endsWith('.cache.dill.track.dill')) continue;
      entity.deleteSync();
      details.add('build/${_baseName(entity.path)}');
    }
  }

  final cacheRoot = Directory('${root.path}/.dart_tool/flutter_build');
  if (cacheRoot.existsSync()) {
    for (final entity in cacheRoot.listSync()) {
      if (entity is! Directory) continue;
      entity.deleteSync(recursive: true);
      details.add('.dart_tool/flutter_build/${_baseName(entity.path)}');
    }
  }

  return details;
}

DateTime _lastModified(FileSystemEntity entity) {
  try {
    return entity.statSync().modified;
  } catch (_) {
    return DateTime.fromMillisecondsSinceEpoch(0);
  }
}

DateTime _newestIn(Directory dir) {
  var newest = _lastModified(dir);
  try {
    for (final entity in dir.listSync(recursive: true, followLinks: false)) {
      final modified = _lastModified(entity);
      if (modified.isAfter(newest)) newest = modified;
    }
  } catch (_) {
    // 忽略读取失败的条目。
  }
  return newest;
}

String _baseName(String path) {
  final normalized = path.replaceAll('\\', '/');
  final index = normalized.lastIndexOf('/');
  return index < 0 ? normalized : normalized.substring(index + 1);
}
