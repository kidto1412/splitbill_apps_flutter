import '../entities/split_bill_entity.dart';

abstract class SplitBillRepository {
  Future<List<SplitBillEntity>> getRecentSplitBills();
  // Tambahkan method lain sesuai kebutuhan
}
