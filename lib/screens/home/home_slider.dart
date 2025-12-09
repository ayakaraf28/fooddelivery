import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSlider extends StatefulWidget {
  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  final List<String> image = [
    'assets/png/slider.png',
    'assets/jpg/slider3.jpg',
    'assets/jpg/slider1.jpg',
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h,
      
      child: CarouselSlider(
        options: CarouselOptions(
          height: 120.h,
          autoPlay: false, // يتحرك لحاله
          enlargeCenterPage: true, // يعطي تأثير زوم على الصورة الحالية
          onPageChanged: (index, reason) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
        items: image.map((imagePath) {
          return Builder(
            builder: (BuildContext context) {
              return GestureDetector(
                onTap: () {
                  // 👈 هون تحطي onPressed أو أي أكشن لما تكبسي على الصورة
                  print("Pressed image: $imagePath");
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
