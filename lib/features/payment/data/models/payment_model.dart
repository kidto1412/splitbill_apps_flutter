import '../../domain/entities/payment_entity.dart';

class PaymentModel extends PaymentEntity {
  PaymentModel({
    required String userName,
    required String userRole,
    required String userImageUrl,
    required int remainingDebt,
    required List<PaymentHistoryEntity> history,
  }) : super(
         userName: userName,
         userRole: userRole,
         userImageUrl: userImageUrl,
         remainingDebt: remainingDebt,
         history: history,
       );
}
