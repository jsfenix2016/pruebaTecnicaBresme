import 'package:get/get.dart';
import 'package:prueba_tecnica/common/Either/either.dart';
import 'package:prueba_tecnica/str/Onboarding_example%20copy/Data/Datasource/Local/example_data.dart';
import 'package:prueba_tecnica/str/Onboarding_example%20copy/Data/Datasource/Remote/example_service.dart';
import 'package:prueba_tecnica/str/Onboarding_example%20copy/Data/Repositories_imp/example_repositories_impl.dart';
import 'package:prueba_tecnica/str/Onboarding_example%20copy/Domain/Repositories/example_repository.dart';

class ExampleController extends GetxController {
  final ExampleRepository repository = ExampleRepositoriesImpl(
    ExampleService(),
    ExampleData(),
  );

  Future<Either<String, String>> getExampleService(String id) async {
    return await repository.getExampleService(id);
  }
}
