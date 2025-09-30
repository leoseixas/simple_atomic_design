import 'package:flutter/material.dart';

final gridDelegate = const SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2, // duas colunas
  crossAxisSpacing: 8,
  mainAxisSpacing: 8,
  childAspectRatio: 1.2, // relação largura/altura (ajuste aqui se quiser mais flexível)
);


// NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');