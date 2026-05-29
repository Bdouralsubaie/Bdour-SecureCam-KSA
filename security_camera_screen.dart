import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'all_cameras_screen.dart';

class SecurityCameraScreen extends StatelessWidget {
  const SecurityCameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.05, vertical: height * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('security_camera'.tr,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: height * 0.03)),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const AllCamerasScreen(),
                        transition: Transition.zoom,
                        duration: Duration(milliseconds: 600));
                  },
                  child: Text('see_all'.tr,
                      style: const TextStyle(
                          color: Color(0xFF1A49F6),
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
            SizedBox(height: height * 0.02),
            // صورة الكاميرا الرئيسية مع عنوان فوقها
            Padding(
              padding: EdgeInsets.only(
                  left: width * 0.01,
                  bottom: width * 0.01,
                  right: width * 0.01),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('watching'.tr,
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: height * 0.025)),
                  SizedBox(height: height * 0.01),
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(width * 0.05),
                        child: Image.asset(
                          'assets/images/page1.png',
                          height: height * 0.18,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        left: width * 0.04,
                        top: height * 0.01,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('living'.tr,
                                    style: TextStyle(
                                        color:
                                            Color.fromARGB(255, 255, 254, 254),
                                        fontWeight: FontWeight.bold,
                                        fontSize: height * 0.025,
                                        shadows: [
                                          Shadow(
                                              color: Colors.black54,
                                              blurRadius: width * 0.01)
                                        ])),
                                SizedBox(
                                  width: width * 0.02,
                                ),
                                Container(
                                  // color: Colors.red,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.red),
                                  child: Card(),
                                ),
                                SizedBox(width: width * 0.5),
                                Text('status'.tr.trParams({'count': '3/3'}),
                                    style: TextStyle(
                                        color:
                                            Color.fromARGB(255, 255, 255, 255),
                                        fontWeight: FontWeight.bold,
                                        fontSize: height * 0.02,
                                        shadows: [
                                          Shadow(
                                              color: Colors.black54,
                                              blurRadius: 4)
                                        ])),
                              ],
                            ),
                            // Container(
                            //   // color: Colors.red,
                            //   decoration: BoxDecoration(
                            //       shape: BoxShape.circle,
                            //       color: Color.fromARGB(255, 10, 244, 45)),
                            //   child: Card(),
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('living'.tr,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: height * 0.025)),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const AllCamerasScreen(),
                        transition: Transition.zoom,
                        duration: Duration(milliseconds: 600));
                  },
                  child: Text('see_all'.tr,
                      style: const TextStyle(
                          color: Color(0xFF1A49F6),
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
            SizedBox(height: height * 0.01),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 14,
              crossAxisSpacing: 12,
              childAspectRatio: 0.7, // تقليل النسبة لمنع overflow
              children: [
                _cameraCard(
                  context: context,
                  image: 'assets/images/page2.png',
                  name: 'riyadh branch',
                  devices: 4,
                  isOn: true,
                ),
                _cameraCard(
                  context: context,
                  image: 'assets/images/page3.png',
                  name: 'jeddah branch',
                  devices: 8,
                  isOn: false,
                ),
                _cameraCard(
                  context: context,
                  image: 'assets/images/page2.png',
                  name: 'dammam branch',
                  devices: 4,
                  isOn: true,
                ),
                _cameraCard(
                  context: context,
                  image: 'assets/images/page3.png',
                  name: 'taif branch',
                  devices: 8,
                  isOn: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _cameraCard({
    required BuildContext context,
    required String image,
    required String name,
    required int devices,
    required bool isOn,
  }) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: height * 0.25,
      margin: EdgeInsets.only(bottom: height * 0.002),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(height * 0.02),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.60),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(width * 0.03),
              topRight: Radius.circular(width * 0.03),
            ),
            child: Image.asset(
              image,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05, vertical: height * 0.015),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name.tr,
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('devices'.trParams({'count': devices.toString()}),
                    style: TextStyle(
                        color: Colors.grey, fontSize: height * 0.015)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(isOn ? 'on'.tr : 'off'.tr,
                        style: TextStyle(
                          color: isOn ? const Color(0xFF1A49F6) : Colors.grey,
                          fontWeight: FontWeight.bold,
                        )),
                    Switch(
                      value: isOn,
                      onChanged: (_) {},
                      activeColor: const Color(0xFF1A49F6),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
