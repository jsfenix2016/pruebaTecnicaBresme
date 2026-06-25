import 'package:prueba_tecnica/models/cart_item.dart';

import 'package:prueba_tecnica/str/cart/Data/Datasource/Local/cart_data.dart';
import 'package:prueba_tecnica/str/cart/Domain/Repositories/cart_repository.dart';

class CartRepositoriesImpl implements CartRepository {
  final CartData exampleData;
  CartRepositoriesImpl(this.exampleData);

  @override
  Future<List<CartItemHive>> getCartItems() async {
    final box = exampleData.getCartItems();
    return box;
  }

  @override
  Future<void> addItem(CartItemHive item) async {
    await exampleData.addItem(item);
  }

  @override
  Future<void> updateItem(int index, CartItemHive item) async {
    await exampleData.updateItem(index, item);
  }

  @override
  Future<void> removeItem(int index) async {
    await exampleData.removeItem(index);
  }

  @override
  Future<void> clearCart() async {
    await exampleData.clearCart();
  }
}
