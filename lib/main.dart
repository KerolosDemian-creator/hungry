import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/api/api_service.dart';
import 'package:hungry/features/auth/data/repos/auth_repo_imp.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_cubit.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_cubit.dart';
import 'package:hungry/features/check_out/data/repos/firestore_imp.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/firestore_cubit/firestore_cubit.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/payment_method/payment_cubit.dart';
import 'package:hungry/features/home/data/home_repo/home_repo_imp.dart';
import 'package:hungry/features/home/presentation/manager/cubit/get_all_products/get_all_products_cubit.dart';
import 'package:hungry/features/product_details/presentation/manager/slider_cubit/slider_cubit.dart';
import 'package:hungry/features/root/presentation/manager/cubit/root_cubit.dart';
import 'package:hungry/features/splash/presentation/views/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit(authRepo: AuthRepoImp())),
        BlocProvider(
          create: (context) => FirestoreCubit(firestoreRepo: FirestoreImp()),
        ),

        BlocProvider(create: (context) => RootCubit()),
        BlocProvider(create: (context) => SliderCubit()),
        BlocProvider(create: (context) => PaymentCubit()),
        BlocProvider(create: (context) => CartCubit()),

        BlocProvider(
          create: (context) => GetAllProductsCubit(
            homeRepo: HomeRepoImp(apiService: ApiService(dio: Dio())),
          )..getAllProducts(),
        ),
      ],
      child: const Hungry(),
    ),
  );
}

class Hungry extends StatelessWidget {
  const Hungry({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          theme: ThemeData(scaffoldBackgroundColor: Colors.white),
          home: SplashView(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
