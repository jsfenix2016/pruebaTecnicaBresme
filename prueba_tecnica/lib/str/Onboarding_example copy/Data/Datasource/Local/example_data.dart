import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:prueba_tecnica/common/Either/either.dart';
import 'package:prueba_tecnica/common/Either/subclass.dart';

class ExampleData {
  Future<Either<String, String>> getExampleService(String idUser) async {
    try {
      var jsonString = await rootBundle.loadString('assets/mocks/.json');
      var jsonData = json.decode(jsonString);

      if (jsonData is Map<String, dynamic>) {
        return Right("example");
      } else {
        return const Left('Formato de JSON no válido');
      }
    } catch (e, stackTrace) {
      debugPrint('Error al obtener los datos: $e');
      debugPrint('Stack trace: $stackTrace');
      return Left('Error al obtener los datos: ${e.toString()}');
    }
  }
}
