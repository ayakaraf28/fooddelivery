import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Custombutton extends StatelessWidget {
  
    final String text;
  final VoidCallback onTap;
   final double? width;
   final double? height;

  const Custombutton({ super.key,
    required this.text,
    required this.onTap,
    this.height,
    this.width});

  @override
  Widget build(BuildContext context) {
    return  InkWell(
        
                      borderRadius: BorderRadius.circular(100.r),
                      onTap: onTap,

                      child: Container(
                        width: width,
                        height: height,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          color: Color.fromRGBO(35, 130, 170, 1),
                        ),
                        child: Text(
                          text,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    );
    
  }
}