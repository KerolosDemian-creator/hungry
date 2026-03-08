class Failure {
  final String erMessage;

  Failure({required this.erMessage});
}

class WrongPasswordFailure extends Failure {
  WrongPasswordFailure() : super(erMessage: 'Wrong password');
}

class UserNotFoundFailure extends Failure {
  UserNotFoundFailure() : super(erMessage: 'User not found');
}

class EmailAlreadyInUseFailure extends Failure {
  EmailAlreadyInUseFailure() : super(erMessage: 'Email already in use');
}

class WrongAlreadyInUseFailure extends Failure {
  WrongAlreadyInUseFailure()
    : super(erMessage: 'Email Must contain @gmail.com');
}

class WeakPasswordFailure extends Failure {
  WeakPasswordFailure() : super(erMessage: 'Password is too weak');
}

class EmptyEmail extends Failure {
  EmptyEmail() : super(erMessage: 'Email is Empty');
}

class EmptyPassword extends Failure {
  EmptyPassword() : super(erMessage: 'Password is Empty');
}

class Mismatch extends Failure {
  Mismatch() : super(erMessage: 'Password and confirm password do not match');
}

class SomethingWrong extends Failure {
  SomethingWrong() : super(erMessage: 'Something Wrong');
}
