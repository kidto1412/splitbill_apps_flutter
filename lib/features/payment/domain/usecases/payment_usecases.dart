import '../entities/payment_entity.dart';
import '../repositories/payment_repository.dart';

class GetPaymentDetailUseCase {
  final PaymentRepository repository;
  GetPaymentDetailUseCase(this.repository);

  Future<PaymentEntity> call(String userId) async {
    return await repository.getPaymentDetail(userId);
  }
}

class SavePaymentUseCase {
  final PaymentRepository repository;
  SavePaymentUseCase(this.repository);

  Future<void> call(String userId, int amount) async {
    await repository.savePayment(userId, amount);
  }
}
