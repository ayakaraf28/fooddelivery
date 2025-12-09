import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/itemDetails/priceButton.dart';
import 'package:food_delivery/screens/itemDetails/productInfo.dart';
import 'package:food_delivery/widget/bottomNavigationBar.dart';

class ItemDetails extends StatefulWidget {
  final Map<String, dynamic> product;

  const ItemDetails({super.key, required this.product});

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          child: Stack(
            children: [
              Productinfo(product: product),

              Positioned(
                top: 670.h,
                child: Pricebutton(product: product),
              ),

              Bottomnavigationbar(),
            ],
          ),
        ),
      ),
    );
  }
}
