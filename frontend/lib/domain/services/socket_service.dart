// services/socket_service.dart
import 'dart:developer';

import 'package:bloc_boilerplate/utils/constants.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

@injectable
class SocketService {
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  io.Socket? _socket;

  void connect(String token) {
    _socket = io.io(
      ApiConstants.socketUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setAuth({'token': token})
          .build(),
    );

    _socket!.connect();

    _socket!.onConnect((_) {
      debugPrint("✅ Connected to socket");
    });

    _socket!.onDisconnect((_) {
      debugPrint("❌ Disconnected");
    });
  }

  void sendMessage({required String to, required String message}) {
    _socket?.emit('chat-message', {'to': to, 'message': message});
  }

  void onMessage(Function(dynamic) callback) {
    log("got a message");
    _socket?.on('chat-message', callback);
  }

  void disconnect() {
    _socket?.disconnect();
  }
}
