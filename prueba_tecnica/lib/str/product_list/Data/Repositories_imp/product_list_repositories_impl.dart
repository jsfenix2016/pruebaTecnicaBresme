import 'package:prueba_tecnica/common/Either/either.dart';
import 'package:prueba_tecnica/common/Either/subclass.dart';
import 'package:prueba_tecnica/models/category.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/product_list/Data/Datasource/Local/product_list_data.dart';

import 'package:prueba_tecnica/str/product_list/Domain/Repositories/product_list_repository.dart';

class ProductListRepositoriesImpl implements ProductListRepository {
  final ProductListData localDataSource;
  ProductListRepositoriesImpl(this.localDataSource);

  @override
  Future<Either<String, List<Product>>> getProducts() async {
    try {
      final products = await localDataSource.getProducts();
      return Right(products);
    } catch (e) {
      return Left('Error al cargar los productos: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, List<CategoryProduct>>> getCategories() async {
    try {
      final categories = await localDataSource.getCategories();
      return Right(categories);
    } catch (e) {
      return Left('Error al cargar las categorías: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, List<SubcategoryProduct>>> getSubcategories() async {
    try {
      final subcategories = await localDataSource.getSubcategories();
      return Right(subcategories);
    } catch (e) {
      return Left('Error al cargar las subcategorías: ${e.toString()}');
    }
  }
}
