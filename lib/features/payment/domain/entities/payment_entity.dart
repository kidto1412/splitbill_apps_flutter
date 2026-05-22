class PaymentHistoryEntity {
  final String id;
  final String description;
  final int amount;
  final DateTime date;

  PaymentHistoryEntity({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
  });
}

class PaymentEntity {
  final String userName;
  final String userRole;
  final String userImageUrl;
  final int remainingDebt;
  final List<PaymentHistoryEntity> history;

  PaymentEntity({
    required this.userName,
    required this.userRole,
    required this.userImageUrl,
    required this.remainingDebt,
    required this.history,
  });
}
