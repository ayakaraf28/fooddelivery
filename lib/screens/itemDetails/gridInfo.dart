import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Gridinfo extends StatefulWidget {
  @override
  State<Gridinfo> createState() => _GridinfoState();
}

class _GridinfoState extends State<Gridinfo> {
   List<Map<String, dynamic>> items = [
    {
      "image1": "assets/png/house.png",
      "number": "80 kcal",
      "description": "100 gram",
    },
    {
      "image1": "assets/png/Frame (1).png",
      "number": "100 %",
      "description": "Organic",
    },
    {
      "image1": "assets/png/Frame.png",
      "number": "1 year",
      "description": "Expiration",
    },
    {
      "image1": "assets/png/92f90d0848f7e37f42d2349a9b0a4b77bb65262e.png",
      "number": "4.8",
      "description": "Reviews",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
              padding: EdgeInsetsGeometry.all(12.r),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.8,
                  crossAxisSpacing: 8.w,
                  mainAxisSpacing: 8.h,
                ),
                itemBuilder: (context, index) {
                  final data = items[index];
                  return Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFF2382AA)),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Row(
                      children: [
                        Image.asset(data["image1"], width: 30.w, height: 30.h),
                        SizedBox(width: 8.w),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              data["number"],
                              style: TextStyle(
                                color: Color(0xFF2382AA),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              data["description"],
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
  }
}