import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/location.dart';
import 'package:food_delivery/widget/customButton.dart';

class Checkoutbar extends StatefulWidget {
  const Checkoutbar({super.key});

  @override
  State<Checkoutbar> createState() => _CheckoutbarState();
}

class _CheckoutbarState extends State<Checkoutbar> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          width: 390.w,
          height: 109.h,
          top: 671.h,
          child: Container(
            color: Color(0xFFE9F5FA),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total price",
                      style: TextStyle(color: Colors.black, fontSize: 12.sp),
                    ),

                    Text(
                      // product["price"],
                      "price",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Custombutton(
                  text: "Checkout",
                  width: 211.w,
                  height: 53.h,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Location()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
