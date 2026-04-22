import 'package:flutter/material.dart';
import 'package:strike_badminton_shop/screen4.dart';
import 'package:strike_badminton_shop/screens/home_screen.dart';
import 'package:strike_badminton_shop/screens/main_navigation.dart';
import 'screens/login.dart';   // ModernLoginScreen

void main() {
  runApp(const StrikeBadmintonApp());
}

class StrikeBadmintonApp extends StatelessWidget {
  const StrikeBadmintonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Strike Badminton Shop',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Roboto',
      ),
      home: const screen4(),   // 🔥 Login first
    );
  }
}
