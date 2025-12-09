import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/cart/checkoutBar.dart';
import 'package:food_delivery/screens/cart/itemCart.dart';
import 'package:food_delivery/widget/appBar.dart';
import 'package:food_delivery/widget/bottomNavigationBar.dart';

class Cart extends StatefulWidget {
  //   final Map<String, dynamic> product;

  // const Cart({super.key,required this.product});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  TextEditingController searchProducts = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // final product = widget.product;

    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Stack(
          children: [
            Positioned(top: 25.h, left: -10.w, child: customAppbar()),

            /// 🧾 Tabs
            Positioned(
              width: 343.w,
              height: 30.h,
              top: 99.h,
              left: 28.w,
              child: DefaultTabController(
                length: 3,
                child: TabBar(
                  labelColor: const Color.fromRGBO(35, 130, 170, 1),
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: const Color.fromRGBO(35, 130, 170, 1),
                  tabs: const [
                    Tab(text: "Cart items"),
                    Tab(text: "Checkout"),
                    Tab(text: "Delivery"),
                  ],
                ),
              ),
            ),

            Itemcart(),
            Checkoutbar(),
            Bottomnavigationbar(),
          ],
        ),
      ),
    );
  }
}
