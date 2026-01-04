import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'gallery_controller.dart';

class GalleryView extends GetView<GalleryController> {
  const GalleryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("选择照片")),
      body: Obx(() {
        if (controller.assets.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 一行 3 张
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
          ),
          itemCount: controller.assets.length,
          itemBuilder: (context, index) {
            final entity = controller.assets[index];
            return GestureDetector(
              onTap: () => controller.onSelectPhoto(entity),
              child: Image(
                image: AssetEntityImageProvider(
                  entity,
                  isOriginal: false, // 使用缩略图，极大节省内存
                  thumbnailSize: const ThumbnailSize.square(200), // 缩略图大小
                ),
                fit: BoxFit.cover,
              ),
            );
          },
        );
      }),
    );
  }
}