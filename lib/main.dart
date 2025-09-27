
import 'package:News/homescreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFFffffff)
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: Homescreen(),
    );
  }
}
