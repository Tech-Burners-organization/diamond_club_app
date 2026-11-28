/*
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:whatyou_eat/services/token_service.dart';

class SocketService {
  static SocketService? _instance;
  static SocketService get instance => _instance ??= SocketService._();
  SocketService._();

  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  Timer? _reconnectTimer;
  bool _connected = false;
  bool _isConnecting = false;
  bool get isConnected => _connected;

  String _userId = '';
  String? _authToken; // ✅ JWT — query param এর বদলে auth payload-এ পাঠানো হয়

  int _connGen = 0;

  final Map<String, List<Function(dynamic)>> _handlers = {};

  final List<VoidCallback> _reconnectCallbacks = [];

  void addReconnectListener(VoidCallback callback) {
    _reconnectCallbacks.add(callback);
  }

  void removeReconnectListener(VoidCallback callback) {
    _reconnectCallbacks.remove(callback);
  }

  void connect() {
    if (_isConnecting || _connected) {
      print('⚠ Already connecting/connected, skipping...');
      return;
    }

    final token = TokenService.getAccessToken();
    if (token == null || token.isEmpty) {
      print('⚠ No access token found — cannot connect socket');
      return;
    }
    _authToken = token;

    final decoded = TokenService.decodeToken(token);
    _userId = decoded?['id']?.toString() ?? '';

    _doConnect();
  }

  void ensureConnected() {
    if (_connected || _isConnecting) {
      print('🔁 ensureConnected: already connected/connecting, skipping');
      return;
    }
    print('🔁 ensureConnected: not connected — reconnecting now');
    connect();
  }

  void forceReconnect() {
    print('🔄 Force reconnect requested (e.g. app resumed)');
    _closeCurrentConnection();
    connect();
  }

  void _closeCurrentConnection() {
    _reconnectTimer?.cancel();
    _isConnecting = false;
    _connected = false;
    try {
      _subscription?.cancel();
    } catch (e) {
      print('⚠ Error cancelling old subscription: $e');
    }
    _subscription = null;
    try {
      _channel?.sink.close();
    } catch (e) {
      print('⚠ Error closing old channel: $e');
    }
    _channel = null;
  }

  void _doConnect() {
    _closeCurrentConnection();

    // token connect() এ set হয়, কিন্তু forceReconnect() এর মতো path এ
    // token রিফ্রেশ হয়ে থাকতে পারে — তাই সবসময় সর্বশেষ token ব্যবহার করি
    final token = TokenService.getAccessToken();
    if (token == null || token.isEmpty) {
      print('⚠ No access token found on reconnect — aborting');
      return;
    }
    _authToken = token;

    _isConnecting = true;
    final int myGen = ++_connGen;

    print('🔌 Connecting WebSocket (JWT auth) for userId: $_userId');

    try {
      // ✅ userId query param বাদ — auth এখন JWT দিয়ে হবে (CONNECT packet এ)
      final uri = Uri.parse(
        'ws://3.224.168.58:6002/socket.io/?EIO=4&transport=websocket',
      );

      _channel = WebSocketChannel.connect(uri);

      _subscription = _channel!.stream.listen(
            (data) {
          if (myGen != _connGen) return;
          final msg = data.toString();
          print('📨 WS data: $msg');
          _handleMessage(msg);
        },
        onError: (err) {
          if (myGen != _connGen) return;
          print('✗ WS error: $err');
          _onDisconnected();
        },
        onDone: () {
          if (myGen != _connGen) return;
          print('⚠ WS closed');
          _onDisconnected();
        },
        cancelOnError: true,
      );
    } catch (e) {
      print('✗ WebSocket connect error: $e');
      _isConnecting = false;
      _scheduleReconnect();
    }
  }

  void _onDisconnected() {
    _connected = false;
    _isConnecting = false;
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    print('🔄 Reconnecting in 5s...');
    _reconnectTimer = Timer(const Duration(seconds: 5), () {
      _doConnect();
    });
  }

  void _handleMessage(String message) {
    if (message.startsWith('0')) {
      print('✅ EIO open received');
      // ✅ CONNECT packet এর সাথে JWT auth payload পাঠানো হচ্ছে
      final authPayload = jsonEncode({'token': _authToken});
      _channel?.sink.add('40$authPayload');
    } else if (message == '2') {
      _channel?.sink.add('3');
      print('🏓 Pong sent');
    } else if (message.startsWith('44')) {
      // ✅ Socket.IO CONNECT_ERROR — সাধারণত invalid/expired token হলে আসে
      print('✗ Socket auth rejected by server: $message');
      _connected = false;
      _isConnecting = false;
      // ভুল token দিয়ে বারবার reconnect করে লাভ নেই — session invalid ধরে নিচ্ছি
      TokenService.logout();
    } else if (message.startsWith('40')) {
      _connected = true;
      _isConnecting = false;
      print('✅ Socket.IO connected (JWT authenticated)!');

      // ⚠ ব্যাকএন্ড এখন JWT থেকেই userId জানে, তাই এই emit সম্ভবত আর দরকার
      // নেই। ব্যাকএন্ড টিমের সাথে কনফার্ম করে প্রয়োজন না হলে এই ৩ লাইন
      // সরিয়ে দিতে পারেন।
      if (_userId.isNotEmpty) {
        _channel?.sink.add('42["user_join","$_userId"]');
        print('✅ Emitted user_join: $_userId');
      }

      for (final cb in _reconnectCallbacks) {
        cb();
      }
    } else if (message.startsWith('42')) {
      _parseEvent(message);
    } else if (message == '3') {
      // Server pong — ignore
    }
  }

  void _parseEvent(String message) {
    try {
      final jsonStr = message.substring(2);
      final decoded = jsonDecode(jsonStr) as List;
      final eventName = decoded[0] as String;
      final data = decoded.length > 1 ? decoded[1] : null;

      print('🔔 Event: $eventName, data: $data');

      final handlers = _handlers[eventName];
      if (handlers != null && handlers.isNotEmpty) {
        for (final h in List.from(handlers)) {
          h(data);
        }
      } else {
        print('⚠️ No handler: "$eventName"');
      }
    } catch (e) {
      print('⚠ Event parse error: $e');
    }
  }

  void on(String event, Function(dynamic) handler) {
    _handlers[event] ??= [];
    if (!_handlers[event]!.contains(handler)) {
      _handlers[event]!.add(handler);
    }
    print('📌 Handler registered: $event');
  }

  void off(String event, Function(dynamic) handler) {
    _handlers[event]?.remove(handler);
    print('🗑 Handler removed: $event');
  }

  void emit(String event, dynamic data) {
    if (_connected) {
      final payload = jsonEncode(data);
      _channel?.sink.add('42["$event",$payload]');
      print('📤 Emitted: $event → $payload');
    } else {
      print('⚠ Cannot emit "$event" — not connected');
    }
  }

  void disconnect() {
    _reconnectTimer?.cancel();
    _connGen++;
    try {
      _subscription?.cancel();
    } catch (_) {}
    _subscription = null;
    _channel?.sink.close();
    _channel = null;
    _connected = false;
    _isConnecting = false;
    _reconnectCallbacks.clear();
    print('🔌 WebSocket disconnected');
  }
}*/
