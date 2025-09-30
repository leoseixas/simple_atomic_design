import 'package:flutter/material.dart';
import 'package:simple_atomic_design/entities/product.dart';
import 'package:simple_atomic_design/mocks/furniture_mock.dart';

import '../atomic/templates/loading_template.dart';
import '../atomic/templates/products_template.dart';

class FurniturePage extends StatefulWidget {
  const FurniturePage({super.key});

  @override
  State<FurniturePage> createState() => _FurniturePageState();
}

class _FurniturePageState extends State<FurniturePage> {
  bool isLoading = false;
  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  Future<void> getProducts() async {
    setState(() {
      isLoading = true;
    });
    await Future.delayed(Duration(seconds: 2));
    final result = Product.fromListMap(furnitureMock['data']);
    setState(() {
      isLoading = false;
      products.addAll(result);
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const LoadingTemplate()
        : ProductsTemplate(
          appBarTitle: 'title app bar',
          headerTitle: 'header novo',
          products: products,
        );
  }
}
