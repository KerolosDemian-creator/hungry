import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/profile/presentation/views/widgets/profile_action_button.dart';

class ProfileBottomSheet extends StatelessWidget {
  const ProfileBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      width: double.infinity,
      height: 80.h,
      child: Row(
        children: [
          Expanded(
            child: ProfileActionButton(
              textButton: Text(
                'Edit Profile',
                style: Styles.styleRoboto16.copyWith(color: Colors.white),
              ),
              icon: Icon(Icons.edit, color: Colors.white),
              containerColor: kPrimaryColor,
              borderColor: kPrimaryColor,
            ),
          ),
          SizedBox(width: 20.w),
          Expanded(
            child: ProfileActionButton(
              textButton: Text(
                'Log Out',
                style: Styles.styleRoboto16.copyWith(color: kPrimaryColor),
              ),
              icon: Icon(Icons.logout, color: kPrimaryColor),
              containerColor: Colors.white,
              borderColor: kPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
