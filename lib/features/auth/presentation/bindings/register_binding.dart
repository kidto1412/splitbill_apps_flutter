import 'package:get/get.dart';
import '../controllers/register_controller.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/datasources/auth_remote_datasource.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => RegisterController(
        RegisterUseCase(AuthRepositoryImpl(AuthRemoteDataSource())),
      ),
    );
  }
}
