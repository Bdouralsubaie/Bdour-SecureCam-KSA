import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/connection.dart';
import 'package:flutter_application_1/home.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/login.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _obscurePassword = true;
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> registerUser() async {
    try {
      var url =
          Uri.parse("http://$ip/sec_cam/register.php"); // رابط API المحلي

      var response = await http.post(url, body: {
        "name": nameController.text,
        "email": emailController.text,
        "password": passwordController.text,
      });
      var data = jsonDecode(response.body);
      if (data["status"] == "success") {
        // عرض رسالة نجاح
        showDialog(
          context: context,
          builder: (context) {
            return Stack(
              alignment: Alignment.topCenter,
              children: [
                const AlertDialog(
                  content: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      "تم التسجيل  بنجاح       ✅",
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Cairo"),
                    ),
                  ),
                ),
              ],
            );
          },
        );
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("تم التسجيل بنجاح!🎉"),
          backgroundColor: Colors.green,
        ));
      } else if (data["status"] == "error") {
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(data["message"]),
          backgroundColor: Colors.orange,
        ));
        return Get.offAll(
          () => const Login(),
          transition: Transition.zoom,
        );
      } else {
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(data["message"]),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      Get.back();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("تحقق من إتصالك بالانترنت"),
        backgroundColor: Colors.red,
      ));
      return null;
    }
    await Future.delayed(const Duration(seconds: 3)); // تأخير بسيط قبل الانتقال
    Get.offAll(
      () => const Home(),
      transition: Transition.zoom,
      // arguments: {
      //   'username': usernamecontroller.text,
      //   'city': citycontroller.selectedProvince.value,
      //   'phone': phonecontroller.text,
      // },
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.07, vertical: height * 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/create.png",
                    height: height * 0.11,
                  ),
                ),
                SizedBox(height: height * 0.04),
                Center(
                  child: Text(
                    'تسجيل حساب جديد'.tr,
                    style: TextStyle(
                      fontSize: width * 0.07,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.03),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'name'.tr,
                    prefixIcon: const Icon(Icons.person_outline),
                    border: const OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: height * 0.02),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: 'email'.tr,
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: const OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: height * 0.02),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                  controller: passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'password'.tr,
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                ),
                SizedBox(height: height * 0.04),
                SizedBox(
                  width: double.infinity,
                  height: height * 0.07,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (nameController.text.isNotEmpty &&
                          emailController.text.isNotEmpty &&
                          passwordController.text.isNotEmpty) {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFF1A49F6),
                                strokeWidth: 4,
                                backgroundColor: Colors.white,
                              ),
                            );
                          },
                        );
                        await registerUser();
                      } else {
                        Get.snackbar("خطأ", "يرجى ملء جميع الحقول",
                            backgroundColor: Color(0xFF1A49F6),
                            colorText: Colors.white);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A49F6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(width * 0.09),
                      ),
                    ),
                    child: Text(
                      'إنشاء حساب'.tr,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: height * 0.03,
                          color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.03),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: null,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text('or continue with'),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                SizedBox(height: height * 0.03),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialButton('assets/images/facebook.png',
                        'https://www.facebook.com/signup'),
                    SizedBox(width: width * 0.05),
                    _socialButton('assets/images/google.png',
                        'https://accounts.google.com/signup'),
                    SizedBox(width: width * 0.05),
                    _socialButton('assets/images/apple.png',
                        'https://appleid.apple.com/account'),
                  ],
                ),
                SizedBox(height: height * 0.03),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('already_have_account'.tr),
                    GestureDetector(
                      onTap: () {
                        Get.offAll(() => const Login(),
                            transition: Transition.zoom,
                            duration: Duration(milliseconds: 600));
                      },
                      child: Text(
                        'sign_in'.tr,
                        style: const TextStyle(
                          color: Color(0xFF1A49F6),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.03),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialButton(String asset, String url) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () async {
        final Uri uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تعذر فتح الرابط')),
          );
        }
      },
      child: Container(
        width: width * 0.14,
        height: height * 0.06,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Center(
          child: Image.asset(asset, width: width * 0.07, height: height * 0.07),
        ),
      ),
    );
  }
}
