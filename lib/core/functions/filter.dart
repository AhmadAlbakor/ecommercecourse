import 'package:ecommercecourse/controller/model/model_controller.dart';
import 'package:ecommercecourse/view/widget/model/build_filter_option.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showFilterBottomSheet(BuildContext context) {
  final controller = Get.find<ModelController>();
  double tempMin = controller.minPrice.value;
  double tempMax = controller.maxPrice.value;
  String tempCategory = controller.selectedFilter.value;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('فلترة حسب الفئة:', style: TextStyle(fontSize: 16)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    buildFilterOption('الكل', 'all', tempCategory, (val) {
                      setState(() => tempCategory = val);
                    }),
                    buildFilterOption('شخصيات', 'characters', tempCategory, (
                      val,
                    ) {
                      setState(() => tempCategory = val);
                    }),
                    buildFilterOption('أسلحة', 'weapons', tempCategory, (val) {
                      setState(() => tempCategory = val);
                    }),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('فلترة حسب السعر:', style: TextStyle(fontSize: 16)),
                RangeSlider(
                  values: RangeValues(tempMin, tempMax),
                  max: 500,
                  divisions: 50,
                  labels: RangeLabels(
                    '${tempMin.toInt()}\$',
                    '${tempMax.toInt()}\$',
                  ),
                  onChanged: (values) {
                    setState(() {
                      tempMin = values.start;
                      tempMax = values.end;
                    });
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // إلغاء بدون تعديل
                      },
                      child: const Text('إلغاء'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          tempCategory = 'all';
                          tempMin = 0;
                          tempMax = 500;
                        });
                      },
                      child: const Text('إعادة تعيين'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        controller.applyFilters(
                          category: tempCategory,
                          min: tempMin,
                          max: tempMax,
                        );
                        Navigator.pop(context); // تطبيق وإغلاق
                      },
                      child: const Text('تطبيق الفلتر'),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
