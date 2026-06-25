import 'dart:io';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prueba_tecnica/common/Routers/routers.dart';
import 'package:prueba_tecnica/common/utils/hive_constant_adapter.dart';
import 'package:prueba_tecnica/str/cart/controller/cart_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    // En Móvil (Android/iOS), usamos el directorio de documentos
    DartPluginRegistrant.ensureInitialized();
  }
  await inicializeHiveBD();

  Get.put(CartController(), permanent: false);
  runApp(const MainApp(initial: 'productlist'));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.initial});
  final String initial;

  @override
  Widget build(BuildContext context) {
    // notificationAlert(context);

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: initial,
      getPages: appRoute,

      //translations: Languages(), // Tus traducciones
      locale: Get.deviceLocale,
      fallbackLocale: const Locale('en', 'US'),
      builder: (context, child) {
        return child!;
      },
      // theme:
      //     Platform.isIOS
      //         ? ThemeData(
      //           cupertinoOverrideTheme: const CupertinoThemeData(
      //             primaryColor: Color.fromARGB(255, 255, 249, 249),
      //           ),
      //         )
      //         : ThemeData(primaryColor: Color.fromARGB(255, 255, 249, 249)),
    );
  }
}
