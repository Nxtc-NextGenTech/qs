part of 'chat_bloc.dart';

@freezed
class ChatEvent with _$ChatEvent {
  const factory ChatEvent.getUsers() = _GetUsers;

  const factory ChatEvent.getChats({required String userID}) = _GetChats;

  const factory ChatEvent.sendMessege({
    required String senderId,
    required String messege,
  }) = _SendMessege;

  const factory ChatEvent.receiveMessageEvent({required dynamic msg}) =
      _ReceiveMessageEvent;

  const factory ChatEvent.connect() = _Connect;
}
