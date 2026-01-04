import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import '../../common/utils/permission_utils.dart';

class GalleryController extends GetxController {
  // 所有的相册文件夹 (如: 最近项目, Screenshots)
  final albums = <AssetPathEntity>[].obs;
  // 当前选中的相册内的图片列表
  final assets = <AssetEntity>[].obs;
  // 当前选中的相册
  AssetPathEntity? currentAlbum;

  @override
  void onInit() {
    super.onInit();
    _initialGallery();
  }

  void _initialGallery() async {
    // 1. 请求权限
    bool hasPermission = await PermissionUtils.requestPhotos();
    if (!hasPermission) {
      Get.snackbar("权限不足", "请在设置中开启相册权限以制作 AI 图片");
      return;
    }

    // 2. 获取相册列表
    // type: RequestType.image 只获取图片，不要视频
    List<AssetPathEntity> paths = await PhotoManager.getAssetPathList(
      type: RequestType.image, 
    );
    
    albums.value = paths;

    // 3. 默认加载第一个相册（通常是“最近项目”）
    if (paths.isNotEmpty) {
      loadAssets(paths.first);
    }
  }

  Future<void> loadAssets(AssetPathEntity album) async {
    currentAlbum = album;
    // 分页获取：这里先获取前 80 张作为 MVP
    // 实际生产中要做上拉加载更多
    List<AssetEntity> list = await album.getAssetListPaged(page: 0, size: 80);
    assets.value = list;
  }
  
  // 选中图片
  void onSelectPhoto(AssetEntity entity) {
     // TODO: 下一步就是把这张图传去编辑页
     print("选中了图片: ${entity.id}");
  }
}