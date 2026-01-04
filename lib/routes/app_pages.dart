import 'package:get/get.dart';
import '../modules/home/home_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/gallery/gallery_binding.dart';
import '../modules/gallery/gallery_view.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = AppRoutes.HOME;

  static final routes = [
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(), // 绑定依赖
    ),
    GetPage(
      name: AppRoutes.GALLERY,
      page: () => const GalleryView(),
      binding: GalleryBinding(), // 绑定依赖
    ),
  ];
}