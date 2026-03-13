import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color mainGreen = Color.fromARGB(255, 30, 163, 0);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FoodApp',
      theme: ThemeData(
        primaryColor: mainGreen,
        appBarTheme: const AppBarTheme(
          backgroundColor: mainGreen,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        scaffoldBackgroundColor: const Color(0xfff6f2f6),
        useMaterial3: false,
      ),
      home: const LoginPage(),
    );
  }
}