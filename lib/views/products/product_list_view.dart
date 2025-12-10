import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../../models/product.dart';
import 'product_detail_view.dart';
import 'product_form_view.dart';

class ProductListView extends StatefulWidget {
  const ProductListView({super.key});

  @override
  State<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends State<ProductListView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductViewModel>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        bottom: PreferredSize(
           preferredSize: const Size.fromHeight(60),
           child: SizedBox(
             height: 50,
             child: ListView.builder(
               scrollDirection: Axis.horizontal,
               itemCount: productProvider.categories.length,
               padding: const EdgeInsets.symmetric(horizontal: 16),
               itemBuilder: (context, index) {
                 final cat = productProvider.categories[index];
                 final isSelected = cat == productProvider.activeCategory;
                 return Padding(
                   padding: const EdgeInsets.only(right: 8),
                   child: FilterChip(
                     label: Text(cat),
                     selected: isSelected,
                     onSelected: (bool selected) {
                       if (selected) {
                         productProvider.filterByCategory(cat);
                       }
                     },
                   ),
                 );
               },
             ),
           ),
        ),
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : LayoutBuilder(
              builder: (context, constraints) {
                int cols = 1;
                if (constraints.maxWidth > 900) cols = 4;
                else if (constraints.maxWidth > 600) cols = 2;
                
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    childAspectRatio: cols == 1 ? 2.5 : 0.8,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: productProvider.products.length,
                  itemBuilder: (context, index) {
                    final product = productProvider.products[index];
                    return _ProductCard(product: product, isHorizontal: cols == 1);
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductFormView()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  final bool isHorizontal;
  const _ProductCard({required this.product, required this.isHorizontal});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailView(product: product)));
        },
        child: isHorizontal 
        ? Row(
            children: [
               SizedBox(width: 100, child: Padding(padding: const EdgeInsets.all(8), child: Image.network(product.image, fit: BoxFit.contain))),
               Expanded(child: Padding(padding: const EdgeInsets.all(8), child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                    Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('\$${product.price}', style: TextStyle(color: Theme.of(context).colorScheme.secondary, fontWeight: FontWeight.bold)),
                 ],
               )))
            ],
          )
        : Column(
            children: [
              Expanded(child: Padding(padding: const EdgeInsets.all(8), child: Image.network(product.image, fit: BoxFit.contain))),
              Padding(padding: const EdgeInsets.all(8), child: Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))),
              Padding(padding: const EdgeInsets.all(8), child: Text('\$${product.price}', style: TextStyle(color: Theme.of(context).colorScheme.secondary, fontWeight: FontWeight.bold))),
            ],
          ),
      ),
    );
  }
}
