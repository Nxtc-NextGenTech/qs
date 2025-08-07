import 'dart:convert';
import 'dart:developer';

import 'package:bloc_boilerplate/core/Failure/failure.dart';
import 'package:bloc_boilerplate/core/di/di.dart';
import 'package:bloc_boilerplate/data/models/user_model.dart';
import 'package:bloc_boilerplate/data/repositories/socket_implementation.dart';
import 'package:bloc_boilerplate/domain/services/auth_service.dart';
import 'package:bloc_boilerplate/domain/services/socket_service.dart';
import 'package:bloc_boilerplate/utils/constants.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

@LazySingleton(as: AuthService)
class AuthRepostitory extends AuthService {
  final storage = FlutterSecureStorage();
  final SocketService _socketService = SocketService();

  @override
  Future<Either<MainFailure, UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('${ApiConstants.baseUrl}/login'),
        body: {'email': email, 'password': password},
      );
      if (res.statusCode == 200) {
        final token = json.decode(res.body)['token'];
        await storage.write(key: 'token', value: token);
        // SocketImplementation().connect(token);

        _socketService.connect(token);
        return Right(UserModel(email: email, password: password, token: token));
      }
      log(res.body);
      return Left(MainFailure.clientFailure(msg: "Something error occured"));
    } catch (e) {
      return Left(MainFailure.serverFailure(msg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, UserModel>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}/signup');
      final response = await http.post(
        uri,
        body: {'email': email, 'password': password, "name": name},
      );

      log("Signup Status: ${response.statusCode}");
      log("Signup Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = json.decode(response.body);
        final token = decoded['token'];

        if (token == null) {
          return Left(
            MainFailure.serverFailure(msg: 'Token missing in response'),
          );
        }

        await storage.write(key: 'token', value: token);
        // SocketImplementation().connect(token);
        _socketService.connect(token);
        return Right(UserModel(email: email, password: password, token: token));
      } else {
        return Left(
          MainFailure.clientFailure(
            msg: json.decode(response.body)['message'] ?? "Signup failed",
          ),
        );
      }
    } catch (e, stack) {
      log('Signup Exception', error: e, stackTrace: stack);
      return Left(
        MainFailure.serverFailure(msg: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<MainFailure, bool>> checkUser() async {
    try {
      final token = await storage.read(key: "token");
      if (token == null) {
        return Right(false);
      } else {
        bool hasExpired = JwtDecoder.isExpired(token);

        return Right(!hasExpired);
      }
    } catch (e) {
      return Left(MainFailure.serverFailure(msg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, bool>> logOut() async {
    try {
      await storage.delete(key: "token");
      return Right(true);
    } catch (e) {
      debugPrint(e.toString());
      return Left(MainFailure.clientFailure(msg: e.toString()));
    }
  }
}
