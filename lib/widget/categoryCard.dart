import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String image;
  final String title;

  const CategoryCard({super.key, required this.image, required this.title,});

  @override
  Widget build(BuildContext context) {
    return  Column(
        children: [
          Container(
            height: 73, // حجم الصورة
            width:73,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              color: Color.fromRGBO(233, 245, 250, 1)
              
            ),
            child: Image.asset(image,fit: BoxFit.contain,),
          ),
          SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12)),
        ],
      );
    
  }
}
