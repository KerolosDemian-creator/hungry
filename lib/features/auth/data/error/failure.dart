class AuthFailure {
  final String erMessage;

  AuthFailure({required this.erMessage});
}

class WrongPasswordFailure extends AuthFailure {
  WrongPasswordFailure() : super(erMessage: 'Wrong password');
}

class UserNotFoundFailure extends AuthFailure {
  UserNotFoundFailure() : super(erMessage: 'User not found');
}

class EmailAlreadyInUseFailure extends AuthFailure {
  EmailAlreadyInUseFailure() : super(erMessage: 'Email already in use');
}

class WrongAlreadyInUseFailure extends AuthFailure {
  WrongAlreadyInUseFailure()
    : super(erMessage: 'Email Must contain @gmail.com');
}

class WeakPasswordFailure extends AuthFailure {
  WeakPasswordFailure() : super(erMessage: 'Password is too weak');
}

class EmptyEmail extends AuthFailure {
  EmptyEmail() : super(erMessage: 'Email is Empty');
}

class EmptyPassword extends AuthFailure {
  EmptyPassword() : super(erMessage: 'Password is Empty');
}

class Mismatch extends AuthFailure {
  Mismatch() : super(erMessage: 'Password and confirm password do not match');
}

class SomethingWrong extends AuthFailure {
  SomethingWrong() : super(erMessage: 'Something Wrong');
}
