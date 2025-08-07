import 'package:bloc_boilerplate/core/Failure/failure.dart';
import 'package:bloc_boilerplate/data/models/user_model.dart';
import 'package:dartz/dartz.dart';

abstract class AuthService {
  Future<Either<MainFailure, UserModel>> signUp({
    required String email,
    required String password,
    required String name,
  });
  Future<Either<MainFailure, UserModel>> login({
    required String email,
    required String password,
  });

  Future<Either<MainFailure, bool>> checkUser();

  Future<Either<MainFailure, bool>> logOut();
}
