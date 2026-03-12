import 'package:dartz/dartz.dart';
import 'package:hungry/core/models/user_model.dart';
import 'package:hungry/features/auth/data/error/failure.dart';

abstract class AuthRepo {
  Future<Either<AuthFailure, UserModel>> login(String password, String email);
  Future<Either<AuthFailure, UserModel>> signUp(
    String name,
    String email,
    String pass,
    String confirmPass,
  );
}
