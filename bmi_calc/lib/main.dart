import 'package:bmi_calc/screens/calcPage.dart';
import 'package:bmi_calc/screens/mainPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: mainPage(),
      routes: {
        "/CalcPage": (context) => Calcpage(),
        "/MainPage": (context) => mainPage(),
      },
    );
  }
}
