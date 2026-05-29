import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllCamerasScreen extends StatelessWidget {
  const AllCamerasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text('all_cameras'.tr,
            style:
                TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.06)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(height * 0.020),
          child: Column(
            children: [
              _cameraCard('name camera'.tr, '192.168.10.24'.tr),
              SizedBox(height: height * 0.03),
              _cameraCard('name camera'.tr, '192.168.10.25'.tr),
              SizedBox(height: height * 0.03),
              _cameraCard('name camera'.tr, '192.168.10.26'.tr),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cameraCard(String name, String id) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        leading: const Icon(Icons.videocam, size: 36, color: Color(0xFF1A49F6)),
        title: Text(name,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xFF1A49F6))),
        subtitle: Text(id),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {},
        ),
      ),
    );
  }
}
