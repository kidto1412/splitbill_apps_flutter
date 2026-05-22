import '../models/split_bill_model.dart';

abstract class SplitBillLocalDataSource {
  Future<List<SplitBillModel>> getRecentSplitBills();
}

class SplitBillLocalDataSourceImpl implements SplitBillLocalDataSource {
  @override
  Future<List<SplitBillModel>> getRecentSplitBills() async {
    // Dummy data
    return [];
  }
}
