import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/products_bloc.dart';
import '../bloc/products_state.dart';
import 'widgets/product_list_item.dart';
import 'widgets/product_form_dialog.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Product')),

      body: BlocConsumer<ProductsBloc, ProductsState>(
        listener: (context, state) {
          if (state is ProductsSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is ProductsError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
          }
        },
        
        builder: (context, state){
          if(state is ProductsInitial){
            return const Center(child: Text("Menyiapkan data..."));
          }else if(state is ProductsLoading){
              return const Center(child: CircularProgressIndicator());
          }else if(state is ProductsLoaded){
            if(state.products.isEmpty){
              return const Center(child: Text("Belum ada data Products."));
            }
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index){
                final productMap = Map<String, dynamic>.from(state.products[index]);
                return ProductListItem(product: productMap);
              }
            );
          }else if (state is ProductsError){
            return Center(
              child: Text(state.message, style: const TextStyle(color: Color.fromARGB(255, 139, 12, 3))),
            );  
          }
        
        return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showProductFormDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}