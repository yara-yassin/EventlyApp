import 'package:flutter/material.dart';

import 'child_screen.dart';

class ProductsParentScreen extends StatefulWidget {
  const ProductsParentScreen({super.key});

  @override
  State<ProductsParentScreen> createState() => _ProductsParentScreenState();
}

class _ProductsParentScreenState extends State<ProductsParentScreen> {
  int selectedCategoryId = 1;

  void changeCategory(int categoryId) {
    setState(() {
      selectedCategoryId = categoryId;
    });

    print('PARENT: Sending Category ID = $selectedCategoryId');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => changeCategory(1),
                child: const Text('Electronics'),
              ),
              ElevatedButton(
                onPressed: () => changeCategory(2),
                child: const Text('Clothes'),
              ),
              ElevatedButton(
                onPressed: () => changeCategory(3),
                child: const Text('Books'),
              ),
            ],
          ),
          Expanded(child: ProductsScreen(categoryId: selectedCategoryId)),
        ],
      ),
    );
  }
}
