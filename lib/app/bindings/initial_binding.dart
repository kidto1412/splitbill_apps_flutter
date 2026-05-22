import 'package:di_splitaja/features/dashboard/presentation/bindings/dashboard_binding.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:di_splitaja/core/network/dio_client.dart';
import 'package:di_splitaja/core/storage/token_storage.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Inisialisasi GetStorage
    Get.lazyPut<GetStorage>(() => GetStorage(), fenix: true);
    // Inisialisasi TokenStorage
    Get.lazyPut<TokenStorage>(() => TokenStorage(Get.find()), fenix: true);
    // Inisialisasi DioClient
    Get.lazyPut<DioClient>(() => DioClient(Get.find()), fenix: true);
    // Tambahkan binding fitur lain di sini jika sudah ada file-nya
    // Contoh:
    DashboardBinding().dependencies();
    // SplitBillBinding().dependencies();
  }
}
