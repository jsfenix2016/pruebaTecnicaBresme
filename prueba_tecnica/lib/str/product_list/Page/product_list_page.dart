import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prueba_tecnica/common/widgets/custom_error.dart';
import 'package:prueba_tecnica/common/widgets/custom_loading.dart';
import 'package:prueba_tecnica/str/cart/controller/cart_controller.dart';
import 'package:prueba_tecnica/str/product_list/Controller/product_list_controller.dart';
import 'package:prueba_tecnica/str/product_list/Widgets/filter_bar.dart';
import 'package:prueba_tecnica/str/product_list/Widgets/product_card.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListState();
}

class _ProductListState extends State<ProductListPage> {
  final controller = Get.put(ProductListController());
  final ScrollController _scrollController = ScrollController();

  CartController get cartController =>
      Get.isRegistered<CartController>()
          ? Get.find<CartController>()
          : Get.put(CartController());

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      controller.loadMore();
    }
  }

  bool _isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  bool _isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 700 &&
      MediaQuery.of(context).size.width < 1100;

  int _gridCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= 1500) return 5;
    if (width >= 1200) return 4;
    if (width >= 900) return 3;
    if (width >= 600) return 2;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = _isDesktop(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: _buildAppBar(context, isDesktop),
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1400),
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 24 : 12,
              vertical: isDesktop ? 20 : 12,
            ),
            child: Obx(() {
              if (controller.isLoading.value) {
                return const CustomLoading();
              }

              if (controller.errorMessage.value.isNotEmpty) {
                return CustomError(
                  message: controller.errorMessage.value,
                  onRetry: controller.loadData,
                );
              }

              if (controller.filteredProducts.isEmpty) {
                return const Center(child: Text('No se encontraron productos'));
              }

              return isDesktop
                  ? _buildDesktopLayout(context)
                  : _buildMobileLayout(context);
            }),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isDesktop) {
    return AppBar(
      elevation: 0,
      centerTitle: false,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      titleSpacing: isDesktop ? 24 : 16,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Catálogo Bresme',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          if (isDesktop)
            const Text(
              'Explora productos, filtra por categoría y agrégalos al carrito',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
      actions: [
        if (isDesktop)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Obx(() {
                  return Text(
                    '${controller.filteredProducts.length} productos',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF374151),
                    ),
                  );
                }),
              ),
            ),
          ),
        _buildCartButton(),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildCartButton() {
    return Obx(() {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Get.toNamed('/cart'),
          ),
          if (cartController.itemCount > 0)
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                child: Text(
                  '${cartController.itemCount}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 300, child: _buildFilterSidebar()),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildToolbar(context),
              const SizedBox(height: 16),
              Expanded(child: _buildProductGrid(context)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        FilterBar(controller: controller),
        const SizedBox(height: 12),
        Expanded(child: _buildProductGrid(context)),
      ],
    );
  }

  Widget _buildFilterSidebar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filtros',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Refina el catálogo por categoría, búsqueda o criterios disponibles.',
            style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 16),

          /// Reutilizas tu widget actual dentro del panel
          FilterBar(controller: controller),
        ],
      ),
    );
  }

  Widget _buildToolbar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Obx(() {
              return Text(
                'Mostrando ${controller.filteredProducts.length} productos',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151),
                ),
              );
            }),
          ),
          TextButton.icon(
            onPressed: controller.loadData,
            icon: const Icon(Icons.refresh),
            label: const Text('Actualizar'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid(BuildContext context) {
    final crossAxisCount = _gridCount(context);
    final isDesktop = _isDesktop(context);

    return GridView.builder(
      controller: _scrollController,
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: isDesktop ? 0.72 : 0.74,
        crossAxisSpacing: isDesktop ? 18 : 10,
        mainAxisSpacing: isDesktop ? 18 : 10,
      ),
      itemCount:
          controller.filteredProducts.length +
          (controller.hasMoreData.value ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == controller.filteredProducts.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final product = controller.filteredProducts[index];

        return _HoverCard(child: ProductCard(product: product));
      },
    );
  }
}

class _HoverCard extends StatefulWidget {
  final Widget child;

  const _HoverCard({required this.child});

  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1100;

    if (!isDesktop) return widget.child;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.identity()..translate(0.0, _hovering ? -4.0 : 0.0),
        child: widget.child,
      ),
    );
  }
}
