import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VulnerabilitiesScreen extends StatelessWidget {
  const VulnerabilitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'report'.tr,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.06),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(height * 0.020),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _vulnCard('Discovered vulnerabilities'.tr,
                  'Formation problems'.tr, '10:00 AM'),
              SizedBox(height: height * 0.03),
              Padding(
                padding:
                    EdgeInsets.only(left: width * 0.03, right: width * 0.03),
                child: Text('Alerts log'.tr,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: width * 0.045)),
              ),
              SizedBox(height: height * 0.03),
              _vulnCard('Suspicious clips'.tr, 'Please check'.tr, '07:00 PM'),
              SizedBox(height: height * 0.03),
              _vulnCard('Unable to connect'.tr, 'weak network connection'.tr,
                  '03:00 PM'),
              SizedBox(height: height * 0.03),
              SizedBox(
                width: double.infinity,
                height: height * 0.07,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A49F6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * 0.1),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.download,
                          size: width * 0.06, color: Colors.white),
                      SizedBox(width: width * 0.05),
                      Center(
                        child: Text(
                          'download report'.tr,
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: width * 0.05,
                              color: Colors.white),
                        ),
                      )
                    ],
                  ),
                  // child: Text(
                  //   'download_report'.tr,
                  //   style: const TextStyle(fontSize: 18, color: Colors.white),
                  // ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _vulnCard(String title, String subtitle, String time) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Text(time, style: const TextStyle(color: Colors.blue)),
      ),
    );
  }
}
