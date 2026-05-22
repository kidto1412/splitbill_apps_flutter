import '../../domain/entities/split_bill_entity.dart';
import '../../domain/entities/user_entity.dart';

class SplitBillModel extends SplitBillEntity {
  SplitBillModel({
    required String id,
    required String eventName,
    required double totalAmount,
    required List<UserEntity> members,
    required DateTime date,
  }) : super(
         id: id,
         eventName: eventName,
         totalAmount: totalAmount,
         members: members,
         date: date,
       );

  factory SplitBillModel.fromJson(Map<String, dynamic> json) {
    return SplitBillModel(
      id: json['id'],
      eventName: json['eventName'],
      totalAmount: json['totalAmount'],
      members:
          (json['members'] as List)
              .map((e) => UserEntity(id: e['id'], name: e['name']))
              .toList(),
      date: DateTime.parse(json['date']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'eventName': eventName,
    'totalAmount': totalAmount,
    'members': members.map((e) => {'id': e.id, 'name': e.name}).toList(),
    'date': date.toIso8601String(),
  };
}
