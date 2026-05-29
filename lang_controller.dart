// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter/material.dart';

// class LanguageController extends GetxController {
//   static const String _keyLang = 'langCode';

//   // اختياري: جعلها observable لو أردت واجهة تتفاعل مع تغير اللغة
//   var currentLocale = Locale('ar').obs;
//   @override
//   void onInit() {
//     super.onInit();
//     loadSavedLanguage();
//   }

//   // استدعاء عند بداية التطبيق لتحميل اللغة المحفوظة
//   Future<void> loadSavedLanguage() async {
//     final prefs = await SharedPreferences.getInstance();
//     final saved = prefs.getString(_keyLang) ?? 'ar'; // الافتراضي عربي
//     currentLocale.value = Locale(saved);
//     Get.updateLocale(currentLocale.value);
//   }

//   // تغيير اللغة وحفظها
//   Future<void> changeLanguage(String langCode) async {
//     final locale = Locale(langCode);
//     currentLocale.value = locale;
//     Get.updateLocale(locale);

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(_keyLang, langCode);
//   }
// }

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class LocaleController extends GetxController {
  static const String keyLang = 'langCode';
  var currentLocale = const Locale('ar').obs; // الافتراضي العربية

  @override
  void onInit() {
    super.onInit();
    loadSavedLanguage();
  }

  /// تحميل اللغة المحفوظة من SharedPreferences
  Future<void> loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString(keyLang) ?? 'ar'; // الافتراضي عربي
    currentLocale.value = Locale(savedLang);
    Get.updateLocale(currentLocale.value);
  }

  /// تغيير اللغة وحفظها
  Future<void> changeLocale(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyLang, langCode);

    currentLocale.value = Locale(langCode);
    Get.updateLocale(currentLocale.value);
  }
}

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar_AR': <String, String>{
          'home': 'الرئيسية',
          'report': 'التقارير',
          'message': 'التنبيهات',
          'setting': 'الإعدادات',
          'sign_in': 'تسجيل الدخول',
          'sign_in_title': 'تسجيل الدخول إلى حسابك',
          'sign_up': 'إنشاء حساب',
          'create_account': 'أنشئ حسابك',
          'name': 'الاسم',
          'email': 'البريد الإلكتروني',
          'password': 'كلمة المرور',
          'see_all': 'عرض الكل',
          'living': 'مباشر',
          'security_camera': 'كاميرات المراقبة',
          'vulnerabilities': 'التبيهات',
          'add_camera': 'إضافة كاميرا',
          'all_cameras': ' الكاميرات',
          'account info': 'معلومات الحساب',
          'notifications': 'التنبيهات',
          'dark_mode': 'الوضع الليلي',
          'language': 'اللغة',
          'english': 'الإنجليزية',
          'arabic': 'العربية',
          'already_have_account': 'لديك حساب بالفعل؟ ',
          'dont_have_account': 'ليس لديك حساب؟ ',
          'or_continue_with': 'أو تابع عبر',
          'forgot_password': 'نسيت كلمة المرور؟',
          'watching': 'مشاهدة',
          'jeddah branch': 'فرع جدة',
          'riyadh branch': 'فرع الرياض',
          'dammam branch': 'فرع الدمام',
          'taif branch': 'فرع الطائف',
          'review': 'مراجعة',
          'resolved': 'تم حلها',
          'Event detected': 'تم إكتشاف حدث',
          'connection weak': 'ضعف الأتصال',
          'status camera': 'حالة الكاميرا'.trParams({'count': '3/3'}),
          'name camera': 'اسم الكاميرا',
          'alert_subtitle':
              'هناك نشاط غير عادي تم اكتشافه في نظامك. يرجى المراجعة فورًا.',
          'Discovered vulnerabilities': 'نقاط الضعف المكتشفة',
          'Formation problems': 'مشاكل التكوين',
          'Alerts log': 'سجل التنبيهات',
          'Suspicious clips': 'لقطات مشبوهه ',
          'Please check': 'يرجى المراجعة',
          'Unable to connect': 'عدم القدرة على الأتصال',
          'weak network connection': 'ضعف الاتصال بالشبكة',
          'download report': 'تحميل التقرير',
          'save': 'حفظ',
          'cancel': 'إلغاء',
          'Edit information': 'تعديل المعلومات',
          'adding': 'عملية الإضافة',
          'add camera': 'إضافة كاميرا',
          'upload video for encryption': 'رفع فيديو للتشفير',
          'ip address': 'عنوان IP',
          'port number': 'رقم المنفذ (Port)',
          'username': 'اسم المستخدم',
          'location camera (optional)': 'موقع الكاميرا (اختياري)',
          'add': 'إضافة',
          'Added successfully': 'تمت الإضافة بنجاح',
          'The camera has been saved successfully': ' تم حفظ الكاميرا بنجاح',
          'encrypted Videos': 'الفيديوهات المشفرة',
          'upload video': 'رفع فيديو',
          'Decrypting in progress...': 'جاري فك التشفير...',
          'There are no encrypted videos yet.': 'لا توجد فيديوهات مشفرة بعد',
          'Click on + to start encrypting videos':
              'انقر على + لبدء تشفير الفيديوهات',
          'Loading...': 'جاري التحميل...',
          'Delete confirmation': 'تأكيد الحذف',
          'Are you sure you want to delete this video?':
              'هل أنت متأكد أنك تريد حذف هذا الفيديو؟',
          'Delete': 'حذف',
          'Cancel': 'إلغاء',
        },
        'en_US': {
          'home': 'Home',
          'report': 'Report',
          'message': 'Message',
          'setting': 'Settings',
          'sign_in': 'Sign in',
          'sign_in_title': 'Login to your\nAccount',
          'sign_up': 'Sign up',
          'create_account': 'Create your\nAccount',
          'name': 'Name',
          'email': 'Email',
          'password': 'Password',
          'see_all': 'See All',
          'living': 'Living',
          'security_camera': 'Security Camera',
          'vulnerabilities': 'Vulnerabilities',
          'add_camera': 'Add Camera',
          'all_cameras': 'All Cameras',
          'account info': 'Account Info',
          'notifications': 'Notifications',
          'dark_mode': 'Dark Mode',
          'language': 'Language',
          'english': 'English',
          'arabic': 'Arabic',
          'already_have_account': 'Already have an account? ',
          'dont_have_account': "Don't have an account? ",
          'or_continue_with': 'or continue with',
          'forgot_password': 'Forgot the password?',
          'watching': 'Watching',
          'jeddah branch': 'Jeddah Branch',
          'riyadh branch': 'Riyadh Branch',
          'dammam branch': 'Dammam Branch',
          'taif branch': 'Taif Branch',
          'review': 'Review',
          'resolved': 'Resolved',
          'Event detected': 'Event Detected',
          'connection weak': 'Connection Weak',
          'status camera': 'Camera Status',
          'name camera': 'Camera Name',
          'alert_subtitle':
              'Unusual activity has been detected in your system. Please review immediately.',
          'Discovered vulnerabilities': 'Discovered Vulnerabilities',
          'Formation problems': 'Formation Problems',
          'Alerts log': 'Alerts Log',
          'Suspicious clips': 'Suspicious Clips',
          'Please check': 'Please Check',
          'Unable to connect': 'Unable to Connect',
          'weak network connection': 'Weak Network Connection',
          'download report': 'Download Report',
          'save': 'Save',
          'cancel': 'Cancel',
          'Edit information': 'Edit Information',
          'adding': 'Adding',
          'add camera': 'Add Camera',
          'upload video for encryption': 'Upload Video for Encryption',
          'ip address': 'IP Address',
          'port number': 'Port Number',
          'username': 'Username',
          'location camera (optional)': 'Location Camera (optional)',
          'add': 'Add',
          'Added successfully': 'Added Successfully',
          'The camera has been saved successfully':
              'The camera has been saved successfully',
          'encrypted Videos': 'Encrypted Videos',
          'upload video': 'Upload Video',
          'Decrypting in progress...': 'Decrypting in progress...',
          'There are no encrypted videos yet.':
              'There are no Encrypted Videos Yet.',
          'Click on + to start encrypting videos':
              'Click on + to Start Encrypting Videos',
          'Loading...': 'Loading...',
          'Delete confirmation': 'Delete Confirmation',
          'Are you sure you want to delete this video?':
              'Are you sure you want to delete this video?',
          'Delete': 'Delete',
          'Cancel': 'Cancel',
        },
      };
}
