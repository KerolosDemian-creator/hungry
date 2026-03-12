import 'package:dartz/dartz.dart';
import 'package:hungry/core/models/user_model.dart';
import 'package:hungry/features/auth/data/error/failure.dart';
import 'package:hungry/features/auth/data/repos/auth_repo.dart';

class AuthRepoImp implements AuthRepo {
  @override
  Future<Either<AuthFailure, UserModel>> login(
    String name,
    String email,
  ) async {
    try {
      // مثال بسيط: دائماً فشل لتجربة
      return left(UserNotFoundFailure());
    } catch (e) {
      return left(UserNotFoundFailure());
    }
  }

  @override
  Future<Either<AuthFailure, UserModel>> signUp(
    String name,
    String email,
    String pass,
    String confirmPass,
  ) async {
    // طباعة debug لأي إدخال
    print(
      'SignUp Input -> Name: $name, Email: $email, Pass: $pass, Confirm: $confirmPass',
    );

    // شرط نجاح مبسط لتأكيد الانتقال للـ HomeView
    if (name.isNotEmpty &&
        email.isNotEmpty &&
        pass.isNotEmpty &&
        confirmPass == pass) {
      print('SignUp Success ✅');
      return right(UserModel(name: name, email: email, password: pass));
    } else {
      // التفصيل لكل حالة فشل
      if (name.isEmpty) {
        print('SignUp Failed: Name is empty ❌');
        return left(UserNotFoundFailure());
      } else if (email.isEmpty) {
        print('SignUp Failed: Email is empty ❌');
        return left(EmptyEmail());
      } else if (!email.contains('@gmail.com')) {
        print('SignUp Failed: Email must contain @gmail.com ❌');
        return left(WrongAlreadyInUseFailure());
      } else if (pass.isEmpty) {
        print('SignUp Failed: Password is empty ❌');
        return left(EmptyPassword());
      } else if (pass.length < 6) {
        print('SignUp Failed: Password too short ❌');
        return left(WeakPasswordFailure());
      } else if (confirmPass != pass) {
        print('SignUp Failed: Password and Confirm do not match ❌');
        return left(Mismatch());
      } else {
        print('SignUp Failed: Something went wrong ❌');
        return left(SomethingWrong());
      }
    }
  }
}
