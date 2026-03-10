import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:three_e_commerce/models/cart.dart';
import 'package:three_e_commerce/pages/onboarding_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Cart(),
      builder: (context, child) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingPage(),
    );
  }
}
