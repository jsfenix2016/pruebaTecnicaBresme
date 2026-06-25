import 'package:get/get.dart';

import 'package:prueba_tecnica/models/category.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/product_list/Data/Datasource/Local/product_list_data.dart';
import 'package:prueba_tecnica/str/product_list/Data/Repositories_imp/product_list_repositories_impl.dart';

import 'package:prueba_tecnica/str/product_list/Domain/Repositories/product_list_repository.dart';

class ProductListController extends GetxController {
  final ProductListRepository _repository = ProductListRepositoriesImpl(
    ProductListData(),
  );

  // Estado de los datos
  final RxList<Product> allProducts = <Product>[].obs;
  final RxList<Product> filteredProducts = <Product>[].obs;
  final RxList<CategoryProduct> categories = <CategoryProduct>[].obs;
  final RxList<SubcategoryProduct> subcategories = <SubcategoryProduct>[].obs;

  // Estado de la UI
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  // Filtros activos
  final RxString selectedCategoryCode = ''.obs;
  final RxString selectedSubcategoryCode = ''.obs;
  final RxString selectedBrand = ''.obs;
  final RxString searchQuery = ''.obs;

  // Lista única de marcas para el filtro
  final RxList<String> availableBrands = <String>[].obs;

  // Variables para la paginación
  final RxInt currentPage = 0.obs;
  final int itemsPerPage = 10;
  final RxBool hasMoreData = true.obs;
  final RxBool isLoadMoreLoading = false.obs;

  // Lista temporal para guardar TODOS los productos cargados del JSON
  List<Product> _allLoadedProducts = [];

  @override
  void onInit() {
    super.onInit();
    loadData(); // Carga la primera página
  }

  Future<void> loadData() async {
    isLoading.value = true;
    errorMessage.value = '';
    currentPage.value = 0;
    _allLoadedProducts.clear();

    try {
      final productsResult = await _repository.getProducts();

      productsResult.fold((error) => errorMessage.value = error, (products) {
        _allLoadedProducts = products; // Guardamos todo el "pool" de datos
        _loadNextPage(); // Cargamos la primera tanda
        _extractMetadataFromProducts();
      });
    } catch (e) {
      errorMessage.value = 'Error inesperado: $e';
    } finally {
      isLoading.value = false;
    }
  }

  // Método público para llamar desde la UI cuando se hace scroll
  Future<void> loadMore() async {
    if (!hasMoreData.value || isLoadMoreLoading.value) return;

    isLoadMoreLoading.value = true;
    await Future.delayed(
      const Duration(seconds: 1),
    ); // Simulamos latencia de red
    _loadNextPage();
    isLoadMoreLoading.value = false;
  }

  void _loadNextPage() {
    final startIndex = currentPage.value * itemsPerPage;
    final endIndex = startIndex + itemsPerPage;

    if (startIndex >= _allLoadedProducts.length) {
      hasMoreData.value = false;
      return;
    }

    final newItems = _allLoadedProducts.sublist(
      startIndex,
      endIndex > _allLoadedProducts.length
          ? _allLoadedProducts.length
          : endIndex,
    );

    // Añadimos los nuevos items a la lista reactiva
    allProducts.addAll(newItems);
    currentPage.value++;

    // Volvemos a aplicar filtros sobre la lista total cargada hasta ahora
    applyFilters();
  }

  void _extractMetadataFromProducts() {
    final categoryMap = <String, String>{};
    final subcategoryMap = <String, SubcategoryProduct>{};
    final brandSet = <String>{};

    for (var product in allProducts) {
      // 1. Extraer Categorías
      if (!categoryMap.containsKey(product.categoryCode)) {
        categoryMap[product.categoryCode] = _getCategoryName(
          product.categoryCode,
        );
      }

      // 2. Extraer Subcategorías (y su relación con la categoría padre)
      if (!subcategoryMap.containsKey(product.subcategoryCode)) {
        subcategoryMap[product.subcategoryCode] = SubcategoryProduct(
          code: product.subcategoryCode,
          description: _getSubcategoryName(product.subcategoryCode),
          categoryCode: product.categoryCode,
        );
      }

      // 3. Extraer Marcas
      if (product.brand.isNotEmpty) {
        brandSet.add(product.brand);
      }
    }

    // Actualizar listas reactivas
    categories.assignAll(
      categoryMap.entries
          .map((e) => CategoryProduct(code: e.key, description: e.value))
          .toList(),
    );

    subcategories.assignAll(subcategoryMap.values.toList());

    availableBrands.assignAll(brandSet.toList()..sort());
  }

  // Helpers para obtener nombres bonitos basados en tu Excel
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

  String _getSubcategoryName(String code) {
    // Mapeo basado en tu archivo de subcategorías
    final names = {
      '100701': 'Bolsas y cajas herramientas',
      '110113': 'Portabrocas/llaves y accesorios',
      '110110': 'Discos diamante',
      '110101': 'Puntas atornillar y accesorios',
      '110107': 'Cepillos y tazas',
      '110106': 'Juegos de brocas y afiladores',
      '151404': 'Bombas sumergibles',
      '2204': 'Accesorios automóvil',
      '160209': 'Aspiradores',
      '110119': 'Soportes maquinas',
      '110111': 'Coronas y accesorios',
      '110115': 'Discos sierra circular',
      '110114': 'Hojas sierra',
      '110301': 'Atornilladores batería',
      '110314': 'Mini herramienta profesional',
      '110421': 'Taladros',
      '110120': 'Baterías y recambios',
      '1103': 'Electro portátiles',
      '110105': 'Brocas sds',
      '0911': 'Proyectores',
    };
    return names[code] ?? 'Subcategoría $code';
  }

  void _extractUniqueBrands() {
    final brands =
        allProducts
            .map((p) => p.brand)
            .where((b) => b.isNotEmpty)
            .toSet()
            .toList();
    brands.sort();
    availableBrands.assignAll(brands);
  }

  // Lógica de filtrado principal
  void applyFilters() {
    List<Product> result = allProducts.toList();

    if (selectedCategoryCode.value.isNotEmpty) {
      result =
          result
              .where((p) => p.categoryCode == selectedCategoryCode.value)
              .toList();
    }

    if (selectedSubcategoryCode.value.isNotEmpty) {
      result =
          result
              .where((p) => p.subcategoryCode == selectedSubcategoryCode.value)
              .toList();
    }

    if (selectedBrand.value.isNotEmpty) {
      result = result.where((p) => p.brand == selectedBrand.value).toList();
    }

    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      result =
          result.where((p) {
            return p.description.toLowerCase().contains(query) ||
                p.ean13.contains(query);
          }).toList();
    }

    filteredProducts.assignAll(result);
  }

  // Setters para los filtros
  void setCategory(String code) {
    selectedCategoryCode.value = code;
    selectedSubcategoryCode.value = '';
    applyFilters();
  }

  void setSubcategory(String code) {
    selectedSubcategoryCode.value = code;
    applyFilters();
  }

  void setBrand(String brand) {
    selectedBrand.value = brand;
    applyFilters();
  }

  void setSearch(String query) {
    searchQuery.value = query;
    applyFilters();
  }

  List<SubcategoryProduct> getFilteredSubcategories() {
    if (selectedCategoryCode.value.isEmpty) {
      return subcategories;
    }
    return subcategories
        .where((s) => s.categoryCode == selectedCategoryCode.value)
        .toList();
  }
}
