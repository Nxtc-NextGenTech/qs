import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:bloc_boilerplate/data/models/chat_model.dart';
import 'package:bloc_boilerplate/data/models/user_model.dart';
import 'package:bloc_boilerplate/domain/services/chat_service.dart';
import 'package:bloc_boilerplate/domain/services/socket_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'chat_event.dart';
part 'chat_state.dart';
part 'chat_bloc.freezed.dart';

@injectable
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatService service;
  final SocketService _socketService;

  ChatBloc(this.service, this._socketService) : super(ChatState.initial()) {
    on<_GetUsers>((event, emit) async {
      emit(state.copyWith(loading: true));
      final result = await service.getUsers();
      emit(
        result.fold(
          ((e) => ChatState(users: [], message: [], loading: false)),
          ((e) => ChatState(users: e, message: [], loading: false)),
        ),
      );
    });

    on<_SendMessege>((event, emit) async {
      final result = await service.sendMessege(
        senderId: event.senderId,
        messege: event.messege,
      );

      result.fold((e) {}, (e) {});
    });

    on<_ReceiveMessageEvent>((event, emit) {
      final msg = MessageModel.fromJson(event.msg);

      // Check for duplicates
      final isDuplicate = state.message?.any((m) => m.id == msg.id) ?? false;

      if (!isDuplicate) {
        final updatedMessages = List<MessageModel>.from(state.message!)
          ..add(msg);
        emit(state.copyWith(message: updatedMessages));
      }
    });

    _socketService.onMessage((data) {
      log("new message $data");
      add(ChatEvent.receiveMessageEvent(msg: data)); // ✅ Correct Freezed usage
    });

    on<_Connect>((event, emit) async {
      final token = await FlutterSecureStorage().read(key: "token");
      _socketService.connect(token!);

      _socketService.onMessage((data) {
        log("✅ new message $data");
        add(ChatEvent.receiveMessageEvent(msg: data));
      });
    });
  }
}
