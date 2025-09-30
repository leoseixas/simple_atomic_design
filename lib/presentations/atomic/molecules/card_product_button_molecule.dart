import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:simple_atomic_design/entities/product.dart';

import '../atoms/image_atom.dart';
import '../atoms/text_to_currency_atom.dart';
import '../atoms/text_with_overflow_atom.dart';

class CardProductButtonMolecule extends StatelessWidget {
  const CardProductButtonMolecule({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ImageAtom(image: product.image),
            const Gap(4),
            TextWithOverflowAtom(text: product.name),
            TextToCurrencyAtom(value: product.price),
          ],
        ),
      ),
    );
  }
}
