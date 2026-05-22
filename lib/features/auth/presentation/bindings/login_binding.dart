import 'package:get/get.dart';
import '../controllers/login_controller.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../data/repositories/auth_repository_impl.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController(LoginUseCase(AuthRepositoryImpl())));
  }
}
