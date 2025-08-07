part of 'chat_bloc.dart';

@freezed
class ChatState with _$ChatState {
  const factory ChatState({
    List<UserModel>? users,
    List<MessageModel>? message,
    bool? loading,
  }) = _ChatState;

  factory ChatState.initial() =>
      ChatState(users: [], message: [], loading: false);
}
