import 'package:flutter/material.dart';
import 'package:flutter_api/attractions_screen.dart'; // Make sure this matches your project name

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 142, 189, 89),
          foregroundColor: Colors.white,
        ),
      ),
      home: const AttractionsPage(),
    );
  }
}