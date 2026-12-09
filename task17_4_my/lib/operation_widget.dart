import 'package:flutter/material.dart';
import 'package:task17_4_my/calculator.dart';
import 'package:task17_4_my/operation.dart';
import 'package:task17_4_my/service/number_api_service.dart';
import 'package:http/http.dart' as http;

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
  late NumberApiService _numberApiService;
  final _topTextController = TextEditingController();
  final _bottomTextController = TextEditingController();

  String _operationResult = '';
  String numberInfo = '';
  bool _isLoading = false;

  static const _accent = Color(0xFFB9654B);
  static const _textColor = Color(0xFF302D29);
  static const _muted = Color(0xFF8A8177);
  static const _surface = Color(0xFFFFFCF7);
  static const _line = Color(0xFFE7DED2);

  @override
  void initState() {
    super.initState();
    _numberApiService = NumberApiService(client: http.Client());
    _topTextController.addListener(_getResult);
    _bottomTextController.addListener(_getResult);
  }

  @override
  void dispose() {
    _topTextController.dispose();
    _bottomTextController.dispose();
    _numberApiService.client.close();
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
                  _operationIcon,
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
                  fontSize: 17,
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
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F3ED),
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
                    _operationResult.isEmpty ? '—' : _operationResult,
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
          const SizedBox(height: 13),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              key: Key('elevated_button_${widget.operation.descriptionOperation}'),
              onPressed: _operationResult.isEmpty || _isLoading ? null : _getNumberInfo,
              icon: _isLoading
                  ? const SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.auto_awesome_outlined, size: 17),
              label: const Text('Get Number Info'),
              style: OutlinedButton.styleFrom(
                foregroundColor: _accent,
                side: const BorderSide(color: _line),
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          if (numberInfo.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E7DF),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Text(
                numberInfo,
                style: const TextStyle(
                  color: _textColor,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ),
          ],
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

  IconData get _operationIcon {
    switch (widget.operation) {
      case Operation.add:
        return Icons.add_rounded;
      case Operation.substract:
        return Icons.remove_rounded;
      case Operation.multiply:
        return Icons.close_rounded;
      case Operation.divide:
        return Icons.horizontal_split_rounded;
    }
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

  Future<void> _getNumberInfo() async {
    if (_operationResult.isEmpty) return;
    setState(() {
      _isLoading = true;
      numberInfo = '';
    });
    try {
      final value = await _numberApiService.getNumberFact(
        double.parse(_operationResult).round(),
      );
      if (!mounted) return;
      setState(() {
        numberInfo = value.text;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        numberInfo = 'Failed to load number info';
        _isLoading = false;
      });
    }
  }

  void _getResult() {
    final top = double.tryParse(_topTextController.text);
    final bottom = double.tryParse(_bottomTextController.text);

    if (top == null || bottom == null) {
      setState(() {
        _operationResult = '';
        numberInfo = '';
      });
      return;
    }

    try {
      final result = _calculate(top, bottom);
      setState(() {
        _operationResult = result.toString();
        numberInfo = '';
      });
    } catch (_) {
      setState(() {
        _operationResult = '';
        numberInfo = '';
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
