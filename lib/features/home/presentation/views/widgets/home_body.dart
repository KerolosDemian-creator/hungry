import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_cubit.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_state.dart';
import 'package:hungry/features/home/presentation/manager/cubit/get_all_products/get_all_products_cubit.dart';
import 'package:hungry/features/home/presentation/manager/cubit/get_all_products/get_all_products_states.dart';
import 'package:hungry/features/home/presentation/views/widgets/category_scroll_view.dart';
import 'package:hungry/features/home/presentation/views/widgets/custom_hello_user_text.dart';
import 'package:hungry/features/home/presentation/views/widgets/custom_home_appbar.dart';
import 'package:hungry/features/home/presentation/views/widgets/custom_text_form_field_search.dart';
import 'package:hungry/features/home/presentation/views/widgets/product_item.dart';
import 'package:hungry/features/product_details/presentation/views/product_details_view.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              if (state is AuthInitial) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is AuthSuccess) {
                final user = state.user;
                return SliverAppBar(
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
                );
              } else if (state is AuthFailure) {
                return SliverToBoxAdapter(
                  child: Center(child: Text('Invalid auth')),
                );
              }
              return SliverToBoxAdapter(
                child: Center(child: Text('Something Wrong')),
              );
            },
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
          BlocBuilder<GetAllProductsCubit, GetAllProductsStates>(
            builder: (context, state) {
              if (state is GetAllProductsSuccessState) {
                return SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final product = state.products[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailsView(),
                          ),
                        );
                      },
                      child: ProductItem(
                        productName: product.name,
                        productImage: product.image,
                        productRating: product.rating,
                        id: product.id,
                        productPrice: product.price,
                      ),
                    );
                  }, childCount: state.products.length),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: .71,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                );
              } else if (state is GetAllProductsFailureState) {
                return SliverToBoxAdapter(
                  child: Center(child: Text(state.errMessage)),
                );
              } else {
                return SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
