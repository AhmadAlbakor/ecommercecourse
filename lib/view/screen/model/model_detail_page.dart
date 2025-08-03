import 'package:ecommercecourse/controller/download/downloads_controller.dart';
import 'package:ecommercecourse/controller/model/model_detail_page_controller.dart';
import 'package:ecommercecourse/data/model/model_3d.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

// ignore: must_be_immutable
class ModelDetailPage extends StatelessWidget {
  final Model3D model;
  final ModelDetailController controller;
  final DownloadsController downloadController = Get.put(DownloadsController());
  ModelDetailPage({super.key, required this.model})
      : controller = Get.put(ModelDetailController(model.id)); // إرسال modelId

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(model.name),
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                controller.isFavoriteModel.value
                    ? Icons.favorite
                    : Icons.favorite_border,
                color:
                    controller.isFavoriteModel.value ? Colors.red : Colors.grey,
              ),
              onPressed: () async {
                await controller.toggleFavorite(model.id);
              },
            ),
          ),
        ],
      ),
      body: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 600,
                child: ModelViewer(
                  src: model.modelUrl,
                  alt: "3D model",
                  ar: true,
                  autoRotate: true,
                  rotationPerSecond: "1.5rad",
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  model.description,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  await downloadController.downloadFile(
                    model.modelUrl,
                    model.name,
                  );
                },
                icon: const Icon(Icons.download),
                label: Text("download_model".tr), // مفتاح الترجمة هنا
              ),
            ],
          ),
        ),
      ),
    );
  }
}
