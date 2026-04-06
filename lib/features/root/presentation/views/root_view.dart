import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/cart/presentation/views/cart_view.dart';
import 'package:hungry/features/home/presentation/views/home_view.dart';
import 'package:hungry/features/profile/presentation/views/profile_screen.dart';
import 'package:hungry/features/root/presentation/manager/cubit/root_cubit.dart';
import 'package:hungry/features/root/presentation/manager/cubit/root_states.dart';

class RootView extends StatelessWidget {
  RootView({super.key});
  List<Widget> pages = [HomeView(), CartView(), Placeholder(), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RootCubit, RootStates>(
      builder: (context, state) {
        int currentIndex = 0;

        if (state is RootUpdatedState) {
          currentIndex = state.index;
        }
        return Scaffold(
          body: pages[currentIndex],
          bottomNavigationBar: SizedBox(
            height: 85.h,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              child: BottomNavigationBar(
                backgroundColor: kPrimaryColor,
                type: BottomNavigationBarType.fixed,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                onTap: (value) {
                  context.read<RootCubit>().getIndex(value);
                },
                currentIndex: currentIndex,
                items: [
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/bottom_nav_bar_assets/home.svg',
                      color: currentIndex == 0
                          ? Colors.white
                          : Color(0xff6A6A6A),
                    ),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(
                      CupertinoIcons.cart,
                      color: currentIndex == 1
                          ? Colors.white
                          : Color(0xff6A6A6A),
                    ),
                    label: '',
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(
                      Icons.local_restaurant_sharp,
                      color: currentIndex == 2
                          ? Colors.white
                          : Color(0xff6A6A6A),
                    ),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/bottom_nav_bar_assets/user_icon.svg',
                      color: currentIndex == 3
                          ? Colors.white
                          : Color(0xff6A6A6A),
                    ),
                    label: '',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
