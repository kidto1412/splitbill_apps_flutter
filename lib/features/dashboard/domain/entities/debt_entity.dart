import 'package:di_splitaja/features/dashboard/domain/entities/user_entity.dart';

class DebtEntity {
  final String id;
  final UserEntity from;
  final UserEntity to;
  final double amount;
  final String description;
  final DateTime date;

  DebtEntity({
    required this.id,
    required this.from,
    required this.to,
    required this.amount,
    required this.description,
    required this.date,
  });
}
