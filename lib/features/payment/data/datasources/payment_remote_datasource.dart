import '../../domain/entities/payment_entity.dart';

class PaymentRemoteDataSource {
  Future<PaymentEntity> getPaymentDetail(String userId) async {
    // Simulasi data
    await Future.delayed(const Duration(milliseconds: 500));
    return PaymentEntity(
      userName: 'Cica',
      userRole: 'Teman',
      userImageUrl: 'https://randomuser.me/api/portraits/women/3.jpg',
      remainingDebt: 40000,
      history: [
        PaymentHistoryEntity(
          id: '2',
          description: 'Cicilanke-2',
          amount: 20000,
          date: DateTime(2023, 12, 20),
        ),
        PaymentHistoryEntity(
          id: '1',
          description: 'Cicilanke-1',
          amount: 40000,
          date: DateTime(2023, 10, 12, 9, 15),
        ),
      ],
    );
  }

  Future<void> savePayment(String userId, int amount) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Simulasi simpan pembayaran
  }
}
