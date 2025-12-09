import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class home_header extends StatelessWidget {
  const home_header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 42.h,
          width: 144.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              width: 1.w,
              color: const Color.fromRGBO(35, 130, 170, 1),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.location_on,
                color: Color.fromRGBO(35, 130, 170, 1),
              ),
              SizedBox(width: 6.w),
              Text(
                "Algiers, 476CP...",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        Row(
          children: [
            Image.asset("assets/png/motorbike.png"),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "Free delivery",
                  style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                ),
                SizedBox(height: 4.h),
                Text(
                  "800da +",
                  style: TextStyle(color: Colors.black, fontSize: 12.sp),
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ],
    );
  }
}
