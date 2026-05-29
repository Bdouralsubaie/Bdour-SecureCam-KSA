import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/user_controller.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/home.dart';
import 'add_camera_screen.dart';
import 'controller/lang_controller.dart';
import 'login.dart';
import 'security_camera_screen.dart';
import 'settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'controller/them_controller.dart';

// class LocaleController extends GetxController {
//   var locale = const Locale('ar', 'SA').obs;

//   void changeLocale(String langCode) {
//     if (langCode == 'ar') {
//       locale.value = const Locale('ar', 'SA');
//     } else {
//       locale.value = const Locale('en', 'US');
//     }
//     Get.updateLocale(locale.value);
//   }
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localeController = Get.put(LocaleController());
  await localeController.loadSavedLanguage(); // تحميل اللغة المحفوظة
  final themeController = Get.put(ThemeController());
  await Future.delayed(
      const Duration(milliseconds: 200)); // انتظار تحميل SharedPreferences

  runApp(MyApp(
      themeController: themeController, localeController: localeController));
}

class MyApp extends StatelessWidget {
  final ThemeController themeController;
  final LocaleController localeController;
  MyApp(
      {super.key,
      required this.themeController,
      required this.localeController});
  // final ThemeController themeController = Get.put(ThemeController());
  final UserController userController = Get.put(UserController());
  @override
  Widget build(BuildContext context) {
    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          translations: AppTranslations(),
          //   locale: localeController.locale.value,
          // // 👈 هنا التغيير
          locale: localeController.currentLocale.value,
          fallbackLocale: const Locale('ar'),
          theme: ThemeData.light().copyWith(
              textTheme: ThemeData.light().textTheme.apply(
                    fontFamily: "Cairo",
                  )),
          darkTheme: ThemeData(
            fontFamily: "Cairo",
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF18191A),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF23272F),
              foregroundColor: Colors.white,
              iconTheme: IconThemeData(color: Colors.white),
              titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Colors.white),
              bodyMedium: TextStyle(color: Colors.white),
              bodySmall: TextStyle(color: Colors.white70),
              titleLarge: TextStyle(color: Colors.white),
              titleMedium: TextStyle(color: Colors.white),
              titleSmall: TextStyle(color: Colors.white),
              labelLarge: TextStyle(color: Colors.white),
              labelMedium: TextStyle(color: Colors.white),
              labelSmall: TextStyle(color: Colors.white),
            ),
            iconTheme: const IconThemeData(color: Colors.white),
            cardColor: const Color(0xFF23272F),
            dialogBackgroundColor: const Color(0xFF23272F),
            switchTheme: SwitchThemeData(
              thumbColor: MaterialStateProperty.all(Colors.white),
              trackColor: MaterialStateProperty.all(Colors.white24),
            ),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF1A49F6),
              secondary: Colors.white,
              onPrimary: Colors.white,
              onSecondary: Colors.black,
              surface: Color(0xFF23272F),
              onSurface: Colors.white,
            ),
          ),
          themeMode: themeController.isDarkMode.value
              ? ThemeMode.dark
              : ThemeMode.light,
          home: userController.isLoggedIn ? const Home() : const Login(),
        ));
  }
}
