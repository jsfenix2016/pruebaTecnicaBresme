import 'package:flutter/material.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/product_details/widgets/mini_info_chip.dart';

class ProductSummaryCard extends StatelessWidget {
  final Product product;

  const ProductSummaryCard({super.key, required this.product});

  String _getCategoryName(String code) {
    switch (code) {
      case '09':
        return 'Electricidad';
      case '10':
        return 'Herramienta';
      case '11':
        return 'Maquinaria';
      case '15':
        return 'Fontanería';
      case '16':
        return 'Calefacción';
      case '22':
        return 'Automóvil';
      default:
        return 'Categoría $code';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Marca + categoría
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                product.brand,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _getCategoryName(product.categoryCode),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF2563EB),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// Título
          Text(
            product.description,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: const Color(0xFF111827),
              height: 1.2,
            ),
          ),

          const SizedBox(height: 16),

          /// Chips informativos rápidos
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              MiniInfoChip(
                icon: Icons.qr_code_2,
                label: 'EAN: ${product.ean13}',
              ),
              MiniInfoChip(
                icon: Icons.workspace_premium_outlined,
                label: 'Calidad: ${product.quality}',
              ),
              MiniInfoChip(
                icon: Icons.straighten,
                label: 'Unidad: ${product.baseUnit}',
              ),
            ],
          ),

          if (product.isOnSale) ...[
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFFCA5A5)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_offer, color: Colors.red, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Producto en liquidación',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
