import 'package:get/get.dart';
import '../../domain/entities/split_bill_entity.dart';
import '../../domain/usecases/get_recent_split_bills.dart';

class DashboardController extends GetxController {
  final GetRecentSplitBills getRecentSplitBills;
  DashboardController(this.getRecentSplitBills);

  var recentSplitBills = <SplitBillEntity>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchRecentSplitBills();
  }

  Future<void> fetchRecentSplitBills() async {
    isLoading.value = true;
    recentSplitBills.value = await getRecentSplitBills();
    isLoading.value = false;
  }
}
