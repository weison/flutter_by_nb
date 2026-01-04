import 'package:get/get.dart';

class HomeController extends GetxController {
  // 响应式列表，用来存模版图片 URL
  final templateUrls = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTemplates();
  }

  void loadTemplates() {
    // 模拟数据：使用 picsum.photos 的随机图来代替 AI 模版
    // 实际开发中，这里会调用 Dio 请求后端接口
    var mockData = List.generate(
      12,
      (index) => "https://picsum.photos/300/${300 + index * 50}", // 随机高度，模拟瀑布流效果
    );
    templateUrls.value = mockData;
  }
}