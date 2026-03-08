import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/auth/data/repos/auth_repo.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_states.dart';

class AuthCubit extends Cubit<AuthStates> {
  final AuthRepo authRepo;
  AuthCubit({required this.authRepo}) : super(InitialAuthState());
  Future<void> signUp(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) async {
    final result = await authRepo.signUp(
      name,
      email,
      password,
      confirmPassword,
    );
    result.fold(
      (error) {
        emit(InValidAuthState(erMessage: error.erMessage));
      },
      (user) {
        emit(ValidAuthState(user: user));
      },
    );
  }

  Future<void> login(String password, String email) async {
    final result = await authRepo.login(password, email);
    result.fold(
      (error) {
        emit(InValidAuthState(erMessage: error.erMessage));
      },
      (user) {
        emit(ValidAuthState(user: user));
      },
    );
  }
}
