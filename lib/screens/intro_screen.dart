import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled15/core/utilits/app_routes.dart';
import 'package:untitled15/core/utilits/app_style.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Image.asset('assets/images/intro_images.png',width: 245.w,height: 263.h,),
          SizedBox(height: 181.h,),
          Text('Task Management &To-Do List',style: AppStyle.blackBold24 ,),
          SizedBox(height: 20.h,),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Text(
          'This productive tool is designed to help you better manage your task project-wise conveniently!',
          style: AppStyle.blackReg14,
          textAlign: TextAlign.center,
        ),
      ),
          SizedBox(height: 40.h,),
          SizedBox(
            width: 331.w,
            height: 52.h,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.home);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade800,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Let’s Start',
                    style:AppStyle.whiteBold19
                  ),
                Image.asset('assets/icons/arrow_left.png')
                ],
              ),
            ),
          ),

        ],
      ),
    ) ;
  }
}
