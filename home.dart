// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'add_camera_screen.dart';
// import 'alerts_screen.dart';
// import 'security_camera_screen.dart';
// import 'settings_screen.dart';
// import 'vulnerabilities_screen.dart';

// class Home extends StatefulWidget {
//   const Home({super.key});

//   @override
//   State<Home> createState() => _HomeState();
// }

// class _HomeState extends State<Home> {
//   int _selectedIndex = 0;

//   static final List<Widget> _screens = <Widget>[
//     Center(child: SecurityCameraScreen()),
//     Center(child: VulnerabilitiesScreen()),
//     Center(child: AlertsScreen()),
//     Center(child: SettingsScreen()),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: _customBottomNavBar(_selectedIndex),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Container(
//         height: height * 0.17,
//         width: width * 0.17,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.15),
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: FloatingActionButton(
//           elevation: 0,
//           onPressed: () {
//             Get.to(() => const AddCameraScreen());
//           },
//           backgroundColor: const Color(0xFF1A49F6),
//           child: Icon(
//             Icons.add,
//             size: width * 0.09,
//             color: Colors.white,
//           ),
//           shape: const CircleBorder(),
//         ),
//       ),
//     );
//   }

//   Widget _customBottomNavBar(int selectedIndex) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return BottomAppBar(
//       shape: CircularNotchedRectangle(),
//       notchMargin: height * 0.012,
//       child: SizedBox(
//         height: 60,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: <Widget>[
//             _buildNavItem(Icons.home, 'الرئيسية'.tr, 0, selectedIndex),
//             _buildNavItem(Icons.report, 'التقارير'.tr, 1, selectedIndex),
//             SizedBox(width: width * 0.14),
//             _buildNavItem(Icons.message, 'التنبيهات'.tr, 2, selectedIndex),
//             _buildNavItem(Icons.settings, 'الإعدادات'.tr, 3, selectedIndex),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNavItem(
//       IconData icon, String label, int index, int selectedIndex) {
//     final isSelected = selectedIndex == index;
//     return GestureDetector(
//       onTap: () => _onItemTapped(index),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon,
//               color: isSelected ? const Color(0xFF1A49F6) : Colors.black54),
//           Text(
//             label,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: isSelected ? const Color(0xFF1A49F6) : Colors.black54,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'add_camera_screen.dart';
import 'alerts_screen.dart';
import 'encrypted_videos_screen.dart';
import 'security_camera_screen.dart';
import 'settings_screen.dart';
import 'vulnerabilities_screen.dart';
// شاشة رفع الفيديوهات (أنشئها لاحقًا)
// import 'upload_video_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = <Widget>[
    Center(child: SecurityCameraScreen()),
    Center(child: VulnerabilitiesScreen()),
    Center(child: AlertsScreen()),
    Center(child: SettingsScreen()),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // 🧭 دالة إظهار خيارات الإضافة
  void _showAddOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'adding'.tr,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 25),
              ListTile(
                leading: Icon(Icons.videocam, color: Color(0xFF1A49F6)),
                title: Text(
                  'add camera'.tr,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context); // إغلاق الـ bottom sheet
                  Get.to(() => const AddCameraScreen(),
                      transition: Transition.zoom,
                      duration: Duration(milliseconds: 600));
                },
              ),
              const Divider(),
              ListTile(
                leading: Icon(Icons.upload_file, color: Color(0xFF1A49F6)),
                title: Text(
                  'upload video for encryption'.tr,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Get.to(() => const EncryptedVideosScreen(),
                      transition: Transition.zoom,
                      duration: Duration(milliseconds: 600));
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: _customBottomNavBar(_selectedIndex),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: height * 0.17,
        width: width * 0.17,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          elevation: 0,
          onPressed: _showAddOptions, // ← هنا التغيير
          backgroundColor: const Color(0xFF1A49F6),
          child: Icon(
            Icons.add,
            size: height * 0.05,
            color: Colors.white,
          ),
          shape: const CircleBorder(),
        ),
      ),
    );
  }

  Widget _customBottomNavBar(int selectedIndex) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: height * 0.012,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _buildNavItem(context, Icons.home, 'home'.tr, 0, selectedIndex),
            _buildNavItem(context, Icons.report, 'report'.tr, 1, selectedIndex),
            SizedBox(width: width * 0.14),
            _buildNavItem(
                context, Icons.message, 'notifications'.tr, 2, selectedIndex),
            _buildNavItem(
                context, Icons.settings, 'setting'.tr, 3, selectedIndex),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String label,
      int index, int selectedIndex) {
    final isSelected = selectedIndex == index;
    final height = MediaQuery.of(context).size.height;
    final wedth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon,
              size: height * 0.038,
              color: isSelected ? const Color(0xFF1A49F6) : Colors.black54),
          Text(
            label,
            style: TextStyle(
              fontStyle: Theme.of(context).textTheme.labelLarge?.fontStyle,
              fontWeight: FontWeight.bold,
              color: isSelected ? const Color(0xFF1A49F6) : Colors.black54,
              fontSize: height * 0.017,
            ),
          ),
        ],
      ),
    );
  }
}
