import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';
import 'dart:convert';
import 'products_event.dart';
import 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  List<dynamic> _localProducts = [];
  ProductsBloc() : super(ProductsInitial()){
    on<FetchProducts>((event, emit) async {
      emit(ProductsLoading());
      
      try{
        // final response = await http.get(Uri.parse('https://b2e1-2404-c0-1870-00-457b-c440.ngrok-free.app/api/products'));

        // if (response.statusCode == 200){
        //   // final Map<String, dynamic> jsonResponse = json.decode(response.body);
        //   final List<dynamic> data = jsonResponse['data'];
        //   emit(ProductsLoaded(data));
        // }else{
        //   emit(const ProductsError("Gagal mengambil data dari server"));
        // }
        if (_localProducts.isEmpty) {
          final String jsonString = await rootBundle.loadString('assets/products.json');
          final Map<String, dynamic> jsonResponse = json.decode(jsonString);
          
          if (jsonResponse['status'] == true) {
            _localProducts = List<dynamic>.from(jsonResponse['data']);
          } else {
            emit(const ProductsError("Status JSON salah/gagal"));
            return;
          }
        }
        
        emit(ProductsLoaded(List.from(_localProducts)));
      }catch(e){
        emit(ProductsError("Terjadi kesalahan: ${e.toString()}"));
      }
    });

    on<AddProducts>((event, emit) {
      final newProduct = Map<String, dynamic>.from(event.products);
      newProduct['id'] = DateTime.now().millisecondsSinceEpoch; 
      
      _localProducts.add(newProduct);
      
      emit(const ProductsSuccess("Data berhasil ditambahkan!"));
      emit(ProductsLoaded(List.from(_localProducts))); // Refresh layar
    });

    on<UpdateProducts>((event, emit) {
      final index = _localProducts.indexWhere((p) => p['id'] == event.id);
      
      if (index != -1) {
        _localProducts[index] = { ..._localProducts[index], ...event.products };
        emit(const ProductsSuccess("Data berhasil diubah!"));
        emit(ProductsLoaded(List.from(_localProducts)));
      } else {
        emit(const ProductsError("Data tidak ditemukan untuk diupdate"));
      }
    });

    on<DeleteProducts>((event, emit) {
      _localProducts.removeWhere((p) => p['id'] == event.id);
      
      emit(const ProductsSuccess("Data berhasil dihapus!"));
      emit(ProductsLoaded(List.from(_localProducts))); // Refresh layar
    });
  }
}