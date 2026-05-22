import 'package:get/get.dart';
import '../controllers/payment_controller.dart';
import '../../domain/usecases/payment_usecases.dart';
import '../../data/repositories/payment_repository_impl.dart';

class PaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => PaymentController(
        GetPaymentDetailUseCase(PaymentRepositoryImpl()),
        SavePaymentUseCase(PaymentRepositoryImpl()),
      ),
    );
  }
}
