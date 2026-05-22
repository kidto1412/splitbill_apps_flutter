import 'package:di_splitaja/features/payment/domain/entities/payment_entity.dart';

abstract class PaymentRepository {
  Future<PaymentEntity> getPaymentDetail(String userId);
  Future<void> savePayment(String userId, int amount);
}
