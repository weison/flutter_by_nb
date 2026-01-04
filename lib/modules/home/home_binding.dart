import 'package:get/get.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // 懒加载 Controller，只有进入页面时才初始化
    Get.lazyPut<HomeController>(() => HomeController());
  }
}