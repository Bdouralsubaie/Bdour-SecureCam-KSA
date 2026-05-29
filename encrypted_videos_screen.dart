// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:encrypt/encrypt.dart' as encrypt;
// import 'package:video_player/video_player.dart';
// import 'package:permission_handler/permission_handler.dart'; // ✅ إضافة المكتبة

// class EncryptedVideosScreen extends StatefulWidget {
//   const EncryptedVideosScreen({Key? key}) : super(key: key);

//   @override
//   State<EncryptedVideosScreen> createState() => _EncryptedVideosScreenState();
// }

// class _EncryptedVideosScreenState extends State<EncryptedVideosScreen> {
//   List<FileSystemEntity> encryptedFiles = [];

//   // مفتاح التشفير (يجب أن يكون بطول 32 حرف)
//   final key = encrypt.Key.fromUtf8('12345678901234567890123456789012');
//   // المتجه الابتدائي (IV)
//   final iv = encrypt.IV.fromUtf8('abcdefghijklmnop');

//   final folderName = 'EncryptedVideos';

//   @override
//   void initState() {
//     super.initState();
//     _requestStoragePermission(); // ✅ طلب الصلاحيات عند فتح الشاشة
//   }

//   // ✅ دالة طلب صلاحية الوصول للملفات
//   Future<void> _requestStoragePermission() async {
//     var status = await Permission.storage.status;
//     if (!status.isGranted) {
//       status = await Permission.storage.request();
//     }

//     if (status.isGranted) {
//       _loadFiles();
//     } else {
//       Get.snackbar(
//         'تنبيه ⚠️',
//         'يجب منح صلاحية الوصول للملفات لعرض الفيديوهات أو رفعها.',
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//         snackPosition: SnackPosition.BOTTOM,
//         duration: const Duration(seconds: 4),
//       );
//     }
//   }

//   // تحميل الفيديوهات المشفرة من المجلد
//   Future<void> _loadFiles() async {
//     final folder = Directory('/storage/emulated/0/$folderName');
//     if (!await folder.exists()) {
//       await folder.create(recursive: true);
//     }

//     setState(() {
//       encryptedFiles = folder.listSync();
//     });
//   }

//   // اختيار فيديو وتشفيره
//   Future<void> _pickAndEncryptVideo() async {
//     // ✅ تأكد من وجود الصلاحية قبل المتابعة
//     if (!await Permission.storage.isGranted) {
//       await _requestStoragePermission();
//       return;
//     }

//     final picked = await FilePicker.platform.pickFiles(type: FileType.video);
//     if (picked != null && picked.files.single.path != null) {
//       final file = File(picked.files.single.path!);
//       final bytes = await file.readAsBytes();

//       bool isCancelled = false;
//       // عرض نافذة التحميل بسيطة
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) {
//           return AlertDialog(
//             title: const Text('جاري تشفير الفيديو 🔒'),
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: const [
//                 CircularProgressIndicator(),
//                 SizedBox(height: 15),
//                 Text('يرجى الانتظار حتى انتهاء العملية'),
//               ],
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   isCancelled = true;
//                   Navigator.pop(context);
//                 },
//                 child: const Text("إلغاء", style: TextStyle(color: Colors.red)),
//               ),
//             ],
//           );
//         },
//       );

//       // عملية التشفير
//       final encrypter = encrypt.Encrypter(
//         encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'),
//       );

//       final encrypted = encrypter.encryptBytes(bytes, iv: iv);

//       // حفظ الفيديو المشفر في مجلد عام يمكن الوصول إليه
//       final folder = Directory('/storage/emulated/0/$folderName');
//       if (!await folder.exists()) {
//         await folder.create(recursive: true);
//       }

//       final newFile =
//           File('${folder.path}/${DateTime.now().millisecondsSinceEpoch}.enc');
//       await newFile.writeAsBytes(encrypted.bytes);

//       Get.snackbar('تم ✅', 'تم تشفير الفيديو وحفظه بنجاح في مجلد $folderName',
//           backgroundColor: Colors.green, colorText: Colors.white);

//       _loadFiles();
//     }
//   }

//   // فك التشفير وتشغيل الفيديو
//   Future<void> _decryptAndPlayVideo(File file) async {
//     try {
//       final bytes = await file.readAsBytes();
//       final encrypter = encrypt.Encrypter(
//         encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'),
//       );

//       final decrypted =
//           encrypter.decryptBytes(encrypt.Encrypted(bytes), iv: iv);

//       final tempDir = await getTemporaryDirectory();
//       final tempFile = File('${tempDir.path}/temp_video.mp4');
//       await tempFile.writeAsBytes(decrypted);

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => VideoPlayerScreen(videoFile: tempFile),
//         ),
//       );
//     } catch (e) {
//       Get.snackbar('خطأ ❌', 'حدث خطأ أثناء فك التشفير: $e',
//           backgroundColor: Colors.redAccent, colorText: Colors.white);
//     }
//   }

// // دالة تحويل الطابع الزمني إلى تاريخ قابل للقراءة
//   String _getFormattedDate(String fileName) {
//     try {
//       // استخراج الرقم من اسم الملف قبل الامتداد
//       String millisStr = fileName.split('.').first;
//       int millis = int.parse(millisStr);
//       DateTime date = DateTime.fromMillisecondsSinceEpoch(millis);
//       String ampm = date.hour >= 12 ? 'PM' : 'AM';
//       return 'التاريخ: ${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} '
//           '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $ampm';
//     } catch (e) {
//       return ''; // في حال لم نتمكن من التحويل
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'تشفير Videos',
//           style:
//               TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.055),
//         ),
//         centerTitle: true,
//       ),
//       floatingActionButton: FloatingActionButton(
//         tooltip: 'تحميل فيديو',
//         backgroundColor: Color(0xFF1A49F6),
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(width * 0.1)),
//         onPressed: _pickAndEncryptVideo,
//         child: Icon(
//           Icons.add,
//           color: Color.fromARGB(255, 255, 255, 255),
//           size: width * 0.08,
//         ),
//       ),
//       body: encryptedFiles.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.video_library, size: 80, color: Colors.grey[400]),
//                   const SizedBox(height: 20),
//                   Text(
//                     'لا توجد فيديوهات مشفرة بعد',
//                     style: TextStyle(
//                       fontSize: width * 0.05,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     'انقر على + لبدء تشفير الفيديوهات',
//                     style: TextStyle(
//                       fontSize: width * 0.035,
//                       color: Colors.grey[500],
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           : Padding(
//               padding: EdgeInsets.symmetric(
//                   vertical: height * 0.04, horizontal: width * 0.02),
//               child: ListView.builder(
//                 itemCount: encryptedFiles.length,
//                 itemBuilder: (context, index) {
//                   final file = encryptedFiles[index];
//                   return Card(
//                     elevation: 2,
//                     shape: RoundedRectangleBorder(
//                         side: BorderSide(color: Colors.black),
//                         borderRadius: BorderRadius.circular(width * 0.02)),
//                     child: ListTile(
//                       horizontalTitleGap: width * 0.06,
//                       leading: Icon(Icons.security, color: Color(0xFF1A49F6)),
//                       title: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(file.path.split('/').last), // اسم الملف
//                           SizedBox(height: height * 0.01),
//                           Text(
//                             // تحويل الطابع الزمني من اسم الملف إلى تاريخ
//                             _getFormattedDate(file.path.split('/').last),
//                             style: TextStyle(
//                                 fontSize: 12, color: Colors.grey[600]),
//                           ),
//                         ],
//                       ),
//                       trailing: IconButton(
//                         icon: Icon(Icons.delete, color: Colors.red),
//                         onPressed: () async {
//                           bool? confirmDelete = await showDialog<bool>(
//                             context: context,
//                             builder: (context) => AlertDialog(
//                               title: Text(
//                                 'تأكيد الحذف',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: width * 0.05,
//                                 ),
//                               ),
//                               content: Text(
//                                 'هل أنت متأكد أنك تريد حذف هذا الفيديو؟',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: width * 0.035,
//                                 ),
//                               ),
//                               actions: [
//                                 ElevatedButton(
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: Colors.redAccent,
//                                   ),
//                                   child: Text(
//                                     'حذف',
//                                     style: TextStyle(
//                                       color: Colors.black,
//                                       fontSize: width * 0.04,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   onPressed: () => Navigator.pop(context, true),
//                                 ),
//                                 SizedBox(width: width * 0.18),
//                                 TextButton(
//                                   child: Text(
//                                     'إلغاء',
//                                     style: TextStyle(
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                   onPressed: () =>
//                                       Navigator.pop(context, false),
//                                 ),
//                               ],
//                             ),
//                           );

//                           if (confirmDelete == true) {
//                             await File(file.path).delete();
//                             _loadFiles();
//                             Get.snackbar('تم ✅', 'تم حذف الفيديو بنجاح',
//                                 backgroundColor: Colors.green,
//                                 colorText: Colors.white);
//                           }
//                         },
//                       ),
//                       onTap: () => _decryptAndPlayVideo(File(file.path)),
//                     ),
//                   );
//                 },
//               ),
//             ),
//     );
//   }
// }

// // شاشة عرض الفيديو بعد فك التشفير
// class VideoPlayerScreen extends StatefulWidget {
//   final File videoFile;

//   const VideoPlayerScreen({Key? key, required this.videoFile})
//       : super(key: key);

//   @override
//   State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
// }

// class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
//   late VideoPlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.file(widget.videoFile)
//       ..initialize().then((_) {
//         setState(() {});
//         _controller.play();
//       });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text(
//           'عرض الفيديو',
//           style:
//               TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.055),
//         ),
//       ),
//       body: Center(
//         child: _controller.value.isInitialized
//             ? AspectRatio(
//                 aspectRatio: _controller.value.aspectRatio,
//                 child: VideoPlayer(_controller),
//               )
//             : const CircularProgressIndicator(),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             _controller.value.isPlaying
//                 ? _controller.pause()
//                 : _controller.play();
//           });
//         },
//         child:
//             Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:video_player/video_player.dart';
import 'package:permission_handler/permission_handler.dart';

class EncryptedVideosScreen extends StatefulWidget {
  const EncryptedVideosScreen({Key? key}) : super(key: key);

  @override
  State<EncryptedVideosScreen> createState() => _EncryptedVideosScreenState();
}

class _EncryptedVideosScreenState extends State<EncryptedVideosScreen> {
  List<FileSystemEntity> encryptedFiles = [];
  bool _isDecrypting = false;
  Map<String, String> fileSizes = {}; // لتخزين أحجام الملفات

  // مفتاح التشفير (يجب أن يكون بطول 32 حرف)
  final key = encrypt.Key.fromUtf8('12345678901234567890123456789012');
  // المتجه الابتدائي (IV)
  final iv = encrypt.IV.fromUtf8('abcdefghijklmnop');

  final folderName = 'EncryptedVideos';

  @override
  void initState() {
    super.initState();
    _requestStoragePermission();
  }

  // ✅ دالة تحديد مجلد التخزين الصحيح حسب النظام
  Future<Directory> _getAppFolder() async {
    Directory baseDir;

    if (Platform.isAndroid) {
      baseDir = Directory('/storage/emulated/0');
    } else {
      baseDir = await getApplicationDocumentsDirectory();
    }

    final folder = Directory('${baseDir.path}/$folderName');
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    return folder;
  }

  // ✅ دالة طلب صلاحية الوصول للملفات (لأندرويد فقط)
  Future<void> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.storage.status;
      if (!status.isGranted) {
        status = await Permission.storage.request();
      }

      if (status.isGranted) {
        _loadFiles();
      } else {
        Get.snackbar(
          'تنبيه ⚠️',
          'يجب منح صلاحية الوصول للملفات لعرض الفيديوهات أو رفعها.',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 4),
        );
      }
    } else {
      // في iOS لا يطلب صلاحيات تخزين
      _loadFiles();
    }
  }

  // تحميل الفيديوهات المشفرة من المجلد
  Future<void> _loadFiles() async {
    final folder = await _getAppFolder();
    final files = folder.listSync();

    // حساب أحجام الملفات
    for (var file in files) {
      final fileStat = await file.stat();
      final size = fileStat.size;
      fileSizes[file.path] = _formatFileSize(size);
    }

    setState(() {
      encryptedFiles = files;
    });
  }

  // دالة تحويل حجم الملف إلى صيغة مقروءة
  String _formatFileSize(int bytes) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    int i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(2)} ${suffixes[i]}';
  }

  // اختيار فيديو وتشفيره
  Future<void> _pickAndEncryptVideo() async {
    // ✅ تأكد من وجود الصلاحية قبل المتابعة في أندرويد فقط
    if (Platform.isAndroid && !await Permission.storage.isGranted) {
      await _requestStoragePermission();
      return;
    }

    final picked = await FilePicker.platform.pickFiles(type: FileType.video);
    if (picked != null && picked.files.single.path != null) {
      final file = File(picked.files.single.path!);

      bool isCancelled = false;
      // عرض نافذة التحميل للتشفير
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            title: const Text('جاري تشفير الفيديو 🔒'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircularProgressIndicator(),
                SizedBox(height: 15),
                Text('يرجى الانتظار حتى انتهاء العملية'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  isCancelled = true;
                  Navigator.pop(context);
                },
                child: Text('Cancel'.tr, style: TextStyle(color: Colors.red)),
              ),
            ],
          );
        },
      );

      try {
        final bytes = await file.readAsBytes();
        if (isCancelled) return;

        // عملية التشفير
        final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'),
        );

        final encrypted = encrypter.encryptBytes(bytes, iv: iv);
        if (isCancelled) return;

        final folder = await _getAppFolder();

        final newFile =
            File('${folder.path}/${DateTime.now().millisecondsSinceEpoch}.enc');
        await newFile.writeAsBytes(encrypted.bytes);

        // حساب حجم الملف الجديد وإضافته
        final newFileStat = await newFile.stat();
        fileSizes[newFile.path] = _formatFileSize(newFileStat.size);

        if (!isCancelled) {
          Navigator.pop(context); // إغلاق dialog التحميل
          Get.snackbar(
            'تم ✅',
            'تم تشفير الفيديو وحفظه بنجاح في مجلد $folderName',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          _loadFiles();
        }
      } catch (e) {
        Navigator.pop(context); // إغلاق dialog في حالة الخطأ
        Get.snackbar('خطأ ❌', 'حدث خطأ أثناء التشفير: $e',
            backgroundColor: Colors.redAccent, colorText: Colors.white);
      }
    }
  }

  // فك التشفير وتشغيل الفيديو مع مؤشر تحميل
  Future<void> _decryptAndPlayVideo(File file) async {
    setState(() {
      _isDecrypting = true;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('جاري فك التشفير 🔓'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              CircularProgressIndicator(),
              SizedBox(height: 15),
              Text('يرجى الانتظار حتى انتهاء العملية'),
            ],
          ),
        );
      },
    );

    try {
      final bytes = await file.readAsBytes();
      final encrypter = encrypt.Encrypter(
        encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'),
      );

      final decrypted =
          encrypter.decryptBytes(encrypt.Encrypted(bytes), iv: iv);

      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/temp_video.mp4');
      await tempFile.writeAsBytes(decrypted);

      Navigator.pop(context);

      setState(() {
        _isDecrypting = false;
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VideoPlayerScreen(videoFile: tempFile),
        ),
      );
    } catch (e) {
      Navigator.pop(context);
      setState(() {
        _isDecrypting = false;
      });

      Get.snackbar('خطأ ❌', 'حدث خطأ أثناء فك التشفير: $e',
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  // دالة تحويل الطابع الزمني إلى تاريخ قابل للقراءة
  String _getFormattedDate(String fileName) {
    try {
      String millisStr = fileName.split('.').first;
      int millis = int.parse(millisStr);
      DateTime date = DateTime.fromMillisecondsSinceEpoch(millis);
      String ampm = date.hour >= 12 ? 'PM' : 'AM';
      return 'التاريخ: ${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} '
          '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $ampm';
    } catch (e) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'encrypted Videos'.tr,
          style:
              TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.055),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'upload video'.tr,
        backgroundColor: const Color(0xFF1A49F6),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.1)),
        onPressed: _isDecrypting ? null : _pickAndEncryptVideo,
        child: Icon(
          Icons.add,
          color: Colors.white,
          size: width * 0.08,
        ),
      ),
      body: _isDecrypting
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  SizedBox(height: height * 0.02),
                  Text('Decrypting in progress...'.tr),
                ],
              ),
            )
          : encryptedFiles.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.video_library,
                          size: height * 0.11, color: Colors.grey[400]),
                      SizedBox(height: height * 0.03),
                      Text(
                        'There are no encrypted videos yet.'.tr,
                        style: TextStyle(
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      Text(
                        'Click on + to start encrypting videos'.tr,
                        style: TextStyle(
                          fontSize: width * 0.035,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                )
              : Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: height * 0.04, horizontal: width * 0.02),
                  child: ListView.builder(
                    itemCount: encryptedFiles.length,
                    itemBuilder: (context, index) {
                      final file = encryptedFiles[index];
                      final fileName = file.path.split('/').last;
                      final fileSize = fileSizes[file.path] ?? 'Loading...'.tr;
                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                            side: const BorderSide(color: Colors.black),
                            borderRadius: BorderRadius.circular(width * 0.02)),
                        child: ListTile(
                          horizontalTitleGap: width * 0.06,
                          leading: const Icon(Icons.security,
                              color: Color(0xFF1A49F6)),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                fileName.length > 25
                                    ? '${fileName.substring(0, 25)}...'
                                    : fileName,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: height * 0.005),
                              Text(
                                'Size $fileSize',
                                style: TextStyle(
                                  fontSize: width * 0.035,
                                  color: Colors.blue[700],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding: EdgeInsets.only(top: height * 0.005),
                            child: Text(
                              _getFormattedDate(fileName),
                              style: TextStyle(fontSize: width * 0.035),
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: _isDecrypting
                                ? null
                                : () async {
                                    bool? confirmDelete =
                                        await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text(
                                          'Delete confirmation'.tr,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: width * 0.05,
                                          ),
                                        ),
                                        content: Text(
                                          'Are you sure you want to delete this video?'
                                              .tr,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: width * 0.035,
                                          ),
                                        ),
                                        actions: [
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.redAccent,
                                            ),
                                            child: Text(
                                              'Delete'.tr,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: width * 0.04,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            onPressed: () =>
                                                Navigator.pop(context, true),
                                          ),
                                          SizedBox(width: width * 0.13),
                                          TextButton(
                                            child: Text(
                                              'Cancel'.tr,
                                              style: const TextStyle(
                                                color: Colors.black,
                                              ),
                                            ),
                                            onPressed: () =>
                                                Navigator.pop(context, false),
                                          ),
                                        ],
                                      ),
                                    );

                                    if (confirmDelete == true) {
                                      await File(file.path).delete();
                                      fileSizes.remove(file.path);
                                      _loadFiles();
                                      Get.snackbar(
                                          'تم ✅', 'تم حذف الفيديو بنجاح',
                                          backgroundColor: Colors.green,
                                          colorText: Colors.white);
                                    }
                                  },
                          ),
                          onTap: _isDecrypting
                              ? null
                              : () => _decryptAndPlayVideo(File(file.path)),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}

// شاشة عرض الفيديو بعد فك التشفير
class VideoPlayerScreen extends StatefulWidget {
  final File videoFile;

  const VideoPlayerScreen({Key? key, required this.videoFile})
      : super(key: key);

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.videoFile)
      ..initialize().then((_) {
        setState(() {
          _isLoading = false;
        });
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'عرض الفيديو',
          style:
              TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.055),
        ),
      ),
      body: Center(
        child: _isLoading
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text('جاري تحميل الفيديو...'),
                ],
              )
            : AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1A49F6),
        onPressed: () {
          setState(() {
            _controller.value.isPlaying
                ? _controller.pause()
                : _controller.play();
          });
        },
        child: Icon(
            color: Colors.white,
            _controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
      ),
    );
  }
}

