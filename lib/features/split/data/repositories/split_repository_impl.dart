import '../../domain/entities/split_entity.dart';
import '../../domain/repositories/split_repository.dart';
import '../models/split_model.dart';

class SplitRepositoryImpl implements SplitRepository {
  @override
  Future<void> addSplit(SplitEntity split) async {
    // Simulasi penyimpanan, bisa diubah ke API/local storage
    final model = SplitModel(
      eventName: split.eventName,
      totalAmount: split.totalAmount,
      selectedContacts: split.selectedContacts,
    );
    // TODO: Implementasi penyimpanan
    print('Split disimpan: ${model.toJson()}');
  }
}
