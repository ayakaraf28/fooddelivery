import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/items/items.dart';
import 'package:food_delivery/widget/appBar.dart';

class Productinfo extends StatefulWidget {
  final Map<String, dynamic> product;
  const Productinfo({super.key, required this.product});

  @override
  State<Productinfo> createState() => _ProductinfoState();
}

class _ProductinfoState extends State<Productinfo> {
  List<Map<String, dynamic>> Product = [
    {
      "image": "assets/jpg/9f712e75f8787fb65fff5aefd4bc79c82de20dae.jpg",
      "price": "480da",
      "oldPrice": "630da",
      "title": " Nutella Chooclate",
    },
    {
      "image": "assets/jpg/739c20314bae7aabef1a4f5c99e01970f3f7df4d.jpg",
      "price": "110da",
      "oldPrice": "195da",
      "title": "Prince Biscuit",
    },
    {
      "image": "assets/jpg/fb238e884878170f7bbf354c122966f16237af94.jpg",
      "price": "315da",
      "oldPrice": "630da",
      "title": "Bell karmen lopu",
    },
    {
      "image": "assets/jpg/db787b4fff6f4948382a5ec42b49ef4ae00770e3.jpg",
      "price": "100da",
      "oldPrice": "140da",
      "title": "Danone Yogurt",
    },
    {
      "image": "assets/png/caa4d051eab64e058825ca59bdad59993c7acadd.png",
      "price": "480da",
      "oldPrice": "630da",
      "title": "Bell Pepper Nutella",
    },
    {
      "image": "assets/png/6a2032fe2f92627f7c24b28b366b5000e9f69828.png",
      "price": "480da",
      "oldPrice": "630da",
      "title": "Milka chooclete ",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Container(
        color: Colors.white,
        child: Stack(
          children: [
            Positioned(
              top: -15.h,
              left: -25.w,
              child: customAppbar(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Items()),
                  );
                },
              ),
            ),
            Positioned(
              top: 60.h,
              left: 61.w,
              child: Center(
                child: Image.asset(
                  product["image"],

                  width: 180.w,
                  height: 230.h,
                ),
              ),
            ),

            // 🔹 Product Info
            Positioned(
              top: 300.h,
              child: Padding(
                padding: EdgeInsets.all(8.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Price + Discount
                    Row(
                      children: [
                        Text(
                          product["price"],
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFE9F5FA),
                            borderRadius: BorderRadius.circular(64.r),
                          ),
                          child: Text(
                            "52% OFF ends in 3 days",
                            style: TextStyle(
                              color: Color(0xFF2382AA),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Bell Pepper Nutella karmen lopu Karmen mon",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Text(
                          "Quantity : 1Kg",
                          style: TextStyle(
                            color: Color(0xFF2382AA),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: Color(0xFF2382AA),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      "Categories : solip , kolimatrio , hellop , mafirat , moplopiranto",
                      style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    ),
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
