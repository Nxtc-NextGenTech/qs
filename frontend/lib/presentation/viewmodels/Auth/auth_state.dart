part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    UserModel? user,
    bool? loading,
    String? error,
    bool? loggedIn,
  }) = _AuthState;

  factory AuthState.initial() =>
      AuthState(loading: false, error: null, user: null, loggedIn: false);
}
