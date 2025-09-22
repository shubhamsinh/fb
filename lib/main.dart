import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mis/core/theme/app_colors.dart';
import 'package:mis/features/auth/presentation/screens/login_screen.dart';
import 'package:mis/features/dashboard/logic/cubits/dashboard_cubit/dashboard_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardCubit(),
      child: GetMaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
          // useMaterial3: false,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
