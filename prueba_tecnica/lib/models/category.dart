class CategoryProduct {
  final String code;
  final String description;

  CategoryProduct({required this.code, required this.description});

  factory CategoryProduct.fromJson(Map<String, dynamic> json) {
    return CategoryProduct(
      code: json['Código'].toString(),
      description: json['Descripción'],
    );
  }
}

class SubcategoryProduct {
  final String code;
  final String description;
  final String categoryCode; // Para relacionar con la categoría padre

  SubcategoryProduct({
    required this.code,
    required this.description,
    required this.categoryCode,
  });

  factory SubcategoryProduct.fromJson(Map<String, dynamic> json) {
    return SubcategoryProduct(
      code: json['Código'].toString(),
      description: json['Descripción'],
      categoryCode: json['Cód. categoría producto']?.toString() ?? '',
    );
  }
}
