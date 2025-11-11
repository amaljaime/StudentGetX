import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:student_getx/database/db_functions.dart';
import 'package:student_getx/screens/splash_screen.dart';

const saveKey='UserLoggedIn';
Future<void> main()async {
  WidgetsFlutterBinding.ensureInitialized();
  final dbController=Get.put(DbController());
  await dbController.initializeDatabase();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:ScreenSplash(),
    );
  }
}