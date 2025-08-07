import 'dart:convert';
import 'dart:developer';

import 'package:bloc_boilerplate/core/Failure/failure.dart';
import 'package:bloc_boilerplate/data/models/chat_model.dart';
import 'package:bloc_boilerplate/data/models/user_model.dart';
import 'package:bloc_boilerplate/domain/services/chat_service.dart';
import 'package:bloc_boilerplate/domain/services/socket_service.dart';
import 'package:bloc_boilerplate/utils/constants.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

@LazySingleton(as: ChatService)
class ChatRepository extends ChatService {
  FlutterSecureStorage storage = FlutterSecureStorage();
  final SocketService _socketService = SocketService();
  @override
  Future<Either<MainFailure, List<MessageModel>>> getChats({
    required String userID,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future<Either<MainFailure, List<UserModel>>> getUsers() async {
    try {
      final token = await storage.read(key: "token");
      if (token == null) {
        return Left(MainFailure.clientFailure(msg: "Please Login Again"));
      }
      final uri = Uri.parse('${ApiConstants.baseUrl}/users');
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);

        List<UserModel> list = [];

        data.map((e) {
          return list.add(UserModel.fromJson(e));
        }).toList();
        return Right(list);
      } else {
        return Left(
          MainFailure.clientFailure(
            msg: json.decode(response.body)['message'] ?? "Signup failed",
          ),
        );
      }
    } catch (e) {
      log(e.toString());
      return Left(MainFailure.clientFailure(msg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, void>> sendMessege({
    required String senderId,
    required String messege,
  }) async {
    log("message");
    try {
      _socketService.sendMessage(to: senderId, message: messege);
      return Right(null);
    } catch (e) {
      log(e.toString());
      return Left(MainFailure.clientFailure(msg: e.toString()));
    }
  }
}
