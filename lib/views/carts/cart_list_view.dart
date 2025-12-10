import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/cart_viewmodel.dart';

class CartListView extends StatefulWidget {
  const CartListView({super.key});
  @override
  State<CartListView> createState() => _CartListViewState();
}

class _CartListViewState extends State<CartListView> {
   @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CartViewModel>(context, listen: false).fetchCarts();
    });
  }
  
  @override
  Widget build(BuildContext context) {
     final provider = Provider.of<CartViewModel>(context);
     return Scaffold(
       appBar: AppBar(title: const Text('Carts')),
       body: provider.isLoading 
         ? const Center(child: CircularProgressIndicator())
         : ListView.builder(
            itemCount: provider.carts.length,
            itemBuilder: (ctx, index) {
              final cart = provider.carts[index];
              return ExpansionTile(
                title: Text('Cart #${cart.id} - User ${cart.userId}'),
                subtitle: Text(cart.date.toString().split(' ')[0]),
                children: cart.products.map((p) => FutureBuilder(
                  future: Provider.of<CartViewModel>(context, listen: false).getProductDetails(p.productId),
                  builder: (context, snapshot) {
                     if (snapshot.connectionState == ConnectionState.waiting) {
                       return const ListTile(title: Text('Loading product...'));
                     }
                     if (snapshot.hasError) {
                       return ListTile(title: Text('Error loading product ID: ${p.productId}'));
                     }
                     final product = snapshot.data;
                     if (product == null) return const SizedBox.shrink();

                     return ListTile(
                       leading: Image.network(product.image, width: 40, height: 40, fit: BoxFit.cover),
                       title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                       subtitle: Text('\$${product.price}'),
                       trailing: Text('x${p.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
                     );
                  },
                )).toList(),
              );
            },
         ),
     );
  }
}
