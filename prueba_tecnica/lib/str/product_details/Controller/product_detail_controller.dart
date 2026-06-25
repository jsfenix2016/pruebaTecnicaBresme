import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/cart/controller/cart_controller.dart';

class ProductDetailController extends GetxController {
  final RxBool isLoading = false.obs;

  // Usamos el CartController global para actualizar el badge del carrito
  final CartController cartController = Get.find<CartController>();

  void initProduct(Product product) {
    // Aquí podrías cargar más detalles si los tuvieras en un backend real
    isLoading.value = false;
  }

  void addToCart(Product product) {
    cartController.addToCart(product);
    Get.snackbar(
      'Éxito',
      '${product.description} añadido al carrito',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green[100],
      colorText: Colors.green[900],
    );
  }
}
