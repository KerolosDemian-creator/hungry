import 'package:hungry/core/models/user_model.dart';

class AuthStates {}

class InitialAuthState extends AuthStates {}

class ValidAuthState extends AuthStates {
  final UserModel user;

  ValidAuthState({required this.user});
}

class InValidAuthState extends AuthStates {
  final String erMessage;

  InValidAuthState({required this.erMessage});
}
