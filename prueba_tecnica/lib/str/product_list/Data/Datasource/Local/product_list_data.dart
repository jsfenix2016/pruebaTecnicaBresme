import 'dart:convert';

import 'package:flutter/services.dart';

import 'package:prueba_tecnica/models/category.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:flutter/services.dart' show rootBundle;

class ProductListData {
  Future<List<Product>> getProducts() async {
    final String response = await rootBundle.loadString(
      'assets/mocks/products.json',
    );
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Product.fromJson(json)).toList();
  }

  Future<List<CategoryProduct>> getCategories() async {
    final String response = await rootBundle.loadString(
      'assets/mocks/categories.json',
    );
    final List<dynamic> data = json.decode(response);
    return data.map((json) => CategoryProduct.fromJson(json)).toList();
  }

  Future<List<SubcategoryProduct>> getSubcategories() async {
    final String response = await rootBundle.loadString(
      'assets/mocks/subcategories.json',
    );
    final List<dynamic> data = json.decode(response);
    return data.map((json) => SubcategoryProduct.fromJson(json)).toList();
  }
}
