import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/controller/cartController.dart';
import 'package:provider/provider.dart';

class Itemcart extends StatelessWidget {
  const Itemcart({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Provider.of<Cartcontroller>(context);

    // جلب العناصر اللي اختارها المستخدم
    final cartItems = cartController.items.values.toList();

    return Positioned(
      top: 140.h,
      left: 0,
      right: 0,
      bottom: 70.h,
      child: ListView.builder(
        itemCount: cartItems.length,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        itemBuilder: (context, index) {
          final item = cartItems[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            elevation: 2,
            margin: EdgeInsets.symmetric(vertical: 6.h),
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: Row(
                children: [
                  // الصورة
                  Container(
                    width: 70.w,
                    height: 70.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      image: DecorationImage(
                        image: AssetImage(item.image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),

                  // العنوان والسعر
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14.sp),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "${item.price} da",
                          style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.sp),
                        ),
                      ],
                    ),
                  ),

                  // أزرار الزيادة والنقصان
                  Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(35, 130, 170, 1),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            cartController.removeItem(item.id);
                          },
                          icon: Icon(Icons.remove, color: Colors.white),
                        ),
                        Text(
                          "${item.qty} pcs",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12.sp,
                              color: Colors.white),
                        ),
                        IconButton(
                          onPressed: () {
                            cartController.addItem(
                              item.title,
                              item.image,
                              item.price.toString(),
                            );
                          },
                          icon: Icon(Icons.add, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
