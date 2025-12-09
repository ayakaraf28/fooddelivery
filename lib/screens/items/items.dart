import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/home/home.dart';
import 'package:food_delivery/screens/items/itemCards.dart';
import 'package:food_delivery/widget/appBar.dart';
import 'package:food_delivery/widget/bottomNavigationBar.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(8.r),
          child: Stack(
            children: [
              Positioned(
                top: 25.h,
                left: -20.w,
                child: customAppbar(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Home()),
                    );
                  },
                ),
              ),
              Positioned(
                width: 478.w,
                height: 45.h,
                top: 83.h,
                left: -1.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "All",
                      style: TextStyle(
                        color: Color.fromRGBO(35, 130, 170, 1),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    Text("Spicy"),
                    Text("Fruits"),
                    Text("Sweet"),
                    Text("Kitchen"),
                  ],
                ),
              ),
              Positioned(
                width: 390.w,
                height: 24.h,
                top: 126.h,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(7, 193, 70, 1),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(2.r),
                    child: Text(
                      textAlign: TextAlign.center,
                      "You are online now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                width: 342.w,
                height: 800.h,
                top: 150.h,
                left: 24.w,
                child: Itemcards(),
              ),
              Bottomnavigationbar(),
            ],
          ),
        ),
      ),
    );
  }
}
