import 'dart:async';
import 'dart:io';

/// 本地静态预览官网 `docs/`。
///
/// 用法：`just website [port]`（等价于 `dart tool/serve_docs.dart [port]`，默认 8080）
Future<void> main(List<String> args) async {
  final port = args.isEmpty ? 8080 : int.tryParse(args.first);
  if (port == null || port < 1 || port > 65535) {
    stderr.writeln('Invalid port: ${args.first}');
    exitCode = 64;
    return;
  }

  final root = Directory('docs').absolute;
  if (!root.existsSync()) {
    stderr.writeln('Directory not found: ${root.path}');
    exitCode = 66;
    return;
  }

  final HttpServer server;
  try {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  } on SocketException catch (error) {
    stderr.writeln('Failed to bind 127.0.0.1:$port: ${error.message}');
    exitCode = 1;
    return;
  }

  stdout.writeln('Website preview: http://127.0.0.1:$port/');
  stdout.writeln('Serving: ${root.path}');
  stdout.writeln('Press Ctrl+C to stop.');

  await for (final request in server) {
    unawaited(_handle(request, root));
  }
}

Future<void> _handle(HttpRequest request, Directory root) async {
  final response = request.response;
  try {
    if (request.method != 'GET' && request.method != 'HEAD') {
      response.statusCode = HttpStatus.methodNotAllowed;
      response.headers.set(HttpHeaders.allowHeader, 'GET, HEAD');
      response.write('405 Method Not Allowed');
      await response.close();
      return;
    }

    final String decoded;
    try {
      decoded = Uri.decodeComponent(request.uri.path);
    } catch (_) {
      response.statusCode = HttpStatus.badRequest;
      response.write('400 Bad Request');
      await response.close();
      return;
    }

    var segments = decoded.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.any((s) => s == '..' || s.contains('\\'))) {
      response.statusCode = HttpStatus.forbidden;
      response.write('403 Forbidden');
      await response.close();
      return;
    }
    if (segments.isEmpty) segments = ['index.html'];

    var file = File([root.path, ...segments].join(Platform.pathSeparator));
    if (!file.existsSync() && Directory(file.path).existsSync()) {
      file = File([file.path, 'index.html'].join(Platform.pathSeparator));
    }

    if (!file.existsSync()) {
      response.statusCode = HttpStatus.notFound;
      response.headers.set(
        HttpHeaders.contentTypeHeader,
        'text/plain; charset=utf-8',
      );
      response.write('404 Not Found');
      await response.close();
      return;
    }

    final bytes = await file.readAsBytes();
    response.statusCode = HttpStatus.ok;
    response.headers.set(HttpHeaders.contentTypeHeader, _mimeType(file.path));
    response.headers.set(HttpHeaders.cacheControlHeader, 'no-cache');
    response.contentLength = bytes.length;
    if (request.method != 'HEAD') {
      response.add(bytes);
    }
    await response.close();
  } catch (error) {
    try {
      response.statusCode = HttpStatus.internalServerError;
      response.write('500 Internal Server Error');
      await response.close();
    } catch (_) {
      // 连接已断开，忽略。
    }
  }
}

String _mimeType(String path) {
  final lower = path.toLowerCase();
  final dot = lower.lastIndexOf('.');
  final ext = dot < 0 ? '' : lower.substring(dot + 1);
  switch (ext) {
    case 'html':
    case 'htm':
      return 'text/html; charset=utf-8';
    case 'css':
      return 'text/css; charset=utf-8';
    case 'js':
    case 'mjs':
      return 'text/javascript; charset=utf-8';
    case 'json':
      return 'application/json; charset=utf-8';
    case 'txt':
      return 'text/plain; charset=utf-8';
    case 'svg':
      return 'image/svg+xml';
    case 'png':
      return 'image/png';
    case 'jpg':
    case 'jpeg':
      return 'image/jpeg';
    case 'webp':
      return 'image/webp';
    case 'gif':
      return 'image/gif';
    case 'ico':
      return 'image/x-icon';
    case 'woff':
      return 'font/woff';
    case 'woff2':
      return 'font/woff2';
    case 'xml':
      return 'application/xml; charset=utf-8';
    default:
      return 'application/octet-stream';
  }
}
