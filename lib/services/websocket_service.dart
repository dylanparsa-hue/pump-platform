import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'auth_service.dart';
import 'api_client.dart';

typedef WsEventCallback = void Function(String event, Map<String, dynamic> data);

class WebSocketService {
  static final WebSocketService _instance = WebSocketService._internal();
  factory WebSocketService() => _instance;
  WebSocketService._internal();

  WebSocketChannel? _channel;
  final List<WsEventCallback> _listeners = [];
  Timer? _pingTimer;
  bool _connected = false;

  static const String _wsUrl = String.fromEnvironment('WS_URL', defaultValue: 'ws://localhost:8000');

  Future<void> connect() async {
    if (_connected) return;
    final token = await AuthService.getAccessToken();
    if (token == null) return;

    final uri = Uri.parse('$_wsUrl/ws?token=$token');
    _channel = WebSocketChannel.connect(uri);
    _connected = true;

    _channel!.stream.listen(
      _onMessage,
      onDone: _onDisconnect,
      onError: (_) => _onDisconnect(),
    );

    _pingTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _send({'event': 'ping'});
    });
  }

  void _onMessage(dynamic raw) {
    try {
      final msg = json.decode(raw as String) as Map<String, dynamic>;
      final event = msg['event'] as String?;
      final data = msg['data'] as Map<String, dynamic>? ?? {};
      if (event != null && event != 'pong') {
        for (final cb in _listeners) {
          cb(event, data);
        }
      }
    } catch (_) {}
  }

  void _onDisconnect() {
    _connected = false;
    _pingTimer?.cancel();
    // Reconnect after 5s
    Future.delayed(const Duration(seconds: 5), connect);
  }

  void _send(Map<String, dynamic> msg) {
    try {
      _channel?.sink.add(json.encode(msg));
    } catch (_) {}
  }

  void addListener(WsEventCallback callback) => _listeners.add(callback);
  void removeListener(WsEventCallback callback) => _listeners.remove(callback);

  void dispose() {
    _pingTimer?.cancel();
    _channel?.sink.close();
    _connected = false;
  }
}
