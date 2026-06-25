import 'package:get/get.dart';
import 'package:prueba_tecnica/str/cart/Page/cart_page.dart';
import 'package:prueba_tecnica/str/checkout/Page/checkout_page.dart';
import 'package:prueba_tecnica/str/product_details/Page/product_details_page.dart';
import 'package:prueba_tecnica/str/product_list/Page/product_list_page.dart';

final List<GetPage> appRoute = [
  GetPage(name: '/productlist', page: () => ProductListPage()),

  GetPage(name: '/product-detail', page: () => ProductDetailPage()),

  GetPage(name: '/cart', page: () => CartPage()),

  GetPage(name: '/checkout', page: () => CheckoutPage()),
];
