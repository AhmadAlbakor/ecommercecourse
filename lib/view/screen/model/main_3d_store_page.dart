import 'package:ecommercecourse/controller/model/model_controller.dart';
import 'package:ecommercecourse/core/functions/filter.dart';
import 'package:ecommercecourse/view/screen/model/model_detail_page.dart';
import 'package:ecommercecourse/view/widget/drawer/custom_body_drawer.dart';
import 'package:ecommercecourse/view/widget/model/model_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Main3DStorePage extends StatelessWidget {
  final ModelController controller = Get.put(ModelController());

  Main3DStorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.onTitleChanged.value ? "latest_updates".tr : "favorites".tr)),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => showFilterBottomSheet(context),
          ),
          Obx(() => IconButton(
                icon: Icon(controller.isGridView.value ? Icons.view_list : Icons.grid_view),
                onPressed: controller.toggleViewMode,
              )),
        ],
      ),
      drawer: CustomBodyDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.filteredModels.isEmpty) {
          return Center(child: Text('no_models'.tr));
        }

        return controller.isGridView.value
            ? GridView.builder(
                padding: const EdgeInsets.all(6),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: controller.filteredModels.length,
                itemBuilder: (_, index) => _buildModelItem(index),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(6),
                itemCount: controller.filteredModels.length,
                itemBuilder: (_, index) => _buildModelItem(index),
              );
      }),
    );
  }

  Widget _buildModelItem(int index) {
    final model = controller.filteredModels[index];
    return GestureDetector(
      onTap: () async {
        await Get.to(() => ModelDetailPage(model: model));
        controller.refreshFavoritesIfLoggedIn();
      },
      child: ModelCard(model: model),
    );
  }
}
