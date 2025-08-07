import 'package:bloc/bloc.dart';
import 'package:bloc_boilerplate/data/models/user_model.dart';
import 'package:bloc_boilerplate/domain/services/auth_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthService servive;
  AuthBloc(this.servive) : super(AuthState.initial()) {
    on<_CheckUser>((event, emit) async {
      emit(state.copyWith(loading: true));
      await Future.delayed(const Duration(seconds: 3));
      final result = await servive.checkUser();

      result.fold(
        (e) {
          emit(state.copyWith(user: null, error: e.msg, loading: false));
        },
        (e) {
          emit(state.copyWith(error: null, loading: false, loggedIn: e));
        },
      );
    });

    on<_LogOut>((event, emit) async {
      emit(state.copyWith(loading: true));

      final result = await servive.logOut();

      result.fold(
        (e) {
          emit(state.copyWith(error: e.msg, loading: false));
        },
        (e) {
          emit(
            AuthState(error: null, loggedIn: false, loading: false, user: null),
          );
        },
      );
    });

    on<_SignUp>((event, emit) async {
      emit(state.copyWith(loading: true));

      final result = await servive.signUp(
        email: event.email,
        password: event.password,
        name: event.name,
      );

      result.fold(
        (fail) {
          emit(
            AuthState(
              user: null,
              loading: false,
              error: fail.msg,
              loggedIn: false,
            ),
          );
        },
        (e) async {
          emit(AuthState(user: e, loading: false, error: null, loggedIn: true));
        },
      );
    });

    on<_Login>((event, emit) async {
      emit(state.copyWith(loading: true));

      final result = await servive.login(
        email: event.email,
        password: event.password,
      );

      result.fold(
        (fail) {
          emit(
            AuthState(
              user: null,
              loading: false,
              error: fail.msg,
              loggedIn: false,
            ),
          );
        },
        (e) async {

          emit(AuthState(user: e, loading: false, error: null, loggedIn: true));
        },
      );
    });
  }
}
