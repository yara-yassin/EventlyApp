import 'package:flutter/material.dart';

class ProductsScreen extends StatefulWidget {
  final int categoryId;

  const ProductsScreen({super.key, required this.categoryId});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List<String> products = [];

  @override
  void initState() {
    super.initState();

    print('CHILD initState: ID = ${widget.categoryId}');

    getProducts(widget.categoryId);
  }

  void getProducts(int categoryId) {
    print('GET PRODUCTS: ID = $categoryId');

    products = getProductsByCategory(categoryId);
  }

  List<String> getProductsByCategory(int categoryId) {
    switch (categoryId) {
      case 1:
        return ['Laptop', 'Mobile', 'Headphones'];
      case 2:
        return ['T-Shirt', 'Jeans', 'Jacket'];
      case 3:
        return ['Flutter Book', 'Dart Book', 'Clean Code'];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    print('CHILD build: Widget ID = ${widget.categoryId}');
    print('CHILD build: Products = $products');

    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ListTile(title: Text(products[index]));
      },
    );
  }
}

// @override
// void didUpdateWidget(covariant ProductsScreen oldWidget) {
//   super.didUpdateWidget(oldWidget);
//
//   print('OLD ID = ${oldWidget.categoryId}');
//   print('NEW ID = ${widget.categoryId}');
//
//   if (oldWidget.categoryId != widget.categoryId) {
//     getProducts(widget.categoryId);
//   }
// }
