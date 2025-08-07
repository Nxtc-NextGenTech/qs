// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:bloc_boilerplate/data/repositories/auth_repostitory.dart'
    as _i486;
import 'package:bloc_boilerplate/data/repositories/chat_repository.dart'
    as _i433;
import 'package:bloc_boilerplate/data/repositories/count_repository.dart'
    as _i813;
import 'package:bloc_boilerplate/domain/services/auth_service.dart' as _i927;
import 'package:bloc_boilerplate/domain/services/chat_service.dart' as _i403;
import 'package:bloc_boilerplate/domain/services/count_service.dart' as _i83;
import 'package:bloc_boilerplate/domain/services/socket_service.dart' as _i926;
import 'package:bloc_boilerplate/presentation/viewmodels/Auth/auth_bloc.dart'
    as _i18;
import 'package:bloc_boilerplate/presentation/viewmodels/Chat/chat_bloc.dart'
    as _i45;
import 'package:bloc_boilerplate/presentation/viewmodels/Count/count_bloc.dart'
    as _i237;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i926.SocketService>(() => _i926.SocketService());
    gh.lazySingleton<_i927.AuthService>(() => _i486.AuthRepostitory());
    gh.lazySingleton<_i403.ChatService>(() => _i433.ChatRepository());
    gh.factory<_i45.ChatBloc>(
      () => _i45.ChatBloc(gh<_i403.ChatService>(), gh<_i926.SocketService>()),
    );
    gh.lazySingleton<_i83.CountService>(() => _i813.CountRepository());
    gh.factory<_i18.AuthBloc>(() => _i18.AuthBloc(gh<_i927.AuthService>()));
    gh.factory<_i237.CountBloc>(() => _i237.CountBloc(gh<_i83.CountService>()));
    return this;
  }
}
