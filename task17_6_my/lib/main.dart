import 'package:flutter/material.dart';
import 'package:task17_6_my/page/user_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFF4F0E8);
    const accent = Color(0xFFB9654B);
    const textColor = Color(0xFF302D29);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task 17.6',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.light,
          surface: const Color(0xFFFFFCF7),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: textColor,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
      home: const UserPage(),
    );
  }
}
