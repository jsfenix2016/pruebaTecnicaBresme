import 'package:prueba_tecnica/models/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItemHive>> getCartItems();
  Future<void> addItem(CartItemHive item);
  Future<void> updateItem(int index, CartItemHive item);
  Future<void> removeItem(int index);
  Future<void> clearCart();
}
