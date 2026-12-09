import 'package:flutter/material.dart';
import 'package:task17_5_my/calculator.dart';

class Fib extends StatelessWidget {
  final Calculator calculator;

  const Fib({super.key, required this.calculator});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: calculator.fibonacciSequence(),
      builder: (context, snapshot) {
        final result = snapshot.data;
        return Wrap(
          spacing: 7,
          runSpacing: 7,
          children: result == null
              ? const [
                  Text('Calculating...', style: TextStyle(
                    color: Color(0xFF8A8177), fontSize: 13,
                  )),
                ]
              : [
                  _numberChip(result.toString()),
                ],
        );
      },
    );
  }

  Widget _numberChip(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E7DF),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(value, style: const TextStyle(
        color: Color(0xFFB9654B),
        fontSize: 16,
        fontWeight: FontWeight.w800,
      )),
    );
  }
}
