import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/products_bloc.dart';
import '../../bloc/products_event.dart';
import 'product_form_dialog.dart';

class ProductListItem extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductListItem({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.inventory)),
      title: Text(product['name'] ?? 'Tanpa Nama'),
      subtitle: Text("Rp ${product['price']?.toString() ?? '0'} | Stok: ${product['qty']?.toString() ?? '0'}"),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.blue),
            onPressed: () => showProductFormDialog(context, existingProduct: product),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => context.read<ProductsBloc>().add(DeleteProducts(product['id'])),
          ),
        ],
      ),
    );
  }
}