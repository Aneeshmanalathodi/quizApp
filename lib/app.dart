import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizapp/features/presentation/screens/home_screen.dart';
import 'core/theme/theme_controller.dart';

class TriviaXApp extends StatelessWidget {
  const TriviaXApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.put(ThemeController());

    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeController.lightTheme,
          darkTheme: themeController.darkTheme,
          themeMode:
              themeController.isDark.value ? ThemeMode.dark : ThemeMode.light,
          home: const HomeScreen(),
        ));
  }
}