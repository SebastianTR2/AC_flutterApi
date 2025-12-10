import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../viewmodels/product_viewmodel.dart';
import 'product_form_view.dart';

class ProductDetailView extends StatelessWidget {
  final Product product;
  const ProductDetailView({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => ProductFormView(product: product)));
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
               Provider.of<ProductViewModel>(context, listen: false).deleteProduct(product.id!);
               Navigator.pop(context);
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
             SizedBox(height: 300, child: Image.network(product.image)),
             const SizedBox(height: 20),
             Text(product.title, style: Theme.of(context).textTheme.headlineSmall),
             Text('\$${product.price}', style: TextStyle(color: Theme.of(context).colorScheme.secondary, fontSize: 24, fontWeight: FontWeight.bold)),
             const SizedBox(height: 20),
             Text(product.description),
          ],
        ),
      ),
    );
  }
}
