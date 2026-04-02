import 'package:dartz/dartz.dart';
import 'package:hungry/core/errors/failure.dart';
import 'package:hungry/core/models/user_model.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserModel?>> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  });
  Future<Either<Failure, UserModel?>> signIn({
    required String email,
    required String password,
  });
  Future<void> signOut();
}
