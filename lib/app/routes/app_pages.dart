import 'package:di_splitaja/features/auth/presentation/bindings/login_binding.dart';
import 'package:di_splitaja/features/auth/presentation/bindings/register_binding.dart';
import 'package:di_splitaja/features/auth/presentation/pages/login_page.dart';
import 'package:di_splitaja/features/auth/presentation/pages/register_page.dart';
import 'package:di_splitaja/features/payment/presentation/bindings/payment_binding.dart';
import 'package:di_splitaja/features/payment/presentation/pages/payment_page.dart';
import 'package:di_splitaja/features/split/presentation/pages/split_summary_page.dart';
import 'package:get/get.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/dashboard/presentation/bindings/dashboard_binding.dart';
import '../../features/split/presentation/pages/add_split_page.dart';
import '../../features/split/presentation/bindings/add_split_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardPage(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.addSplit,
      page: () => AddSplitPage(),
      binding: AddSplitBinding(),
    ),
    GetPage(
      name: AppRoutes.splitSummary,
      page: () => SplitSummaryPage(),
      binding: AddSplitBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.payment,
      page: () => PaymentPage(userId: Get.arguments as String),
      binding: PaymentBinding(), // Sesuaikan dengan kebutuhan
    ),
    // Tambahkan GetPage lain sesuai kebutuhan
  ];
}
