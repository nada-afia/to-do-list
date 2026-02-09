import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled15/screens/home_screen.dart';
import 'package:untitled15/screens/intro_screen.dart';

import 'core/utilits/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.intro,
          routes: {
            AppRoutes.home: (context) =>HomeScreen(),
            AppRoutes.intro: (context) =>IntroScreen(),
          },
        );
      },
    );
  }
}
