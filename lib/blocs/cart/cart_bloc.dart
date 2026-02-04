import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../models/cart_item.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final Box<CartItem> cartBox;

  CartBloc({required this.cartBox}) : super(CartLoading()) {
    on<LoadCart>(_onLoadCart);
    on<AddProductToCart>(_onAddProduct);
    on<RemoveProductFromCart>(_onRemoveProduct);
    on<UpdateCartItemQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }

  void _onLoadCart(LoadCart event, Emitter<CartState> emit) {
    try {
      final items = cartBox.values.toList();
      emit(CartLoaded(items: items, totalAmount: _calculateTotal(items)));
    } catch (e) {
      emit(const CartError("Failed to load cart"));
    }
  }

  Future<void> _onAddProduct(
    AddProductToCart event,
    Emitter<CartState> emit,
  ) async {
    try {
      final existingIndex = cartBox.values.toList().indexWhere(
        (item) => item.product.id == event.product.id,
      );

      if (existingIndex != -1) {
        final existingItem = cartBox.getAt(existingIndex);
        if (existingItem != null) {
          final updatedItem = existingItem.copyWith(
            quantity: existingItem.quantity + 1,
          );
          await cartBox.putAt(existingIndex, updatedItem);
        }
      } else {
        await cartBox.add(CartItem(product: event.product, quantity: 1));
      }

      add(LoadCart());
    } catch (e) {
      emit(const CartError("Failed to add product"));
    }
  }

  Future<void> _onRemoveProduct(
    RemoveProductFromCart event,
    Emitter<CartState> emit,
  ) async {
    try {
      final keyToDelete = cartBox.keys.firstWhere((k) {
        final item = cartBox.get(k);
        return item?.product.id == event.product.id;
      }, orElse: () => null);

      if (keyToDelete != null) {
        await cartBox.delete(keyToDelete);
      }
      add(LoadCart());
    } catch (e) {
      emit(const CartError("Failed to remove product"));
    }
  }

  Future<void> _onUpdateQuantity(
    UpdateCartItemQuantity event,
    Emitter<CartState> emit,
  ) async {
    try {
      final keyToUpdate = cartBox.keys.firstWhere((k) {
        final item = cartBox.get(k);
        return item?.product.id == event.product.id;
      }, orElse: () => null);

      if (keyToUpdate != null) {
        if (event.quantity > 0) {
          final existingItem = cartBox.get(keyToUpdate);
          if (existingItem != null) {
            await cartBox.put(
              keyToUpdate,
              existingItem.copyWith(quantity: event.quantity),
            );
          }
        } else {
          await cartBox.delete(keyToUpdate);
        }
      }
      add(LoadCart());
    } catch (e) {
      emit(const CartError("Failed to update quantity"));
    }
  }

  Future<void> _onClearCart(ClearCart event, Emitter<CartState> emit) async {
    await cartBox.clear();
    add(LoadCart());
  }

  double _calculateTotal(List<CartItem> items) {
    return items.fold(
      0,
      (total, item) => total + (item.product.price * item.quantity),
    );
  }
}
