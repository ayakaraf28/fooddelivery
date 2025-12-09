import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/controller/authControllere.dart';
import 'package:food_delivery/controller/cartController.dart';
import 'package:food_delivery/controller/productController.dart';
import 'package:food_delivery/core/notification_setting.dart';
import 'package:food_delivery/firebase_options.dart';
import 'package:food_delivery/screens/cart/cart.dart';
import 'package:food_delivery/screens/home/home.dart';
import 'package:food_delivery/screens/introduction.dart';
import 'package:food_delivery/screens/location.dart';
import 'package:food_delivery/screens/splach_screen.dart';
import 'package:provider/provider.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await LocalNotificationService.initialize();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
   @override
  void initState() {
    super.initState();
     Future.microtask(() {
    Provider.of<AuthController>(context, listen: false).loadUserData();
  });

    LocalNotificationService.showSimpleNotification(
      title: "Welcome ❤️",
      body:"Have a nice shopping",
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthController()),
        ChangeNotifierProvider(create: (_) => Cartcontroller()),
        ChangeNotifierProvider(create: (_) => ProductController()),


      ],
      child: ScreenUtilInit(
        designSize: const Size(393, 808), // حجم الشاشة اللي صممت عليه UI
        minTextAdapt: true, // لتعديل الخطوط تلقائيًا حسب حجم الشاشة
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
            routes: {
                '/home': (context) => const Home(),

              '/cart': (context) =>  Cart(),
              '/location': (context) => const Location(),
            },
          );
        },
        child: const Introduction(),
      ),
    );
  }
}
