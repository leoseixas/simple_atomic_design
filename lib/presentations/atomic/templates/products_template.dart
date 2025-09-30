import 'package:flutter/material.dart';
import 'package:simple_atomic_design/entities/product.dart';
import 'package:simple_atomic_design/helpers/app_colors.dart';
import 'package:simple_atomic_design/helpers/app_text_styles.dart';

import '../molecules/header_molecule.dart';
import '../organisms/grid_product_organism.dart';

class ProductsTemplate extends StatelessWidget {
  const ProductsTemplate({
    super.key,
    required this.appBarTitle,
    required this.headerTitle,
    required this.products,
  });

  final String appBarTitle;
  final String headerTitle;
  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appBarTitle,
          style: AppTextStyles.lato.regular.s26.copyWith(color: Colors.white),
        ),
      ),
      body: Column(
        spacing: 16,
        children: [
          HeaderMolecule(title: headerTitle, backgroudColor: AppColors.primary),
          GridProductOrganism(products: products),
        ],
      ),
    );
  }
}
