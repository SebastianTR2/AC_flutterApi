import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../viewmodels/product_viewmodel.dart';

class ProductFormView extends StatefulWidget {
  final Product? product;
  const ProductFormView({super.key, this.product});

  @override
  State<ProductFormView> createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<ProductFormView> {
  final _formKey = GlobalKey<FormState>();
  // Controllers...
  // Simplified for brevity in this turn, would include all fields.
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _catController = TextEditingController();
  final _descController = TextEditingController();
  final _imgController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if(widget.product != null) {
      _titleController.text = widget.product!.title;
      _priceController.text = widget.product!.price.toString();
      _catController.text = widget.product!.category;
      _descController.text = widget.product!.description;
      _imgController.text = widget.product!.image;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Create' : 'Edit')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
               TextFormField(controller: _titleController, decoration: const InputDecoration(labelText: 'Title')),
               const SizedBox(height: 10),
               TextFormField(controller: _priceController, decoration: const InputDecoration(labelText: 'Price')),
               const SizedBox(height: 10),
               TextFormField(controller: _catController, decoration: const InputDecoration(labelText: 'Category')),
               const SizedBox(height: 10),
               TextFormField(controller: _descController, decoration: const InputDecoration(labelText: 'Description')),
               const SizedBox(height: 10),
               TextFormField(controller: _imgController, decoration: const InputDecoration(labelText: 'Image URL')),
               const SizedBox(height: 20),
               ElevatedButton(
                 onPressed: () async {
                   final p = Product(
                     id: widget.product?.id,
                     title: _titleController.text,
                     price: double.tryParse(_priceController.text) ?? 0,
                     category: _catController.text,
                     description: _descController.text,
                     image: _imgController.text.isEmpty ? 'https://i.pravatar.cc/300' : _imgController.text,
                   );
                   final prov = Provider.of<ProductViewModel>(context, listen: false);
                   if (widget.product == null) {
                     await prov.addProduct(p);
                   } else {
                     await prov.updateProduct(widget.product!.id!, p);
                   }
                   if(mounted) Navigator.pop(context);
                 },
                 child: const Text('Save'),
               )
            ],
          ),
        ),
      ),
    );
  }
}
