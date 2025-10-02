import 'package:flutter/material.dart';
import 'dart:math' as math;

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  final TextEditingController _aCtrl = TextEditingController();
  final TextEditingController _bCtrl = TextEditingController();
  String _result = '';

  double? _parse(TextEditingController c) {
    try {
      return double.parse(c.text);
    } catch (_) {
      return null;
    }
  }

  void _setResult(String r) => setState(() => _result = r);

  void _sum() {
    final a = _parse(_aCtrl);
    final b = _parse(_bCtrl);
    if (a == null || b == null) return _setResult('Entrada inválida');
    _setResult((a + b).toString());
  }

  void _sub() {
    final a = _parse(_aCtrl);
    final b = _parse(_bCtrl);
    if (a == null || b == null) return _setResult('Entrada inválida');
    _setResult((a - b).toString());
  }

  void _mul() {
    final a = _parse(_aCtrl);
    final b = _parse(_bCtrl);
    if (a == null || b == null) return _setResult('Entrada inválida');
    _setResult((a * b).toString());
  }

  void _div() {
    final a = _parse(_aCtrl);
    final b = _parse(_bCtrl);
    if (a == null || b == null) return _setResult('Entrada inválida');
    if (b == 0) return _setResult('División por cero');

    final quotient = a ~/ b;
    final remainder = a % b;
    _setResult('Cociente: $quotient, Residuo: $remainder');
  }

  void _pow() {
    final a = _parse(_aCtrl);
    final b = _parse(_bCtrl);
    if (a == null || b == null) return _setResult('Entrada inválida');
    _setResult(math.pow(a, b).toString());
  }

  void _root() {
    final a = _parse(_aCtrl);
    final b = _parse(_bCtrl);
    if (a == null || b == null) return _setResult('Entrada inválida');
    if (b == 0) return _setResult('Índice inválido');
    _setResult(math.pow(a, 1 / b).toString());
  }

  void _log() {
    final a = _parse(_aCtrl);
    if (a == null || a <= 0) return _setResult('Log no definido');
    _setResult(math.log(a).toString());
  }

  @override
  void dispose() {
    _aCtrl.dispose();
    _bCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _aCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'A'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _bCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'B'),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(onPressed: _sum, child: const Text('+')),
              ElevatedButton(onPressed: _sub, child: const Text('-')),
              ElevatedButton(onPressed: _mul, child: const Text('×')),
              ElevatedButton(onPressed: _div, child: const Text('÷')),
              ElevatedButton(onPressed: _pow, child: const Text('a^b')),
              ElevatedButton(onPressed: _root, child: const Text('b√a')),
              ElevatedButton(onPressed: _log, child: const Text('ln(a)')),
            ],
          ),
          const SizedBox(height: 18),
          Text('Resultado:', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(_result, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
