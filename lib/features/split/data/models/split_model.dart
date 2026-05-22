import '../../domain/entities/split_entity.dart';

class SplitModel extends SplitEntity {
  SplitModel({
    required String eventName,
    required int totalAmount,
    required List<String> selectedContacts,
  }) : super(
         eventName: eventName,
         totalAmount: totalAmount,
         selectedContacts: selectedContacts,
       );

  factory SplitModel.fromJson(Map<String, dynamic> json) {
    return SplitModel(
      eventName: json['eventName'],
      totalAmount: json['totalAmount'],
      selectedContacts: List<String>.from(json['selectedContacts'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'eventName': eventName,
      'totalAmount': totalAmount,
      'selectedContacts': selectedContacts,
    };
  }
}
