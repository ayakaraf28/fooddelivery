import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends ChangeNotifier {
  UserModel? userModel;
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _phoneController = TextEditingController();

  /// Register User
  Future<void> register(
  String username,
  String password,
  String email,
  String phone,
) async {
  _emailController.text = email;
  _passwordController.text = password;
  _userController.text = username;
  _phoneController.text = phone;

  

  await saveDataToSharedPref(username);

  await saveEmailToFirebase(
    _emailController,
    _passwordController,
    _phoneController,
    _userController,
  );

  notifyListeners();
}


  /// Login User
  Future<void> login(String username, String password) async {
    userModel = UserModel(username: username, password: password);
    await saveDataToSharedPref(username);
    await getUserData(_emailController, _passwordController);

    notifyListeners();
  }

  /// Set User Info Manually
  void setUserInfo({required String username, required String password}) {
    userModel = UserModel(username: username, password: password);
    saveDataToSharedPref(username);
    notifyListeners();
  }

  /// Save to Shared Preferences
  Future<void> saveDataToSharedPref(String username) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", username);
    await prefs.setBool("isLoggedIn", true);
  }

  /// Load User Info on App Start
  Future<void> getUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

    if (isLoggedIn) {
      final username = prefs.getString("username");
      if (username != null) {
        userModel = UserModel(username: username, password: "");
        notifyListeners();
      }
    }
  }

  /// Logout
  Future<void> logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    userModel = null;
    notifyListeners();
  }

  Future<void> saveEmailToFirebase(
  TextEditingController emailController,
  TextEditingController passwordController,
  TextEditingController phoneController,
  TextEditingController userController,
) async {
  try {
    UserCredential userCredential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    print("✅ User registered: ${userCredential.user!.email}");
     String uid=userCredential.user!.uid;
        print("✅ Created user with UID: $uid");
    print("UID: ${userCredential.user!.uid}");
    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'uid' : uid,
       'username': _userController.text,
      'email':_emailController.text,
      'phone': _phoneController.text,
      // 'password' :_passwordController.text
    },SetOptions(merge: true));
        print("✅ Data saved to Firestore successfully!");
  } catch (e) {
    print("❌ Error registering user: $e");
  }
}


  Future<void> getUserData( TextEditingController _emailController,
  TextEditingController _passwordController,) async {
   try{
     UserCredential userCredential =
        await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    User? user = userCredential.user;
     if (user != null) {
      DocumentSnapshot userData = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();


    print("User data: ${userData.data()}");
    
  }}
  catch (e) {
    print("❌ Error during login: $e");
  }}

  Future<void> loadUserData() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? storedUsername = prefs.getString("username");

  if (storedUsername != null && storedUsername.isNotEmpty) {
    userModel = UserModel(username: storedUsername, password: "");
    notifyListeners();
  }
}



}
