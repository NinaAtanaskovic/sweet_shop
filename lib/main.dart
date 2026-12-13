import 'package:flutter/material.dart';
import 'package:sweet_shop/consts/app_constants.dart';
import 'package:sweet_shop/consts/theme_data.dart';
import 'package:sweet_shop/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: Styles.themeData(context: context),
      home: const HomeScreen(),
    );
  }
}