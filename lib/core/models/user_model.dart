import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String name;
  final String email;
  final String password;
  final String address;
  final String profileImage;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.address,
    required this.profileImage,
  });

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      name: user.displayName ?? 'User',
      email: user.email ?? '',
      password: '',
      address: 'Cairo,eg',
      profileImage: user.photoURL ?? 'assets/profile_img.png',
    );
  }
}
