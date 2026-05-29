import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserController extends GetxController {
  var userName = "".obs;
  var userEmail = "".obs;
  var userPassword = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  // تحميل البيانات من SharedPreferences عند تشغيل التطبيق
  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    userName.value = prefs.getString('userName') ?? "";
    userEmail.value = prefs.getString('userEmail') ?? "";
    userPassword.value = prefs.getString('userPassword') ?? "";
  }

  // حفظ البيانات بعد التسجيل أو تعديل المعلومات
  Future<void> saveUserData(String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', name);
    await prefs.setString('userEmail', email);
    await prefs.setString('userPassword', password);

    userName.value = name;
    userEmail.value = email;
    userPassword.value = password;
  }

  // مسح بيانات المستخدم عند تسجيل الخروج
  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userName');
    await prefs.remove('userEmail');
    await prefs.remove('userPassword');

    userName.value = "";
    userPassword.value = "";
  }

  // التحقق إذا المستخدم مسجل الدخول مسبقًا
  bool get isLoggedIn => userEmail.value.isNotEmpty;
}
