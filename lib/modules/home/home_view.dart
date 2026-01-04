import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../routes/app_routes.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. 顶部导航栏
      appBar: AppBar(
        title: Text(
          "MirrorFlow",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18.sp,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      // 2. 悬浮按钮 (进入相册的入口)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // 跳转到相册选择页
          Get.toNamed(AppRoutes.GALLERY);
        },
        backgroundColor: Colors.black,
        icon: const Icon(Icons.add_a_photo, color: Colors.white),
        label: Text(
          "制作同款",
          style: TextStyle(color: Colors.white, fontSize: 14.sp),
        ),
      ),

      // 3. 页面主体 (瀑布流)
      body: Obx(() {
        // 如果没有数据，显示 Loading
        if (controller.templateUrls.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // 瀑布流列表
        return MasonryGridView.count(
          padding: EdgeInsets.all(12.w),
          crossAxisCount: 2, // 两列
          mainAxisSpacing: 12.w, // 上下间距
          crossAxisSpacing: 12.w, // 左右间距
          itemCount: controller.templateUrls.length,
          itemBuilder: (context, index) {
            final url = controller.templateUrls[index];
            return _buildTemplateCard(url, index);
          },
        );
      }),
    );
  }

  // 封装每个模版卡片
  Widget _buildTemplateCard(String url, int index) {
    return GestureDetector(
      onTap: () {
        // 点击模版也可以跳转相册，或者进入模版详情
        Get.toNamed(AppRoutes.GALLERY);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 图片区域
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
              child: Image.network(
                url,
                fit: BoxFit.cover,
                // 加载过程中的占位
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 180.h, // 占位高度
                    color: Colors.grey[100],
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
                // 加载失败的占位
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150.h,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),

            // 文字描述区域
            Padding(
              padding: EdgeInsets.all(10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "AI 风格 No.${index + 1}",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "3.2w 人正在使用",
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}