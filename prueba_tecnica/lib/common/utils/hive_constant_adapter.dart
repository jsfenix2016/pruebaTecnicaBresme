import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:hive_ce/hive.dart';
import 'package:prueba_tecnica/models/cart_item.dart';

Future inicializeHiveBD() async {
  if (kIsWeb) {
    // En Web, Hive usa automáticamente localStorage/IndexedDB
    // No necesitamos pasarle una ruta, solo initFlutter()
    Hive.init(null);
  } else {
    // En Móvil (Android/iOS), usamos el directorio de documentos
    final Directory appDocDirectory = await getApplicationDocumentsDirectory();
    Hive.init(appDocDirectory.path);
  }

  // Verifica y registra cada adaptador individualmente
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(CartItemHiveAdapter());
  }
}
