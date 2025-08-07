part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.checkUser() = _CheckUser;

  const factory AuthEvent.login({
    required String email,
    required String password,
  }) = _Login;

  const factory AuthEvent.signUp({
    required String email,
    required String password,
    required String name,
  }) = _SignUp;

  const factory AuthEvent.logOut() = _LogOut;
}
