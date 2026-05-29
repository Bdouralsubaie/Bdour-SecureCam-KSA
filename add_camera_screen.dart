// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AddCameraScreen extends StatefulWidget {
//   const AddCameraScreen({super.key});

//   @override
//   State<AddCameraScreen> createState() => _AddCameraScreenState();
// }

// class _AddCameraScreenState extends State<AddCameraScreen> {
//   final TextEditingController _idController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();
//   final TextEditingController _typeController = TextEditingController();
//   final TextEditingController _statusController = TextEditingController();
//   final TextEditingController _installDateController = TextEditingController();
//   final TextEditingController _encryptionKeyController =
//       TextEditingController();

//   @override
//   void dispose() {
//     _idController.dispose();
//     _locationController.dispose();
//     _typeController.dispose();
//     _statusController.dispose();
//     _installDateController.dispose();
//     _encryptionKeyController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('إضافة كاميرا'.tr,
//             style:
//                 TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.06)),
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios),
//           onPressed: () => Get.back(),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.1),
//             child: Column(
//               children: [
//                 SizedBox(height: height * 0.03),
//                 _buildField(_idController, 'رقم الكاميرا'.tr),
//                 SizedBox(height: height * 0.03),
//                 _buildField(_locationController, 'الموقع'.tr),
//                 SizedBox(height: height * 0.03),
//                 _buildField(_typeController, 'نوع الكاميرا'.tr),
//                 SizedBox(height: height * 0.03),
//                 _buildField(_statusController, 'الحالة'.tr),
//                 SizedBox(height: height * 0.03),
//                 _buildField(_installDateController, 'آي بي الاتصال'.tr),
//                 SizedBox(height: height * 0.03),
//                 _buildField(_encryptionKeyController, 'enter_encryptionkey'.tr),
//                 SizedBox(height: height * 0.03),
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF1A49F6),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: Text(
//                       'add_camera'.tr,
//                       style: const TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildField(TextEditingController controller, String hint) {
//     return TextField(
//       controller: controller,
//       decoration: InputDecoration(
//         hintText: hint,
//         filled: true,
//         fillColor: Color.fromARGB(255, 255, 255, 255),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         contentPadding:
//             const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddCameraScreen extends StatefulWidget {
  const AddCameraScreen({super.key});

  @override
  State<AddCameraScreen> createState() => _AddCameraScreenState();
}

class _AddCameraScreenState extends State<AddCameraScreen> {
  // المتحكمات للنصوص
  final TextEditingController _cameraNameController = TextEditingController();
  final TextEditingController _ipController = TextEditingController();
  final TextEditingController _portController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  String _selectedProtocol = 'RTSP'; // القيمة الافتراضية للبروتوكول

  @override
  void dispose() {
    _cameraNameController.dispose();
    _ipController.dispose();
    _portController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'add camera'.tr,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.06),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.08, vertical: 20),
        child: Column(
          children: [
            _buildField(_cameraNameController, 'name camera'),
            const SizedBox(height: 20),
            _buildField(_ipController, 'ip address'),
            const SizedBox(height: 20),
            _buildField(_portController, 'port number',
                keyboard: TextInputType.number),
            const SizedBox(height: 20),
            _buildProtocolDropdown(),
            const SizedBox(height: 20),
            _buildField(_usernameController, 'username'),
            const SizedBox(height: 20),
            _buildField(_passwordController, 'password', obscure: true),
            const SizedBox(height: 20),
            _buildField(_locationController, 'location camera (optional)'),
            const SizedBox(height: 30),

            // زر الإضافة
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  final name = _cameraNameController.text.trim();
                  final ip = _ipController.text.trim();
                  final port = _portController.text.trim();
                  final username = _usernameController.text.trim();
                  final password = _passwordController.text.trim();
                  if (_cameraNameController.text.isEmpty ||
                      _ipController.text.isEmpty ||
                      _portController.text.isEmpty ||
                      _usernameController.text.isEmpty ||
                      _passwordController.text.isEmpty) {
                    Get.snackbar("خطأ", "يرجى ملء جميع الحقول",
                        backgroundColor: Colors.red, colorText: Colors.white);
                    return;
                  }
                  ;
                  // هنا يمكن إرسال البيانات أو حفظها في قاعدة بيانات
                  Get.snackbar(
                    'Added successfully'.tr,
                    'The camera has been saved successfully'.tr,
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A49F6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_box_rounded,
                        size: width * 0.06, color: Colors.white),
                    SizedBox(width: width * 0.05),
                    Center(
                      child: Text(
                        'add'.tr,
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: width * 0.05,
                            color: Colors.white),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة بناء الحقول النصية
  Widget _buildField(TextEditingController controller, String hint,
      {bool obscure = false, TextInputType keyboard = TextInputType.text}) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      decoration: InputDecoration(
        hintText: hint.tr,
        hintStyle: TextStyle(color: Colors.black),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      ),
    );
  }

  // قائمة البروتوكولات المنسدلة
  Widget _buildProtocolDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: Colors.grey,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
          value: _selectedProtocol,
          isExpanded: true,
          items: const [
            DropdownMenuItem(value: 'RTSP', child: Text('RTSP')),
            DropdownMenuItem(value: 'HTTP', child: Text('HTTP')),
            DropdownMenuItem(value: 'HTTPS', child: Text('HTTPS')),
            DropdownMenuItem(value: 'ONVIF', child: Text('ONVIF')),
          ],
          onChanged: (value) {
            setState(() => _selectedProtocol = value!);
          },
        ),
      ),
    );
  }
}
