import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/controller/authControllere.dart';
import 'package:food_delivery/screens/home/home.dart';
import 'package:food_delivery/widget/customButton.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:provider/provider.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => __registerScreenStateState();
}

class __registerScreenStateState extends State<Register> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _phoneController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                customTextField(
                  controller: _userController,
                  labelText: "Enter Your Name",
                  prefixIcon: Icon(Icons.person),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your Name";
                    }
                    return null; // صحيح
                  },
                ),
                SizedBox(height: 16.h),

                customTextField(
                  controller: _emailController,
                  labelText: "Enter Your Email",
                  prefixIcon: Icon(Icons.email_outlined),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your Email";
                    }
                    return null; // صحيح
                  },
                ),

                SizedBox(height: 16.h),
                customTextField(
                  controller: _passwordController,
                  labelText: "Enter Your Password",
                  prefixIcon: Icon(Icons.key),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your password";
                    } else if (value.trim().length < 6) {
                      return "Password must be at least 6 characters"; // الشرط الثاني: أقل من 5
                    }
                    return null; // صحيح
                  },
                ),
                SizedBox(height: 16.h),

                customTextField(
                  controller: _phoneController,
                  labelText: "Enter Your Phone Number",
                  prefixIcon: Icon(Icons.phone),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your Email";
                    }
                    return null; // صحيح
                  },
                ),
                SizedBox(height: 25.h),
                Custombutton(
                  text: "Register",
                  width: 190,
                  height: 53,
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      String username = _userController.text;
                      String password = _passwordController.text;
                      String email = _emailController.text;
                      String phone = _phoneController.text;

                      AuthController authController =
                          Provider.of<AuthController>(context, listen: false);
                       await authController.register(username, password, email, phone);
                   
                       

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Home()),
                      );
                    } else {
                      print("Form is NOT valid");
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

