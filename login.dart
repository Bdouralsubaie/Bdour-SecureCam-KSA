import 'dart:convert';
import 'package:flutter_application_1/connection.dart';
import 'package:flutter_application_1/controller/user_controller.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/home.dart';
import 'package:flutter_application_1/signup_screen.dart';
import 'package:flutter_application_1/vulnerabilities_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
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

  final UserController userController = Get.put(UserController());
  Future<void> _loginUser() async {
    final email = nameController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("خطأ", "يرجى ملء جميع الحقول",
          backgroundColor: Color(0xFF1A49F6), colorText: Colors.white);
      return;
    }

    // ✅ تحقق من الاتصال بالإنترنت
    try {
      final test = await http
          .get(Uri.parse('http://$ip/sec_cam/login.php'))
          .timeout(const Duration(seconds: 5));
      if (test.statusCode != 200) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('تحقق من اتصال الإنترنت'),
          backgroundColor: Colors.red,
        ));
        return;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('تحقق من اتصال الإنترنت'),
        backgroundColor: Colors.red,
      ));
      return;
    }

    // ✅ إذا الإنترنت متوفر، أرسل البيانات إلى السيرفر
    try {
      final url = Uri.parse('http://$ip:89/sec_cam/login.php');
      final response = await http.post(url, body: {
        'email': email,
        'password': password,
      });

      final data = json.decode(response.body);

      if (data["status"] == "success") {
        await userController.saveUserData(
          data["user"]["name"],
          data["user"]["email"],
          passwordController.text,
        );
        // عرض رسالة نجاح
        showDialog(
          context: context,
          builder: (context) {
            return const AlertDialog(
              content: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "تم تسجيل الدخول بنجاح ✅",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        );

        await Future.delayed(const Duration(seconds: 2));
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(data["message"]),
          backgroundColor: Colors.green,
        ));
        // الانتقال للصفحة الرئيسية
       // Get.offAll(() => const Home(),
         //   transition: Transition.zoom,
           // duration: const Duration(milliseconds: 600));
      } else if (data["status"] == "invalid") {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(data["message"]),
          backgroundColor: Colors.red,
        ));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('حدث خطأ أثناء تسجيل الدخول'),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('خطأ في الاتصال بالسيرفر$e'),
        backgroundColor: Colors.red,
      ));
    }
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
                    "assets/images/login.png",
                    height: height * 0.11,
                    // width: width * 0.20,
                  ),
                ),
                SizedBox(height: height * 0.05),
                Center(
                  child: Text(
                    'تسجيل الدخول الى حسابك',
                    style: TextStyle(
                      fontSize: width * 0.07,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.05),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'البريد الالكتروني',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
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
                    labelText: 'كلمة المرور',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.visibility_off),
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
                    onPressed: _loginUser,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A49F6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(width * 0.09),
                      ),
                    ),
                    child: Text(
                      'تسجيل الدخول',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: height * 0.03,
                          color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {
                      Get.offAll(() => Home(),
                          transition: Transition.zoom,
                          duration: const Duration(milliseconds: 600));
                    },
                    child: const Text(
                      'هل نسيت كلمة المرور؟',
                      style: TextStyle(color: Color(0xFF1A49F6)),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.01),
                Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Text('or continue with'),
                    ),
                    Expanded(child: Divider()),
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
                SizedBox(height: height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("ليس لديك حساب؟ "),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => const SignUpScreen(),
                            transition: Transition.zoom,
                            duration: Duration(milliseconds: 600));
                      },
                      child: const Text(
                        'تسجيل حساب',
                        style: TextStyle(
                          color: Color(0xFF1A49F6),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.04),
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
