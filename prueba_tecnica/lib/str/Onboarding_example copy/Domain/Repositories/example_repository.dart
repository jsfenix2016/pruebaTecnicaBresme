import 'package:prueba_tecnica/common/Either/either.dart';

abstract class ExampleRepository {
  Future<Either<String, String>> getExampleService(String idUser);
}
