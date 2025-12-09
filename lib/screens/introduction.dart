
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/Reg&login/login.dart';
import 'package:food_delivery/screens/Reg&login/register.dart';
import 'package:food_delivery/widget/customButton.dart';

class Introduction extends StatefulWidget {
  const Introduction({super.key});

  @override
  State<Introduction> createState() => _IntroductionState();
  
}

class _IntroductionState extends State<Introduction> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Stack(
          children: [
            Positioned(
              width: 540.w,
              height: 360.h,
              top: 506.h,
              left: -75.w,
              child: Image.asset(
                "assets/jpg/3eaf30c05f22357838de456c6debbeb8dc499769.jpg",
              ),
            ),
            Positioned(
              width: 45.39.w,
              height: 38.91.h,
              top: 31.h,
              left: 316.w,
              child: Opacity(
                opacity: .5,
                child: Image.asset(
                  "assets/png/5ce7868e229b9638248498cc3a45cce235c21007.png",
                ),
              ),
            ),

            Positioned(
              width: 33.09.w,
              height: 28.36.h,
              top: 489.h,
              left: 36.w,
              child: Opacity(
                opacity: .8,
                child: Image.asset(
                  "assets/png/5ce7868e229b9638248498cc3a45cce235c21007.png",
                ),
              ),
            ),

            Positioned(
              width: 45.39.w,
              height: 38.91.h,
              top: 385.h,
              left: 360.w,
              child: Opacity(
                opacity: .19,
                child: Image.asset(
                  "assets/png/5ce7868e229b9638248498cc3a45cce235c21007.png",
                ),
              ),
            ),

            Positioned(
              right: 36.w,
              top: 95.h,
              left: 36.w,
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "assets/png/logo2.png",
                      width: 66.w,
                      height: 66.h,
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      "Get your groceries delivered to your home",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w800,
                        fontFamily: "DM Sans",
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      "The best delivery app in town for delivering your daily fresh groceries",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: "DM Sans",
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Center(
                      child: Custombutton(
                          text: "Register",
                          height: 53,
                          width: 190,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Register(),));
                          },
                        ),
                    ),
                    
                
                    SizedBox(height: 20.h),
                      Center(
                        child: Custombutton(
                          text: "Login",
                          height: 53,
                          width: 190,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Login(),));
                          },
                        ),
                      )
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
