import 'package:flutter/material.dart';
import 'package:simple_atomic_design/entities/product.dart';
import 'package:simple_atomic_design/mocks/electronics_mock.dart';

import '../atomic/templates/loading_template.dart';
import '../atomic/templates/products_template.dart';

class ElectronicsPage extends StatefulWidget {
  const ElectronicsPage({super.key});

  @override
  State<ElectronicsPage> createState() => _ElectronicsPageState();
}

class _ElectronicsPageState extends State<ElectronicsPage> {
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
    final result = Product.fromListMap(electronicsMock['data']);
    setState(() {
      isLoading = false;
      products.addAll(result);
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const LoadingTemplate()
        : ProductsTemplate(appBarTitle: 'My Home', headerTitle: 'new header', products: products);
  }
}
