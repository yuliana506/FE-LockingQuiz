import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quizz_app/bindings/general_bindings.dart';
import 'package:quizz_app/startup_gate.dart';
import 'package:quizz_app/util/routes/app_pages.dart';
import 'package:quizz_app/util/theme/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isOnboardingDone =
        GetStorage().read<bool>('isOnboardingDone') ?? false;

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: GeneralBindings(),
      getPages: AppPages.pages,
      theme: CthemeApp.lightTheme,
      darkTheme: CthemeApp.darkTheme,
      themeMode: ThemeMode.system,
      home: const StartupGate()
    );
  }
}