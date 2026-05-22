import '../../domain/entities/payment_entity.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_remote_datasource.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDataSource remote;
  PaymentRepositoryImpl([PaymentRemoteDataSource? remote])
    : remote = remote ?? PaymentRemoteDataSource();

  @override
  Future<PaymentEntity> getPaymentDetail(String userId) {
    return remote.getPaymentDetail(userId);
  }

  @override
  Future<void> savePayment(String userId, int amount) {
    return remote.savePayment(userId, amount);
  }
}
