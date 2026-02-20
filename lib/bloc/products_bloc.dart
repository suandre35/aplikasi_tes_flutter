import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'products_event.dart';
import 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final String apiUrl = 'https://b2e1-2404-c0-1870-00-457b-c440.ngrok-free.app/api/products';

  ProductsBloc() : super(ProductsInitial()){
    
    on<FetchProducts>((event, emit) async {
      emit(ProductsLoading());
      try{
        final response = await http.get(
          Uri.parse(apiUrl),
          headers: {'ngrok-skip-browser-warning': 'true', 'Accept': 'application/json'}
        );

        if (response.statusCode == 200){
          final Map<String, dynamic> jsonResponse = json.decode(response.body);
          if (jsonResponse['status'] == true) {
            final List<dynamic> data = jsonResponse['data'];
            emit(ProductsLoaded(data));
          } else {
            emit(ProductsError("Gagal: ${jsonResponse['message']}"));
          }
        } else {
          emit(const ProductsError("Gagal mengambil data dari server"));
        }
      } catch(e) {
        emit(ProductsError("Terjadi kesalahan: ${e.toString()}"));
      }
    });

    on<AddProducts>((event, emit) async {
      try {
        final response = await http.post(
          Uri.parse(apiUrl),
          headers: {'ngrok-skip-browser-warning': 'true', 'Content-Type': 'application/json', 'Accept': 'application/json'},
          body: json.encode(event.products), 
        );

        if (response.statusCode == 201 || response.statusCode == 200) {
          emit(const ProductsSuccess("Data berhasil ditambahkan ke server!"));
          add(FetchProducts());
        } else {
          emit(const ProductsError("Gagal menambah data ke server"));
        }
      } catch(e) {
        emit(ProductsError("Terjadi kesalahan: ${e.toString()}"));
      }
    });

    on<UpdateProducts>((event, emit) async {
      try {
        final response = await http.put(
          Uri.parse('$apiUrl/${event.id}'),
          headers: {'ngrok-skip-browser-warning': 'true', 'Content-Type': 'application/json', 'Accept': 'application/json'},
          body: json.encode(event.products),
        );

        if (response.statusCode == 200) {
          emit(const ProductsSuccess("Data berhasil diubah di server!"));
          add(FetchProducts()); 
        } else {
          emit(const ProductsError("Gagal mengubah data di server"));
        }
      } catch(e) {
        emit(ProductsError("Terjadi kesalahan: ${e.toString()}"));
      }
    });

    on<DeleteProducts>((event, emit) async {
      try {
        final response = await http.delete(
          Uri.parse('$apiUrl/${event.id}'),
          headers: {'ngrok-skip-browser-warning': 'true', 'Accept': 'application/json'},
        );

        if (response.statusCode == 200 || response.statusCode == 204) {
          emit(const ProductsSuccess("Data berhasil dihapus dari server!"));
          add(FetchProducts()); 
        } else {
          emit(const ProductsError("Gagal menghapus data dari server"));
        }
      } catch(e) {
        emit(ProductsError("Terjadi kesalahan: ${e.toString()}"));
      }
    });
  }
}