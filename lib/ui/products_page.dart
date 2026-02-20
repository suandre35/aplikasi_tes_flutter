import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/products_bloc.dart';
import '../bloc/products_state.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Product')),

      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state){
          if(state is ProductsInitial){
            return const Center(child: Text("Menyiapkan data..."));
        }else if(state is ProductsLoading){
            return const Center(child: CircularProgressIndicator());
        }else if(state is ProductsLoaded){
          return ListView.builder(
            itemCount: state.products.length,
            itemBuilder: (context, index){
              final product = state.products[index];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.inventory)),
                title: Text(product['name']), 
                subtitle: Text("${product['price'].toString()} dan Stok: ${product['qty'].toString()}"),
                trailing: Text(product['code']),
              );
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
    );
  }
}