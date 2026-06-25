import 'package:flutter/material.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/product_details/widgets/detail_row.dart';

class TechnicalDetailsCard extends StatelessWidget {
  final Product product;

  const TechnicalDetailsCard({super.key, required this.product});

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
          const Text(
            'Detalles técnicos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 18),

          DetailRow(label: 'EAN13', value: product.ean13),
          DetailRow(label: 'Calidad', value: product.quality),
          DetailRow(label: 'Unidad base', value: product.baseUnit),
          DetailRow(label: 'Marca', value: product.brand),
          DetailRow(label: 'Estado de stock', value: product.stockStatus),
          DetailRow(label: 'Inventario', value: product.inventory.toString()),
        ],
      ),
    );
  }
}
