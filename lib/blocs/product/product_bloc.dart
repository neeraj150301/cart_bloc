import 'package:cart_demo/models/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';
import '../../data/products.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  List<Product> _allProducts = [];

  ProductBloc() : super(ProductLoading()) {
    on<LoadProducts>(_onLoadProducts);
    on<FilterProducts>(_onFilterProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      _allProducts = getInitialProducts();
      emit(ProductLoaded(_allProducts));
    } catch (e) {
      emit(const ProductError("Failed to load products"));
    }
  }

  void _onFilterProducts(
    FilterProducts event,
    Emitter<ProductState> emit,
  ) {
    if (state is ProductLoaded) {
      List<Product> filtered = List.from(_allProducts);

      if (event.query != null && event.query!.isNotEmpty) {
        filtered = filtered
            .where(
              (p) => p.name.toLowerCase().contains(event.query!.toLowerCase()),
            )
            .toList();
      }

      emit(ProductLoaded(filtered));
    }
  }
}
