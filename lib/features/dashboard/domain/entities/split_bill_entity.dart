import 'package:di_splitaja/features/dashboard/domain/entities/user_entity.dart';

class SplitBillEntity {
  final String id;
  final String eventName;
  final double totalAmount;
  final List<UserEntity> members;
  final DateTime date;

  SplitBillEntity({
    required this.id,
    required this.eventName,
    required this.totalAmount,
    required this.members,
    required this.date,
  });
}
