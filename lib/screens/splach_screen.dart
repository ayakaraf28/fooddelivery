
import 'package:flutter/material.dart';
import 'package:food_delivery/controller/authControllere.dart';
import 'package:food_delivery/screens/introduction.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => checkIfUserLoggedIn());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(color:Colors.white)
    );
  }

  void checkIfUserLoggedIn() async {
    final authController = Provider.of<AuthController>(context, listen: false);
    await authController.getUserInfo();
    if (authController.userModel != null) {
      Navigator.pushNamed(context, '/home');
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Introduction()),
      );
    }
  }
}
