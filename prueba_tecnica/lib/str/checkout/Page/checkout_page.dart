import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prueba_tecnica/str/product_list/Page/product_list_page.dart';
import '../../cart/controller/cart_controller.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    // Controladores para el formulario
    final nameCtrl = TextEditingController();
    final addressCtrl = TextEditingController();
    final cityCtrl = TextEditingController();
    final zipCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Finalizar Pedido')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Datos de Envío',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre completo',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: addressCtrl,
              decoration: const InputDecoration(
                labelText: 'Dirección',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: cityCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Ciudad',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: zipCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'C.P.',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            const Text(
              'Resumen del Pedido',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Lista de productos en el resumen
            ...cartController.items
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${item.quantity}x ${item.description}',
                          style: const TextStyle(fontSize: 12),
                        ),
                        Text(
                          '${(item.price * item.quantity).toStringAsFixed(2)} €',
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),

            const SizedBox(height: 16),
            _buildSummaryRow('Subtotal', cartController.subtotal),
            _buildSummaryRow('IVA (21%)', cartController.iva),
            _buildSummaryRow(
              'Total a Pagar',
              cartController.total,
              isTotal: true,
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (nameCtrl.text.isEmpty || addressCtrl.text.isEmpty) {
                    Get.snackbar('Error', 'Por favor rellena todos los campos');
                    return;
                  }
                  _finishOrder(cartController);
                },
                child: const Text(
                  'Realizar Pedido',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 14,
            ),
          ),
          Text(
            '${amount.toStringAsFixed(2)} €',
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }

  void _finishOrder(CartController controller) {
    // Simulación de ID de pedido aleatorio
    final orderId =
        '#${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';

    Get.dialog(
      AlertDialog(
        title: const Text('¡Pedido Realizado!'),
        content: Text(
          'Tu pedido $orderId ha sido recibido correctamente. Te enviaremos un email de confirmación.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              // 1. Cerramos el diálogo primero
              Get.back();

              // 2. Vaciamos el carrito
              controller.clearCart();

              // 3. Navegamos al inicio usando offAllUntil (más seguro que offAllNamed)
              // Esto borra todo el historial y te deja limpio en la lista
              Get.offAll(() => const ProductListPage());
            },
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }
}
