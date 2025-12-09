import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/itemDetails/itemDetails.dart';

class Itemcards extends StatefulWidget {
  const Itemcards({super.key});

  @override
  State<Itemcards> createState() => _ItemcardsState();
}

class _ItemcardsState extends State<Itemcards> {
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
    return GridView.builder(
      itemCount: Product.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.822,
      ),
      itemBuilder: (context, index) {
        final product = Product[index]; ////////

        return Container(
          width: 163.w,
          height: 250.h,
          decoration: BoxDecoration(
            color: Colors.white,
            border: BoxBorder.all(
              color: Color.fromRGBO(222, 222, 222, 1),
              width: 1.w,
            ),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(233, 245, 250, 1),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(16.r),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(2.r),
                          child: Text(
                            "52%\n OFF",
                            style: TextStyle(
                              color: Color.fromRGBO(35, 130, 170, 1),
                              fontSize: 8.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 85.h, // بياخد تقريبًا نص الكارد
                    child: Image.asset(product["image"]),
                  ),
                ],
              ),
              Positioned(
                width: 36.w,
                height: 36.h,
                top: 93.h,
                left: 115.w,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(35, 130, 170, 1),
                    borderRadius: BorderRadius.circular(22.r),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ItemDetails(product: Product[index]),
                        ),
                      );
                    },
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ),

              Positioned(
                width: 104.w,
                top: 129.h,
                left: 16.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product["price"],
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Text(
                          product["oldPrice"],
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          "52% OFF",
                          style: TextStyle(
                            color: Color.fromRGBO(35, 130, 170, 1),
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      product["title"],
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
