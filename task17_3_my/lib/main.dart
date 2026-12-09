import 'package:flutter/material.dart';
import 'package:task17_3_my/calculator.dart';
import 'package:task17_3_my/operation.dart';
import 'package:task17_3_my/operation_widget.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFF4F0E8);
    const accent = Color(0xFFB9654B);
    const textColor = Color(0xFF302D29);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task 17.3',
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
      home: const CalculatorHomePage(),
    );
  }
}

class CalculatorHomePage extends StatelessWidget {
  const CalculatorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final calculator = Calculator();

    return Scaffold(
      appBar: AppBar(
        title: const Text('CALCULATOR'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'FLUTTER EXPERIMENTS  /  17.3',
                    style: TextStyle(
                      color: Color(0xFFB9654B),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.8,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Numbers,\nmade simple.',
                    style: TextStyle(
                      color: Color(0xFF302D29),
                      fontSize: 38,
                      height: 1.05,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Choose an operation and enter two numbers.',
                    style: TextStyle(
                      color: Color(0xFF8A8177),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 28),
                  OperationWidget(
                    calculator: calculator,
                    operation: Operation.add,
                  ),
                  OperationWidget(
                    calculator: calculator,
                    operation: Operation.substract,
                  ),
                  OperationWidget(
                    calculator: calculator,
                    operation: Operation.multiply,
                  ),
                  OperationWidget(
                    calculator: calculator,
                    operation: Operation.divide,
                  ),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      'TASK 17.3  •  BASIC OPERATIONS',
                      style: TextStyle(
                        color: Color(0xFF8A8177),
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
