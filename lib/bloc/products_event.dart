  import 'package:equatable/equatable.dart';

  abstract class ProductsEvent extends Equatable{
    const ProductsEvent();

    @override
    List<Object> get props => [];
  }

  class FetchProducts extends ProductsEvent{}

  class AddProducts extends ProductsEvent {
    final Map<String, dynamic> products;
    AddProducts(this.products);
  }

  class UpdateProducts extends ProductsEvent {
    final int id;
    final Map<String, dynamic> products;
    UpdateProducts(this.id, this.products);
  }

  class DeleteProducts extends ProductsEvent {
    final int id;
    DeleteProducts(this.id);
  }