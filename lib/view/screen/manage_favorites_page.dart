import 'package:ecommercecourse/controller/model/model_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class FavoriteManagerPage extends StatelessWidget {
  final ModelController modelController = Get.find();
  final selectedModels = <int>{}.obs;

  FavoriteManagerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: modelController.fetchFavoriteModels(Supabase.instance.client.auth.currentUser!.id),
      builder: (_, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return WillPopScope(
          onWillPop: () async {
            Get.back(result: 'refresh_all'); // ترجع مع إشارة تحديث
            return false;
          },
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Get.back(result: 'refresh_all'),
              ),
              title: Text("manage_favorites".tr),
              actions: [
                Obx(() => IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: selectedModels.isEmpty ? null : _onDeletePressed,
                    )),
              ],
            ),
            body: Obx(() {
              final models = modelController.filteredModels;
              if (models.isEmpty) {
                return Center(child: Text("no_fav_models".tr));
              }

              return ListView.builder(
                itemCount: models.length,
                itemBuilder: (_, index) {
                  final model = models[index];
                  return CheckboxListTile(
                    value: selectedModels.contains(model.id),
                    onChanged: (val) {
                      val == true ? selectedModels.add(model.id) : selectedModels.remove(model.id);
                    },
                    title: Text(model.name),
                    secondary: model.thumbnailUrl != null
                        ? Image.network(model.thumbnailUrl!, width: 50, height: 50, fit: BoxFit.cover)
                        : const Icon(Icons.image),
                  );
                },
              );
            }),
          ),
        );
      },
    );
  }

  Future<void> _onDeletePressed() async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: Text("confirm".tr),
        content: Text("confirm_delete_favorites".tr),
        actions: [
          TextButton(onPressed: () => Get.back(result: false), child: Text("cancel".tr)),
          TextButton(onPressed: () => Get.back(result: true), child: Text("delete".tr)),
        ],
      ),
    );

    if (confirmed == true) {
      final userId = Supabase.instance.client.auth.currentUser!.id;
      for (final id in selectedModels) {
        await Supabase.instance.client
            .from('Favorite')
            .delete()
            .eq('user_id', userId)
            .eq('model_id', id);
      }
      selectedModels.clear();

      // إعادة تحميل المفضلات بدون الرجوع
      await modelController.fetchFavoriteModels(userId);
    }
  }
}
