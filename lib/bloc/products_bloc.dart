import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';
import 'dart:convert';
import 'products_event.dart';
import 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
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
        final String jsonString = await rootBundle.loadString('assets/products.json');
        final Map<String, dynamic> jsonResponse = json.decode(jsonString);

        if (jsonResponse['status'] == true) {
          final List<dynamic> data = jsonResponse['data'];
          emit(ProductsLoaded(data));
        } else {
          emit(const ProductsError("Status JSON salah/gagal"));
        }
      }catch(e){
          emit(ProductsError("Terjadi kesalahan: ${e.toString()}"));
      }
    });
  }
}