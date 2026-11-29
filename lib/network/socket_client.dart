import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'socket_config.dart';

class SocketClient {
  Socket? _socket;
  StreamSubscription<String>? _subscription;
  final _buffer = StringBuffer();
  final _incoming = StreamController<Object?>.broadcast();

  Stream<Object?> get messages => _incoming.stream;

  Future<void> connect(SocketConfig config) async {
    if (!config.isConfigured) {
      throw StateError('Socket 未配置');
    }
    await disconnect();
    final socket = await Socket.connect(config.host, config.port);
    _socket = socket;
    _subscription = socket
        .cast<List<int>>()
        .transform(utf8.decoder)
        .listen(_onText, onError: _incoming.addError);
  }

  void send(Object? message) {
    final socket = _socket;
    if (socket == null) {
      throw StateError('Socket 未连接');
    }
    final encoded = jsonEncode(message);
    if (encoded.contains('\n')) {
      throw const FormatException('JSON 正文不能包含换行');
    }
    socket.write('$encoded\n');
  }

  Future<void> disconnect() async {
    await _subscription?.cancel();
    _subscription = null;
    await _socket?.close();
    _socket = null;
    _buffer.clear();
  }

  void _onText(String text) {
    _buffer.write(text);
    final content = _buffer.toString();
    final lines = content.split('\n');
    _buffer
      ..clear()
      ..write(lines.removeLast());
    for (final line in lines) {
      if (line.isEmpty) {
        continue;
      }
      try {
        _incoming.add(jsonDecode(line));
      } on FormatException catch (error, stackTrace) {
        _incoming.addError(error, stackTrace);
      }
    }
  }
}
