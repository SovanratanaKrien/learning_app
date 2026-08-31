import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/home_screen.dart';
// import 'learning/homework_1.dart';
// import 'learning/homework_2.dart';

void main() {
  runApp(const FoodOrderingApp());
}

class FoodOrderingApp extends StatelessWidget {
  const FoodOrderingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Ordering App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
      // home: const ProductCardScreen(),
      // home: MultiProductScreen(),
    );
  }
}
