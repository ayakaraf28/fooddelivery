import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Leadingbutton extends StatelessWidget {
final VoidCallback? onTap;

const Leadingbutton({ super.key,
     this.onTap,});
  @override
  Widget build(BuildContext context) {
    return Container(
                  width: 42.w,
                  height: 42.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25.r),
                    border: BoxBorder.all(
                      color: Color.fromRGBO(241, 245, 245, 1),
                    ),
                  ),
                  child: InkWell(onTap: onTap
                  ,child: Icon(Icons.arrow_back_ios,color: Colors.black,),
                    ),
                );
  }
}