import 'dart:io';
import 'package:ecommercecourse/controller/download/downloads_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:share_plus/share_plus.dart';

class DownloadsPage extends StatelessWidget {
  final DownloadsController controller = Get.find();

  DownloadsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('downloads_title'.tr)),
      body: Column(
        children: [
          Obx(() {
            if (controller.isDownloading.value) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${'downloading'.tr}: ${controller.currentFileName.value}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  LinearProgressIndicator(value: controller.progress.value),
                ],
              );
            } else {
              return const SizedBox.shrink();
            }
          }),
          Expanded(
            child: Obx(() {
              if (controller.downloadedFiles.isEmpty) {
                return Center(child: Text('no_files'.tr));
              }
              return ListView.builder(
                itemCount: controller.downloadedFiles.length,
                itemBuilder: (context, index) {
                  File file = controller.downloadedFiles[index];
                  String fileName = file.path.split('/').last;

                  return ListTile(
                    leading: const Icon(Icons.insert_drive_file),
                    title: Text(fileName),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        try {
                          await file.delete();
                          await controller.loadDownloadedFiles();
                          Fluttertoast.showToast(msg: 'file_deleted'.tr);
                        } catch (e) {
                          Fluttertoast.showToast(
                              msg: '${'delete_error'.tr}: $e');
                        }
                      },
                    ),
                    onTap: () => _showFileOptions(context, file),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

void _showFileOptions(BuildContext context, File file) {
  final fileName = file.path.split('/').last;
  final fileSize = file.lengthSync();
  final fileDate = FileStat.statSync(file.path).modified;

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.open_in_new),
              title: Text('open'.tr),
              onTap: () async {
                Navigator.pop(context);
                final result = await OpenFile.open(file.path);
                debugPrint("فتح الملف: ${result.message}");
              },
            ),
            ListTile(
              leading: const Icon(Icons.folder_open),
              title: Text('open_folder'.tr),
              onTap: () async {
                Navigator.pop(context);
                final result = await OpenFile.open(file.parent.path);
                debugPrint("فتح مجلد الملف: ${result.message}");
              },
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: Text('share'.tr),
              onTap: () async {
                Navigator.pop(context);
                await Share.shareXFiles(
                  [XFile(file.path)],
                  text: '${'file'.tr}: $fileName',
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text('properties'.tr),
              subtitle: Text(
                '${'size'.tr}: ${(fileSize / 1024).toStringAsFixed(2)} KB\n'
                '${'date'.tr}: ${DateFormat.yMMMd().add_jm().format(fileDate)}',
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}
