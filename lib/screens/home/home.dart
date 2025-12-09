import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery/controller/authControllere.dart';
import 'package:food_delivery/screens/home/homeSearchBox.dart';
import 'package:food_delivery/screens/home/home_category.dart';
import 'package:food_delivery/screens/home/home_header.dart';
import 'package:food_delivery/screens/home/home_slider.dart';
import 'package:food_delivery/screens/introduction.dart';
import 'package:food_delivery/screens/items/items.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController searchField = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 45.h),
        child: Column(
          children: [
            // ✅ أول صف
            home_header(),
            SizedBox(height: 16.h),
            // ✅ صندوق البحث
            Searchbox(),

            SizedBox(height: 16.h),
            HomeSlider(),
            SizedBox(height: 16.h),
            // ✅ العنوان + زر "See All"
            Row(
              children: [
                const Text(
                  "Categories",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Items()),
                    );
                  },
                  child: const Text(
                    "See All",
                    style: TextStyle(color: Color.fromRGBO(35, 130, 170, 1)),
                  ),
                ),
              ],
            ),
            HomeCategory(),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Profile Info',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.account_circle),
              title: Consumer<AuthController>(
                builder: (context, userProvider, child) {
                  return Text(
                    userProvider.userModel?.username ?? "No Username",
                  );
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Introduction()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
