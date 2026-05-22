import 'package:get/get.dart';
import '../../domain/entities/payment_entity.dart';
import '../../domain/usecases/payment_usecases.dart';

class PaymentController extends GetxController {
  final GetPaymentDetailUseCase getDetailUseCase;
  final SavePaymentUseCase savePaymentUseCase;

  PaymentController(this.getDetailUseCase, this.savePaymentUseCase);

  var payment = Rxn<PaymentEntity>();
  var isLoading = false.obs;
  var amountController = ''.obs;

  Future<void> loadPayment(String userId) async {
    isLoading.value = true;
    payment.value = await getDetailUseCase(userId);
    isLoading.value = false;
    amountController.value = payment.value?.remainingDebt.toString() ?? '0';
  }

  Future<void> savePayment(String userId) async {
    final amount = int.tryParse(amountController.value) ?? 0;
    await savePaymentUseCase(userId, amount);
    await loadPayment(userId);
  }
}
