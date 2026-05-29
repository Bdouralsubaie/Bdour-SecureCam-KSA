import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text('notifications'.tr,
            style:
                TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.06)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(height * 0.020),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _alertCard('Event detected'.tr, 'review'.tr, Colors.red),
              SizedBox(height: height * 0.03),
              _alertCard('connection weak'.tr, 'resolved'.tr, Colors.red,
                  resolved: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _alertCard(String title, String status, Color color,
      {bool resolved = false}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        leading: Icon(Icons.warning, color: color, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('alert_subtitle'.tr),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: resolved ? Colors.grey.shade300 : color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
