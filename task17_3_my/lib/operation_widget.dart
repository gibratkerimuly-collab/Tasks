import 'package:flutter/material.dart';
import 'package:task17_3_my/calculator.dart';
import 'package:task17_3_my/operation.dart';

class OperationWidget extends StatefulWidget {
  final Operation operation;
  final Calculator calculator;

  const OperationWidget({
    super.key,
    required this.operation,
    required this.calculator,
  });

  @override
  State<OperationWidget> createState() => _OperationWidgetState();
}

class _OperationWidgetState extends State<OperationWidget> {
  final _topTextController = TextEditingController();
  final _bottomTextController = TextEditingController();

  String _operationResult = '';
  String _resultAfterAnimation = '';

  static const _accent = Color(0xFFB9654B);
  static const _textColor = Color(0xFF302D29);
  static const _muted = Color(0xFF8A8177);
  static const _surface = Color(0xFFFFFCF7);
  static const _line = Color(0xFFE7DED2);

  @override
  void initState() {
    super.initState();
    _topTextController.addListener(_getResult);
    _bottomTextController.addListener(_getResult);
  }

  @override
  void dispose() {
    _topTextController.dispose();
    _bottomTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E7DF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  widget.operation.iconOperation,
                  color: _accent,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.operation.descriptionOperation,
                  style: const TextStyle(
                    color: _textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                _operationSymbol,
                style: const TextStyle(
                  color: _accent,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _numberField(
                  controller: _topTextController,
                  hint: 'First number',
                  fieldKey: Key('textField_top_${widget.operation.descriptionOperation}'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _numberField(
                  controller: _bottomTextController,
                  hint: 'Second number',
                  fieldKey: Key('textField_bottom_${widget.operation.descriptionOperation}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          AnimatedContainer(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            duration: const Duration(milliseconds: 450),
            onEnd: () {
              if (mounted) {
                setState(() {
                  _resultAfterAnimation = _operationResult;
                });
              }
            },
            decoration: BoxDecoration(
              color: _operationResult.isEmpty
                  ? const Color(0xFFF7F3ED)
                  : const Color(0xFFF3E7DF),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: _line),
            ),
            child: Row(
              children: [
                const Text(
                  'RESULT',
                  style: TextStyle(
                    color: _muted,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    _operationResult.isEmpty
                        ? '—'
                        : (_resultAfterAnimation.isNotEmpty
                            ? _resultAfterAnimation
                            : _operationResult),
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _textColor,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberField({
    required TextEditingController controller,
    required String hint,
    required Key fieldKey,
  }) {
    return TextField(
      key: fieldKey,
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
      style: const TextStyle(
        color: _textColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: _muted, fontSize: 12),
        filled: true,
        fillColor: const Color(0xFFF7F3ED),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _accent, width: 1.4),
        ),
      ),
    );
  }

  String get _operationSymbol {
    switch (widget.operation) {
      case Operation.add:
        return '+';
      case Operation.substract:
        return '−';
      case Operation.multiply:
        return '×';
      case Operation.divide:
        return '÷';
    }
  }

  void _getResult() {
    try {
      final top = double.tryParse(_topTextController.text);
      final bottom = double.tryParse(_bottomTextController.text);

      if (top == null || bottom == null) {
        setState(() {
          _operationResult = '';
          _resultAfterAnimation = '';
        });
        return;
      }

      final result = _calculate(top, bottom);
      setState(() {
        _operationResult = result.toString();
        _resultAfterAnimation = result.toString();
      });
    } catch (_) {
      setState(() {
        _operationResult = '';
        _resultAfterAnimation = '';
      });
    }
  }

  double _calculate(double top, double bottom) {
    switch (widget.operation) {
      case Operation.add:
        return widget.calculator.add(top, bottom);
      case Operation.substract:
        return widget.calculator.substract(top, bottom);
      case Operation.multiply:
        return widget.calculator.multiply(top, bottom);
      case Operation.divide:
        return widget.calculator.divide(top, bottom);
    }
  }
}
