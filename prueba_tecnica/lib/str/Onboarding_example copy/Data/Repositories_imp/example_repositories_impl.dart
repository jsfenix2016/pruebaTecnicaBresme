import 'package:prueba_tecnica/common/Either/either.dart';
import 'package:prueba_tecnica/str/Onboarding_example%20copy/Data/Datasource/Local/example_data.dart';
import 'package:prueba_tecnica/str/Onboarding_example%20copy/Data/Datasource/Remote/example_service.dart';
import 'package:prueba_tecnica/str/Onboarding_example%20copy/Domain/Repositories/example_repository.dart';

class ExampleRepositoriesImpl implements ExampleRepository {
  final ExampleService exampleService;
  final ExampleData exampleData;
  ExampleRepositoriesImpl(this.exampleService, this.exampleData);

  @override
  Future<Either<String, String>> getExampleService(String idUser) async {
    return await exampleData.getExampleService(idUser);
  }
}
