import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart'; // 如果没有这个库，可以先不用，直接判断SDKINT
import 'package:permission_handler/permission_handler.dart';

class PermissionUtils {
  /// 申请相册权限
  static Future<bool> requestPhotos() async {
    // 1. 如果是 Android
    if (Platform.isAndroid) {
      // 简单粗暴法：直接请求 photo_manager 需要的权限
      // 实际开发中，通常结合 device_info 判断版本，但 permission_handler 已经帮我们做了兼容
      // 我们先请求 storage，如果拒绝，再尝试 photos
      
      Map<Permission, PermissionStatus> statuses = await [
        Permission.storage, // 旧版
        Permission.photos,  // 新版
      ].request();

      // 只要有一个是通过的，就行
      if (statuses[Permission.storage]!.isGranted || 
          statuses[Permission.photos]!.isGranted) {
        return true;
      }
      
      // 如果是永久拒绝（点了“不再询问”），需要引导用户去设置
      if (statuses[Permission.storage]!.isPermanentlyDenied || 
          statuses[Permission.photos]!.isPermanentlyDenied) {
        openAppSettings(); // 打开系统设置
      }
      return false;
    }
    return true; // iOS 暂时默认 true
  }
}