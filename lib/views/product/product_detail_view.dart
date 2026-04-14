import 'package:flutter/material.dart';
import '../../controllers/product_controller.dart';
import '../../data/models/product.dart';
import '../../common/widget/loading_widget.dart';
import '../../common/widget/error_widget.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProductController();

    return Scaffold(
      appBar: AppBar(title: const Text('Product Detail - 6451071008')),
      body: FutureBuilder<Product>(
        future: controller.getProduct(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          } else if (snapshot.hasError) {
            return ErrorView(message: snapshot.error.toString());
          }

          final product = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text('\$${product.price}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text(product.description),
              ],
            ),
          );
        },
      ),
    );
  }
}