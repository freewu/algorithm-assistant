import 'dart:io';

/// 使用当前桌面系统的默认浏览器打开外部链接。
///
/// Web 走 `url_opener_web.dart`；移动端返回 false，由调用方复制链接作为降级。
Future<bool> openExternalUrl(String url) async {
  if (Platform.isAndroid || Platform.isIOS) return false;
  try {
    if (Platform.isWindows) {
      await Process.start('cmd', [
        '/c',
        'start',
        '',
        url,
      ], mode: ProcessStartMode.detached);
      return true;
    }
    if (Platform.isMacOS) {
      await Process.start('open', [url], mode: ProcessStartMode.detached);
      return true;
    }
    if (Platform.isLinux) {
      await Process.start('xdg-open', [url], mode: ProcessStartMode.detached);
      return true;
    }
  } catch (_) {
    return false;
  }
  return false;
}
