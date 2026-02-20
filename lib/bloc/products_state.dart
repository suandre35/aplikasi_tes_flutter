import 'package:equatable/equatable.dart';

abstract class ProductsState extends Equatable{
  const ProductsState();

  @override
  List<Object> get props => [];
}

class ProductsInitial extends ProductsState{}

class ProductsFetch extends ProductsState{}

class ProductsLoading extends ProductsState{}

class ProductsLoaded extends ProductsState{
  final List<dynamic> products;
  const ProductsLoaded(this.products);

  @override
  List<Object> get props => [products];
}

class ProductsSuccess extends ProductsState {
  final String message;
  const ProductsSuccess(this.message);
}

class ProductsError extends ProductsState{
  final String message;
  const ProductsError(this.message);

  @override
  List<Object> get props =>[message];
}