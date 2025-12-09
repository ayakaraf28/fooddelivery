
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/controller/authControllere.dart';
import 'package:food_delivery/screens/home/home.dart';
import 'package:food_delivery/widget/customButton.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                customTextField(
                  controller: _emailController,
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email_outlined),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your email";
                    }
                    return null; // صحيح
                  },
                ),

                SizedBox(height: 16.h),

                customTextField(
                  controller: _passwordController,
                  labelText: "Password",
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
                SizedBox(height: 25.h),

                Custombutton(
                  text: "Login",
                  width: 190,
                  height: 53,
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      String email = _emailController.text;
                      String password = _passwordController.text;
                      AuthController authController =
                       Provider.of<AuthController>(context, listen: false);
                       await authController.login(email, password);

                      Navigator.pushReplacement(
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
