import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:prueba_tecnica/common/widgets/custom_loading.dart';
import 'package:prueba_tecnica/models/product.dart';
import 'package:prueba_tecnica/str/cart/controller/cart_controller.dart';
import 'package:prueba_tecnica/str/product_details/Controller/product_detail_controller.dart';
import 'package:prueba_tecnica/str/product_details/widgets/product_image_card.dart';
import 'package:prueba_tecnica/str/product_details/widgets/purchare_card.dart';
import 'package:prueba_tecnica/str/product_details/widgets/summary_card.dart';
import 'package:prueba_tecnica/str/product_details/widgets/technical_details_card.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  bool _isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  @override
  Widget build(BuildContext context) {
    final Product product = Get.arguments as Product;

    final detailController = Get.put(
      ProductDetailController(),
      permanent: false,
    );
    detailController.initProduct(product);

    final cartController = Get.find<CartController>();
    final isDesktop = _isDesktop(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: _buildAppBar(product, cartController, isDesktop),
      body: Obx(() {
        if (detailController.isLoading.value) {
          return const CustomLoading();
        }

        return SafeArea(
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1360),
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 24 : 12,
                vertical: isDesktop ? 24 : 12,
              ),
              child:
                  isDesktop
                      ? _buildDesktopLayout(context, product, detailController)
                      : _buildMobileLayout(context, product, detailController),
            ),
          ),
        );
      }),
    );
  }

  PreferredSizeWidget _buildAppBar(
    Product product,
    CartController cartController,
    bool isDesktop,
  ) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      centerTitle: false,
      titleSpacing: isDesktop ? 24 : 16,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.brand,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: Color(0xFF111827),
            ),
          ),
          if (isDesktop)
            Text(
              product.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
            ),
        ],
      ),
      actions: [
        Obx(
          () => Stack(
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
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
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildDesktopLayout(
    BuildContext context,
    Product product,
    ProductDetailController detailController,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBreadcrumb(product),
          const SizedBox(height: 20),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Columna izquierda: imagen
              Expanded(flex: 5, child: ProductImageCard(product: product)),

              const SizedBox(width: 24),

              /// Columna derecha: resumen + compra
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    ProductSummaryCard(product: product),
                    const SizedBox(height: 20),
                    PurchaseCard(
                      product: product,
                      detailController: detailController,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          TechnicalDetailsCard(product: product),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    Product product,
    ProductDetailController detailController,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductImageCard(product: product),
          const SizedBox(height: 16),

          PurchaseCard(product: product, detailController: detailController),
          const SizedBox(height: 16),
          TechnicalDetailsCard(product: product),
        ],
      ),
    );
  }

  Widget _buildBreadcrumb(Product product) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        const Text(
          'Catálogo',
          style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
        ),
        const Icon(Icons.chevron_right, size: 16, color: Color(0xFF9CA3AF)),
        Text(
          _getCategoryName(product.categoryCode),
          style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
        ),
        const Icon(Icons.chevron_right, size: 16, color: Color(0xFF9CA3AF)),
        Text(
          product.brand,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
      ],
    );
  }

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
}
