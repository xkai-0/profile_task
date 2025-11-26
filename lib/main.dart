import 'package:flutter/material.dart';
import 'index_page.dart';

void main() {
  runApp( MyApp());
}


     class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Indexpage(), // هنا نحدد الصفحة الرئيسية
    );
  }
}