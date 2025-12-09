import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/screens/home/homeSearchBox.dart';
import 'package:food_delivery/widget/leadingButton.dart';

class customAppbar extends StatelessWidget {
  const customAppbar({super.key, this.onTap, this.height, this.width});
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Leadingbutton(onTap: onTap),
          SizedBox(width: 12.w),
          Searchbox(),
          SizedBox(width: 12.w),
          CircleAvatar(radius: 21.r, backgroundColor: Colors.white),
        ],
      ),
    );
  }
}
