import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/controller/cartController.dart';
import 'package:food_delivery/screens/cart/cart.dart';
import 'package:provider/provider.dart';

class Pricebutton extends StatefulWidget {
  final Map<String, dynamic> product;

  const Pricebutton({super.key, required this.product});

  @override
  State<Pricebutton> createState() => _PricebuttonState();
}

class _PricebuttonState extends State<Pricebutton> {
   int localQty = 0;
   @override
  void initState() {
    super.initState();
    

    // لو بدك تعرض الكمية الحالية الموجودة بالسلة للعنصر نفسه، ممكن تفعلي السطر التالي:
    // localQty = cartcontroller.items[productId]?.qty ?? 0;
  }
  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final cartcontroller = Provider.of<Cartcontroller>(context);
    final String productId = product["id"].toString();
    final String rawPrice = product["price"].toString().replaceAll(
      RegExp(r'[^0-9.]'),
      '',
    );
    final double price = double.tryParse(rawPrice) ?? 0.0;
    final double totalPrice = price * localQty;
    final String totalPriceText = totalPrice.toStringAsFixed(0);

    // جلب الكمية الحالية من الـ cart

    return Container(
      width: 400.w,
      height: 73.h,
      color: Color(0xFFE9F5FA),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Total price",
                style: TextStyle(color: Colors.black, fontSize: 12.sp),
              ),

              Text(
                "$totalPriceText JD",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Color.fromRGBO(35, 130, 170, 1),
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () async {
                    if (localQty > 0) {
                      setState(() {
                        localQty--;
                      });
                      await cartcontroller.removeItem(productId);
                    }
                  },
                  icon: const Icon(Icons.remove),
                  color: Colors.white,
                ),
                Text(
                  "$localQty pcs",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                    color: Colors.white,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      localQty++;
                    });
                    cartcontroller.addItem(
                      product["title"].toString(),  // عنوان المنتج
  product["image"].toString(),  // صورة المنتج
  product["price"].toString(),
                    );
                  },
                  icon: const Icon(Icons.add),
                  color: Colors.white,
                ),
              ],
            ),
          ),
          
          
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromRGBO(35, 130, 170, 1),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Cart()),
              );
            },
            child: Icon(Icons.shopify, color: Colors.white, size: 36),
          ),
        ],
      ),
    );
  }
}
