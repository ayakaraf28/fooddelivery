import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class customTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final Widget? prefixIcon;
  final String? Function(String?)? validator; // 👈 هذا المتغير المهم
  final bool obscureText;

  const customTextField({
    required this.controller,
    required this.labelText,
    required this.prefixIcon,
   this.validator,
    this.obscureText=false,
    
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    prefixIcon: prefixIcon,
                    hintText: labelText,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    errorStyle: TextStyle(color: Colors.red, fontSize: 12.sp),
                  ),
                  // validator: (value) {
                  //   if (value == null || value.trim().isEmpty) {
                  //     return "Please enter your email";
                  //   }
                  //   return null; // صحيح
                  // },
                  validator: validator,
                );
    
  }
}
