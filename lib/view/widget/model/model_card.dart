// ملف: lib/widgets/model_card.dart

import 'package:ecommercecourse/data/model/model_3d.dart';
import 'package:flutter/material.dart';

class ModelCard extends StatelessWidget {
  final Model3D model;

  const ModelCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Stack لعرض النص داخل الصورة
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: Image.network(
                  model.thumbnailUrl,
                  height: 158,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              // ✅ السعر في أعلى اليمين
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color:const Color.fromARGB(135, 47, 47, 47),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    model.price == 0 ? 'Free' : '${model.price}\$',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 6,
                  ),
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(135, 47, 47, 47),
                  ),
                  child: Text(
                    model.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
