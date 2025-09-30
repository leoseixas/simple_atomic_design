import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TextToCurrencyAtom extends StatelessWidget {
  TextToCurrencyAtom({super.key, required this.value});

  final double value;

  final real = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
  @override
  Widget build(BuildContext context) {
    return Text(real.format(value), style: const TextStyle());
  }
}
