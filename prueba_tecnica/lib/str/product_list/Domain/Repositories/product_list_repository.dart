import 'package:prueba_tecnica/common/Either/either.dart';
import 'package:prueba_tecnica/models/category.dart';
import 'package:prueba_tecnica/models/product.dart';

abstract class ProductListRepository {
  Future<Either<String, List<Product>>> getProducts();
  Future<Either<String, List<CategoryProduct>>> getCategories();
  Future<Either<String, List<SubcategoryProduct>>> getSubcategories();
}
