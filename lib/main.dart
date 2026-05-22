import 'package:di_splitaja/app/bindings/initial_binding.dart';
import 'package:di_splitaja/app/routes/app_pages.dart';
import 'package:di_splitaja/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const SplitinApps());
}

class SplitinApps extends StatelessWidget {
  const SplitinApps({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Splitin',
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.login,
      getPages: AppPages.pages,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F7A8C)),
        useMaterial3: true,
      ),
    );
  }
}
