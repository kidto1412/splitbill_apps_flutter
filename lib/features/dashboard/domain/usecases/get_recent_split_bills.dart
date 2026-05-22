import '../entities/split_bill_entity.dart';
import '../repositories/split_bill_repository.dart';

class GetRecentSplitBills {
  final SplitBillRepository repository;
  GetRecentSplitBills(this.repository);

  Future<List<SplitBillEntity>> call() async {
    return await repository.getRecentSplitBills();
  }
}
