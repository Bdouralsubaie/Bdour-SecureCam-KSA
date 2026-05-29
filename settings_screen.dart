import 'package:flutter/material.dart';
import 'package:flutter_application_1/account_info.dart';
import 'package:flutter_application_1/controller/them_controller.dart';
import 'package:get/get.dart';
import 'controller/lang_controller.dart';
import 'main.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find();
    final localeController =
        Get.find<LocaleController>(); // إضافة المتحكم باللغة
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text('setting'.tr,
            style:
                TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.06)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(height * 0.020),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text('account info'.tr),
                trailing: Icon(Icons.arrow_forward_ios, size: height * 0.03),
                onTap: () {
                  Get.to(AccountInfo(),
                      transition: Transition.zoom,
                      duration: const Duration(milliseconds: 600));
                },
              ),
              SwitchListTile(
                secondary: const Icon(Icons.notifications_none),
                title: Text('notifications'.tr),
                value: true,
                onChanged: (v) {},
                activeColor: const Color(0xFF1A49F6),
              ),
              Obx(() => SwitchListTile(
                    secondary: const Icon(Icons.nightlight_round),
                    title: Text('dark_mode'.tr),
                    value: themeController.isDarkMode.value,
                    onChanged: (value) => themeController.toggleTheme(),
                    activeColor: const Color(0xFF1A49F6),
                  )),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text('language'.tr),
                trailing: Icon(Icons.arrow_forward_ios, size: height * 0.03),
                onTap: () {
                  Get.defaultDialog(
                    title: 'language'.tr,
                    content: Column(
                      children: [
                        ListTile(
                          title: Text('arabic'.tr),
                          onTap: () {
                            //  Get.updateLocale(const Locale('ar', 'SA'));
                            localeController.changeLocale('ar');
                            Get.back();
                          },
                        ),
                        ListTile(
                          title: Text('english'.tr),
                          onTap: () {
                            //Get.updateLocale(const Locale('en', 'US'));
                            localeController.changeLocale('en');
                            Get.back();
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
