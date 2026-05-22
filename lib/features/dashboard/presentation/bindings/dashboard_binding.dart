import 'package:di_splitaja/features/dashboard/domain/repositories/split_bill_repository.dart';
import 'package:get/get.dart';
import '../../data/datasources/split_bill_local_datasource.dart';
import '../../data/repositories/split_bill_repository_impl.dart';
import '../../domain/usecases/get_recent_split_bills.dart';
import '../controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    // Inject interface, bukan hanya implementasi
    Get.lazyPut<SplitBillLocalDataSource>(() => SplitBillLocalDataSourceImpl());
    Get.lazyPut<SplitBillRepository>(() => SplitBillRepositoryImpl(Get.find()));
    Get.lazyPut(() => GetRecentSplitBills(Get.find()));
    Get.lazyPut(() => DashboardController(Get.find()));
  }
}
