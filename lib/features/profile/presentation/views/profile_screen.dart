import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/profile/presentation/views/widgets/profile_body.dart';
import 'package:hungry/features/profile/presentation/views/widgets/profile_bottom_sheet.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProfileBody(),
      backgroundColor: kPrimaryColor,
      bottomSheet: ProfileBottomSheet(),
    );
  }
}
