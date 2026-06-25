// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

import 'package:prueba_tecnica/main.dart';
import 'package:prueba_tecnica/models/cart_item.dart';

void main() {
  setUpAll(() async {
    // 1. Creamos una carpeta temporal exclusiva para este test
    final tempDir = Directory.systemTemp.createTempSync('hive_test_');

    // 2. Inicializamos Hive en esa carpeta (sin usar path_provider)
    Hive.init(tempDir.path);

    // 3. Registramos el adapter
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(CartItemHiveAdapter());
    }
  });

  tearDownAll(() async {
    // Limpieza: cerramos Hive al terminar los tests
    await Hive.close();
  });
  testWidgets('La app inicia y muestra la estructura de la lista', (
    WidgetTester tester,
  ) async {
    // Construimos la app
    await tester.pumpWidget(MainApp(initial: 'productlist'));

    // Damos tiempo a que Flutter renderice el primer frame
    await tester.pump();

    // Verificamos que el AppBar está presente
    expect(find.text('Catálogo Bresme'), findsOneWidget);

    // Verificamos que el buscador está presente (parte del FilterBar)
    expect(find.byType(TextField), findsOneWidget);

    // Si el JSON carga rápido, deberíamos ver productos.
    // Si tarda un poco, podemos esperar un settle
    await tester.pumpAndSettle();

    // Verificamos que al menos uno de los productos del Excel aparece
    // Usamos un texto que sabemos que está en el JSON
    expect(find.text('TM BOLSA DE HERRAMIENTAS 40CM'), findsOneWidget);
  });
}
