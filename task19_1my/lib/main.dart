import 'package:flutter/material.dart';

import 'pages/animation_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFFF7F5F0);
    const accentColor = Color(0xFFD97745);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Motion Study',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accentColor,
          surface: backgroundColor,
        ),
        fontFamily: 'Roboto',
      ),
      home: const AnimationPage(),
    );
  }
}
