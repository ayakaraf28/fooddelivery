import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Searchbox extends StatelessWidget {



  @override
  Widget build(BuildContext context) {
    TextEditingController searchField = TextEditingController();

    return  Container(
          width: 320.w,
          height: 42.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: const Color.fromRGBO(241, 245, 245, 1),
              width: 1.w,
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: Color.fromRGBO(35, 130, 170, 1)),
              SizedBox(width: 8.w),
              Expanded(
                child: TextField(
                  controller: searchField,
                  decoration: InputDecoration(
                    hintText: "What are u looking for?",
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    border: InputBorder.none, // 🔹 يخفي الإطار لو بدك شكل أنظف
                  ),
                  showCursor: false,
                ),
              ),
              Spacer(),
              Icon(Icons.camera_alt_outlined)
              
            ],
          ),
        );
      
  }
}