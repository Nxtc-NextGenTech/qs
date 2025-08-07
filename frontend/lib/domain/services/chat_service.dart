import 'package:bloc_boilerplate/core/Failure/failure.dart';
import 'package:bloc_boilerplate/data/models/chat_model.dart';
import 'package:bloc_boilerplate/data/models/user_model.dart';
import 'package:dartz/dartz.dart';

abstract class ChatService {
  Future<Either<MainFailure, List<UserModel>>> getUsers();
  Future<Either<MainFailure, List<MessageModel>>> getChats({
    required String userID,
  });
  Future<Either<MainFailure, void>> sendMessege({
    required String senderId,
    required String messege,
  });

}
