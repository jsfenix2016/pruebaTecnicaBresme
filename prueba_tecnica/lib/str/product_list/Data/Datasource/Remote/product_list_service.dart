import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:prueba_tecnica/common/Either/either.dart';
import 'package:prueba_tecnica/common/Either/subclass.dart';
import 'package:prueba_tecnica/common/constants/constants_api.dart';

class ProductListService {
  Future<Either<String, String>> getExampleService(String idUser) async {
    try {
      final authData = {
        "id": "userModel.email",
        "pass": "(userModel.pass)",
        //"pass": await ManagerSecurity().encrypte(password),
      };

      final resp = await http.post(
        Uri.parse("${ConstantApi.baseApi}/getProduct"),
        body: json.encode(authData),
      );

      var decodeResp = json.decode(resp.body);

      // Si es un Map
      if (decodeResp is Map<String, dynamic>) {
        return Right("example");
      } else {
        return const Left('Formato de JSON no válido');
      }
    } catch (e) {
      return Left('Error al obtener los datos: ${e.toString()}');
    }
  }
}
