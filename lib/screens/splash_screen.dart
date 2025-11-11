
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_getx/main.dart';
import 'package:student_getx/screens/login/login_screen.dart';
import 'package:student_getx/screens/students/student_list.dart';

class ScreenSplash extends StatefulWidget {
  const ScreenSplash({super.key});

  @override
  State<ScreenSplash> createState() => _ScreenSplashState();
}

class _ScreenSplashState extends State<ScreenSplash> {
  @override
  void initState() {
    super.initState();
    navigateAfterDelay();
  }

  Future<void> navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));
    await checkUserLogedIn();
  }

  Future<void> checkUserLogedIn() async {
    final pref = await SharedPreferences.getInstance();
    final userLoggedIn = pref.getBool(saveKey) ?? false;

    if (!mounted) return;

    if (userLoggedIn) {
      Get.off(() =>    Liststudents());
    } else {
      Get.off(() =>  LoginPage());   
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'WELCOME',
          style: TextStyle(
            fontSize: 40,
          ),
        ),
      ),
    );
  }
}
