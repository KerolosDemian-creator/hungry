import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hungry/core/errors/failure.dart';
import 'package:hungry/core/models/user_model.dart';
import 'package:hungry/features/auth/data/repos/auth_repo.dart';

class AuthRepoImp implements AuthRepo {
  final _auth = FirebaseAuth.instance;

  @override
  Future<Either<Failure, UserModel?>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return left(ServerFailure(errMessage: "Failed to get Firebase user."));
      }

      final userModel = UserModel.fromFirebaseUser(firebaseUser);
      return right(userModel);
    } on FirebaseAuthException catch (e) {
      return left(ServerFailure(errMessage: _handleAuthError(e.code)));
    } catch (e) {
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel?>> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return left(ServerFailure(errMessage: "Failed to get Firebase user."));
      }

      await firebaseUser.updateDisplayName(name); // ✅
      await firebaseUser.reload(); // ✅ أضف السطر ده
      final updatedUser = _auth.currentUser!; // ✅ أضف السطر ده
      final userModel = UserModel.fromFirebaseUser(
        updatedUser,
      ); // ✅ غير firebaseUser لـ updatedUser
      return right(userModel);
    } on FirebaseAuthException catch (e) {
      return left(ServerFailure(errMessage: _handleAuthError(e.code)));
    } catch (e) {
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // ✅ دالة لترجمة أكواد الأخطاء لرسائل واضحة
  String _handleAuthError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'This email is already registered. Please sign in.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      default:
        return 'An error occurred. Please try again.';
    }
  }
}
