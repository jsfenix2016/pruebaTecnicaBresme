// lib/modules/product_list/domain/models/product.dart
class Product {
  final String id; // Nº
  final String description;
  final int inventory;
  final String brand;
  final String quality;
  final bool isOnSale; // En liquidación
  final String baseUnit;
  final double price; // PVP
  final String categoryCode; // Cód. categoría producto
  final String subcategoryCode; // Cód. grupo producto
  final String ean13;
  final String? imageUrl;

  Product({
    required this.id,
    required this.description,
    required this.inventory,
    required this.brand,
    required this.quality,
    required this.isOnSale,
    required this.baseUnit,
    required this.price,
    required this.categoryCode,
    required this.subcategoryCode,
    required this.ean13,
    this.imageUrl,
  });

  // Stock textual según requisitos
  String get stockStatus {
    if (inventory == 0) return 'Sin stock';
    if (inventory <= 10) return 'Pocas unidades';
    return 'Disponible';
  }

  // lib/modules/product_list/domain/models/product.dart
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['Nº']?.toString() ?? '',
      description: json['Descripción'] ?? '',
      inventory: int.tryParse(json['Inventario']?.toString() ?? '0') ?? 0,
      brand: json['Marca'] ?? '',
      quality: json['Calidad'] ?? '',
      // Ojo: En tu JSON es "No"/"Sí", asegúrate de compararlo como string
      isOnSale: json['En liquidación'] == 'Sí',
      baseUnit: json['Unidad medida base'] ?? '',
      price:
          double.tryParse(
            json['PVP']?.toString().replaceAll(',', '.') ?? '0',
          ) ??
          0.0,
      categoryCode: json['Cód. categoría producto']?.toString() ?? '',
      subcategoryCode: json['Cód. grupo producto']?.toString() ?? '',
      ean13: json['EAN13']?.toString() ?? '',
      imageUrl:
          json['imageUrl'], // Esta seguirá siendo null hasta que ejecutes el script
    );
  }
}
