import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/products_bloc.dart';
import '../../bloc/products_event.dart';

void showProductFormDialog(BuildContext context, {Map<String, dynamic>? existingProduct}) {
  final codeCtrl = TextEditingController(text: existingProduct?['code'] ?? '');
  final nameCtrl = TextEditingController(text: existingProduct?['name'] ?? '');
  final priceCtrl = TextEditingController(text: existingProduct?['price']?.toString() ?? '');
  final qtyCtrl = TextEditingController(text: existingProduct?['qty']?.toString() ?? '');
  final isEdit = existingProduct != null;

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(isEdit ? "Edit Produk" : "Tambah Produk"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: codeCtrl, decoration: const InputDecoration(labelText: "Kode")),
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Nama Produk")),
            TextField(controller: priceCtrl, decoration: const InputDecoration(labelText: "Harga"), keyboardType: TextInputType.number),
            TextField(controller: qtyCtrl, decoration: const InputDecoration(labelText: "Qty"), keyboardType: TextInputType.number),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
        ElevatedButton(
          onPressed: () {
            final newData = {
              "code": codeCtrl.text,
              "name": nameCtrl.text,
              "price": int.tryParse(priceCtrl.text) ?? 0,
              "qty": int.tryParse(qtyCtrl.text) ?? 0,
            };

            if (isEdit) {
              context.read<ProductsBloc>().add(UpdateProducts(existingProduct['id'], newData));
            } else {
              context.read<ProductsBloc>().add(AddProducts(newData));
            }
            Navigator.pop(ctx);
          },
          child: const Text("Simpan"),
        ),
      ],
    ),
  );
}