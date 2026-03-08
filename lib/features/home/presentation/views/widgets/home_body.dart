import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_cubit.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_states.dart';
import 'package:hungry/features/home/presentation/views/widgets/category_scroll_view.dart';
import 'package:hungry/features/home/presentation/views/widgets/custom_hello_user_text.dart';
import 'package:hungry/features/home/presentation/views/widgets/custom_home_appbar.dart';
import 'package:hungry/features/home/presentation/views/widgets/custom_text_form_field_search.dart';
import 'package:hungry/features/product_details/presentation/views/product_details_view.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthStates>(
      builder: (context, state) {
        if (state is InitialAuthState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ValidAuthState) {
          final user = state.user;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: false,
                  floating: false,
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  backgroundColor: Colors.white,
                  toolbarHeight: 120,
                  automaticallyImplyLeading: false,
                  flexibleSpace: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 50.h),
                      CustomHomeAppbar(profileImage: user.profileImage),
                      CustomHelloUserText(userName: user.name),
                      SizedBox(height: 15.h),
                    ],
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      CustomTextFormFieldSearch(),
                      SizedBox(height: 32.h),

                      CategoryScrollView(),
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
                SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailsView(),
                          ),
                        );
                      },
                      child: Card(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            children: [
                              SizedBox(height: 12.h),
                              Image.asset(
                                'assets/home_assets/card_burger_img.png',
                                fit: BoxFit.cover,
                              ),
                              SizedBox(height: 12.h),
                              Align(
                                alignment: AlignmentGeometry.centerLeft,
                                child: Text(
                                  'Cheeseburger',
                                  style: Styles.styleRoboto16.copyWith(
                                    color: Color(0xff3C2F2F),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }, childCount: 10),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: .79,
                    crossAxisSpacing: .9,
                    mainAxisSpacing: .9,
                  ),
                ),
              ],
            ),
          );
        } else if (state is InValidAuthState) {
          return Center(child: Text('Invalid auth'));
        }
        return Center(child: Text('Something Wrong'));
      },
    );
  }
}
