import 'dart:io';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:file_picker/file_picker.dart';

class DownloadsController extends GetxController {
  var isDownloading = false.obs;
  var progress = 0.0.obs;
  var downloadedFiles = <File>[].obs;
  var currentFileName = ''.obs;
  var downloadsPath = ''.obs;

  final String _downloadsKey = 'downloads_path';

  @override
  void onInit() {
    super.onInit();
    _loadDownloadPath();
  }

  Future<void> _loadDownloadPath() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    downloadsPath.value = prefs.getString(_downloadsKey) ?? '';

    // إذا لم يكن هناك مجلد محفوظ، استخدم مجلد التطبيق
    if (downloadsPath.value.isEmpty) {
      Directory? appDir = await getExternalStorageDirectory();
      downloadsPath.value = "${appDir!.path}/models3d";
    }

    await loadDownloadedFiles();
  }

  Future<void> setDownloadDirectory() async {
    String? selectedDir = await FilePicker.platform.getDirectoryPath();

    if (selectedDir != null) {
      downloadsPath.value = selectedDir;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_downloadsKey, selectedDir);
      await loadDownloadedFiles();
      Fluttertoast.showToast(msg: "📁 تم تغيير مجلد التنزيل بنجاح");
    } else {
      Fluttertoast.showToast(msg: "❌ لم يتم اختيار مجلد");
    }
  }

  Future<void> loadDownloadedFiles() async {
    try {
      Directory saveDir = Directory(downloadsPath.value);
      if (await saveDir.exists()) {
        List<FileSystemEntity> files = saveDir.listSync();
        downloadedFiles.value = files.whereType<File>().toList();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: '⚠️ خطأ في تحميل الملفات: $e');
    }
  }

  Future<void> downloadFile(String url, String fileName) async {
    isDownloading.value = true;
    currentFileName.value = fileName;
    progress.value = 0.0;

    try {
      Directory saveDir = Directory(downloadsPath.value);
      if (!await saveDir.exists()) {
        await saveDir.create(recursive: true);
      }

      File file = File('${saveDir.path}/$fileName');

      Dio dio = Dio();
      await dio.download(
        url,
        file.path,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            progress.value = received / total;
          }
        },
      );

      await loadDownloadedFiles();
      Fluttertoast.showToast(msg: '✅ تم التحميل داخل المجلد');
    } catch (e) {
      Fluttertoast.showToast(msg: '❌ فشل التحميل: $e');
    } finally {
      isDownloading.value = false;
      progress.value = 0.0;
    }
  }
}
