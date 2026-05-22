import '../../domain/entities/split_bill_entity.dart';
import '../../domain/repositories/split_bill_repository.dart';
import '../datasources/split_bill_local_datasource.dart';

class SplitBillRepositoryImpl implements SplitBillRepository {
  final SplitBillLocalDataSource localDataSource;
  SplitBillRepositoryImpl(this.localDataSource);

  @override
  Future<List<SplitBillEntity>> getRecentSplitBills() async {
    return await localDataSource.getRecentSplitBills();
  }
}
