import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/user_controller.dart';
import 'package:get/get.dart';

class AccountInfo extends StatelessWidget {
  AccountInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    // بيانات المستخدم (يفضل لاحقًا جلبها من قاعدة بيانات أو API)
    final String userName = "محمد الحكمي";
    final String userEmail = "example@email.com";
    final String userPassword = "********";

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'account info'.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: width * 0.055,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Get.back(),
        ),
      ),

      // جسم الصفحة
      body: Padding(
        padding: EdgeInsets.all(width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.03),

            // صورة المستخدم
            Center(
              child: CircleAvatar(
                radius: width * 0.15,
                backgroundColor: const Color.fromARGB(255, 196, 188, 188),
                child: Icon(
                  Icons.person,
                  size: width * 0.18,
                  color: Colors.grey[700],
                ),
              ),
            ),

            SizedBox(height: height * 0.04),

            // بطاقة عرض البيانات
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.all(width * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('name', userController.userName, width),
                    Divider(),
                    _buildInfoRow('email', userController.userEmail, width),
                    Divider(),
                    _buildInfoRow(
                        'password', userController.userPassword, width),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // زر تعديل المعلومات
            SingleChildScrollView(
              child: Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.defaultDialog(
                      title: "تعديل المعلومات",
                      content: Column(
                        children: [
                          TextField(
                            controller: TextEditingController(
                                text: userController.userName.value.tr),
                            onChanged: (val) =>
                                userController.userName.value = val,
                            decoration:
                                const InputDecoration(labelText: "name"),
                          ),
                          TextField(
                            controller: TextEditingController(
                                text: userController.userEmail.value.tr),
                            onChanged: (val) =>
                                userController.userEmail.value = val,
                            decoration:
                                const InputDecoration(labelText: "email"),
                          ),
                          TextField(
                            controller: TextEditingController(
                                text: userController.userPassword.value),
                            onChanged: (val) =>
                                userController.userPassword.value = val,
                            decoration:
                                const InputDecoration(labelText: "password"),
                          ),
                        ],
                      ),
                      textConfirm: "save".tr,
                      onConfirm: () {
                        userController.saveUserData(
                          userController.userName.value,
                          userController.userEmail.value,
                          userController.userPassword.value,
                        );
                        Get.back();
                      },
                      textCancel: "cancel".tr,
                    );
                  },
                  icon: const Icon(
                    Icons.edit,
                    color: Colors.white,
                  ),
                  label: Text(
                    'Edit information'.tr,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A49F6),
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.10,
                      vertical: height * 0.015,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.03),
          ],
        ),
      ),
    );
  }

  final UserController userController = Get.find();
  // ويدجت صغيرة لعرض صف واحد من المعلومات
  Widget _buildInfoRow(String title, RxString value, double width) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: width * 0.015),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title.tr,
            style: TextStyle(
              fontSize: width * 0.045,
              fontWeight: FontWeight.bold,
            ),
          ),
          Obx(() => Text(
                value.value,
                style:
                    TextStyle(fontSize: width * 0.04, color: Colors.grey[700]),
              )),
        ],
      ),
    );
  }
}
