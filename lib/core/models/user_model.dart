class UserModel {
  final String name;
  final String email;
  final String password;
  final String address;
  final String profileImage;

  UserModel({
    this.name = 'Rich Sonic',
    required this.email,
    required this.password,
    this.address = 'Cairo,eg',
    this.profileImage = 'assets/profile_img.png',
  });
}
