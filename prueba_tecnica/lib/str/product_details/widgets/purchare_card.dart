import 'package:flutter/material.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/product_details/Controller/product_detail_controller.dart';

class PurchaseCard extends StatelessWidget {
  final Product product;
  final ProductDetailController detailController;

  const PurchaseCard({
    super.key,
    required this.product,
    required this.detailController,
  });

  @override
  Widget build(BuildContext context) {
    final bool inStock = product.inventory > 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 18,
            offset: Offset(0, 8),
            color: Color(0x08000000),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Compra',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 14),

          Text(
            '${product.price.toStringAsFixed(2)} €',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: const Color(0xFF2563EB),
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color:
                  inStock ? const Color(0xFFECFDF5) : const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  inStock ? Icons.check_circle : Icons.cancel,
                  color: inStock ? const Color(0xFF059669) : Colors.red,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  product.stockStatus,
                  style: TextStyle(
                    color: inStock ? const Color(0xFF059669) : Colors.red,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed:
                  inStock ? () => detailController.addToCart(product) : null,
              icon: const Icon(Icons.add_shopping_cart),
              label: Text(
                inStock ? 'Añadir al carrito' : 'Sin stock',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey.shade400,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          const Text(
            'Precios con IVA incluido. El stock puede variar según disponibilidad.',
            style: TextStyle(
              fontSize: 12,
              height: 1.4,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}
