import 'package:flutter/material.dart';
import 'package:food_delivery/widget/categoryCard.dart';

class HomeCategory extends StatelessWidget {
  const HomeCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400, // ارتفاع مناسب حسب عدد الصفوف
      child: GridView.count(
        crossAxisCount: 3, // 4 كاردز لكل صف
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        shrinkWrap: true,
        physics:
            const NeverScrollableScrollPhysics(), // منع السحب لأنه جزء من الصفحة
        children: [
          CategoryCard(image: "assets/png/meats.png", title: "Meat"),
          CategoryCard(image: "assets/png/vegatables.png", title: "Vegetables"),
          CategoryCard(image: "assets/png/fruits.png", title: "Fruits"),
          CategoryCard(image: "assets/png/icecream.png", title: "Ice Cream"),
          CategoryCard(image: "assets/png/dairy.png", title: "Diary"),
          CategoryCard(image: "assets/png/snacks.png", title: "Snacks"),
        ],
      ),
    );
  }
}
