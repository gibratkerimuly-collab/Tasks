import 'package:flutter/material.dart';
import 'package:task17_5_my/calculator.dart';

class PowerOfTwo extends StatefulWidget {
  final Calculator calculator;

  const PowerOfTwo({super.key, required this.calculator});

  @override
  State<PowerOfTwo> createState() => _PowerOfTwoState();
}

class _PowerOfTwoState extends State<PowerOfTwo> {
  final _controller = TextEditingController();
  String _result = '';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_getResult);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          key: const Key('textField_powerOfTwo'),
          controller: _controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          decoration: InputDecoration(
            hintText: 'Enter a number',
            hintStyle: const TextStyle(color: Color(0xFF8A8177), fontSize: 13),
            filled: true,
            fillColor: const Color(0xFFF7F3ED),
            contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE7DED2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE7DED2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFB9654B), width: 1.4),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Text('RESULT', style: TextStyle(
              color: Color(0xFF8A8177),
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.3,
            )),
            const Spacer(),
            Text(
              _result.isEmpty ? '—' : _result,
              style: const TextStyle(
                color: Color(0xFF302D29),
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _getResult() async {
    final input = double.tryParse(_controller.text);
    if (input == null) {
      if (mounted) setState(() => _result = '');
      return;
    }
    try {
      final value = await widget.calculator.powerOfTwo(input);
      if (mounted && _controller.text.isNotEmpty) {
        setState(() => _result = value.toString());
      }
    } catch (_) {
      if (mounted) setState(() => _result = '');
    }
  }
}
