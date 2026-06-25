import 'package:get/get.dart';

import 'package:prueba_tecnica/models/cart_item.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/cart/Data/Datasource/Local/cart_data.dart';
import 'package:prueba_tecnica/str/cart/Data/Repositories_imp/cart_repositories_impl.dart';
import 'package:prueba_tecnica/str/cart/Domain/Repositories/cart_repository.dart';

class CartController extends GetxController {
  // Nombre de la caja en Hive
  final CartRepository _repository = CartRepositoriesImpl(CartData());

  // Estado del carrito
  final RxList<CartItemHive> items = <CartItemHive>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    isLoading.value = true;
    try {
      final data = await _repository.getCartItems();
      items.assignAll(data);
    } catch (e) {
      print('Error cargando carrito: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addToCart(Product product) async {
    final existingIndex = items.indexWhere(
      (item) => item.productId == product.id,
    );

    if (existingIndex != -1) {
      final item = items[existingIndex];
      item.quantity++;
      await _repository.updateItem(existingIndex, item);
      items[existingIndex] = item;
    } else {
      final newItem = CartItemHive(
        productId: product.id,
        description: product.description,
        price: product.price,
        quantity: 1,
        imageUrl: product.imageUrl,
      );
      await _repository.addItem(newItem);
      items.add(newItem);
    }
  }

  Future<void> removeFromCart(int index) async {
    await _repository.removeItem(index);
    items.removeAt(index);
  }

  Future<void> updateQuantity(int index, int newQuantity) async {
    if (newQuantity < 1) return;
    final item = items[index];
    item.quantity = newQuantity;
    await _repository.updateItem(index, item);
    items[index] = item;
  }

  Future<void> clearCart() async {
    await _repository.clearCart();
    items.clear();
  }

  // --- Cálculos ---

  double get subtotal {
    return items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  double get iva {
    return subtotal * 0.21;
  }

  double get total {
    return subtotal + iva;
  }

  int get itemCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }
}
