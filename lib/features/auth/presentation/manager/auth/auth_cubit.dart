import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/auth/data/repos/auth_repo.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  AuthCubit({required this.authRepo}) : super(AuthInitial());
  Future<void> signIn({required String password, required String email}) async {
    emit(AuthLoading());
    final result = await authRepo.signIn(email: email, password: password);
    result.fold(
      (failure) {
        emit(AuthFailure(failure.errMessage));
      },
      (user) {
        if (user != null) {
          emit(AuthSuccess(user));
        } else {
          emit(AuthFailure('User not found'));
        }
      },
    );
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    emit(AuthLoading());

    final result = await authRepo.signUp(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );

    result.fold((failure) => emit(AuthFailure(failure.errMessage)), (user) {
      if (user != null) {
        emit(AuthSuccess(user));
      } else {
        emit(AuthFailure('Failed to create account'));
      }
    });
  }

  void logout() async {
    await authRepo.signOut();
    emit(AuthInitial());
  }
}
