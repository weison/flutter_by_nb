太棒了，Git 已经就绪，这是一个好的开始。

接下来我们进入核心环节：**安装 Flutter SDK 并配置 Android 环境**。

由于您在国内（根据您之前提到的阿里云 OSS 场景），**网络环境**是阻碍 Flutter 安装的最大“坑”。因此，我在下面的步骤中加入了**国内镜像配置**，这非常关键，请务必执行。

请按以下顺序操作：

### 第二步：配置国内镜像（加速下载）

在下载 Flutter 之前，先配置环境变量，否则后续下载依赖会非常慢甚至失败。

1. 按 `Win + S` 搜索 **“编辑系统环境变量”** 并打开。
2. 点击右下角的 **“环境变量”** 按钮。
3. 在 **“用户变量”**（上面的框）区域，点击 **“新建”**，添加以下两组变量：
* **变量名**: `PUB_HOSTED_URL`
* **变量值**: `https://pub.flutter-io.cn`


* **变量名**: `FLUTTER_STORAGE_BASE_URL`
* **变量值**: `https://storage.flutter-io.cn`





*(注：这是官方的国内镜像，稳如老狗。)*

---

### 第三步：获取 Flutter SDK

虽然我们要用 FVM 管理版本，但我们首先需要一个“基底” Flutter 环境来提供基础的 `dart` 命令，以便安装 FVM。

1. **下载 Stable 包**：
* 访问 [Flutter 官网 Windows 下载页](https://docs.flutter.dev/get-started/install/windows) 下载最新的 `stable` 版本 zip 包。


2. **解压**：
* 将压缩包解压到一个路径中，**注意：路径中不要有中文，也不要放在 `C:\Program Files` 这种需要高权限的目录下**。
* 推荐路径：`C:\src\flutter` (如果没有 src 文件夹就新建一个)。


3. **配置 PATH**：
* 回到刚才的 **“环境变量”** 窗口。
* 在 **“用户变量”** 里找到 `Path`，选中并点击 **“编辑”**。
* 点击 **“新建”**，输入你刚才解压的 `bin` 目录路径，例如：`C:\src\flutter\bin`。
* 一路点击“确定”保存退出。



**验证一下：**
关闭所有旧的命令行窗口，打开一个新的 PowerShell 或 CMD，输入：

```bash
flutter --version

```

如果能看到版本号，说明基础环境装好了。

---

### 第四步：安装 Android Studio & 工具链 (最繁琐的一步)

Flutter 需要 Android 的编译工具链。

1. **下载安装**：
* 下载 [Android Studio](https://developer.android.com/studio) 并安装。
* 安装过程中一路 Next，**确保勾选 "Android Virtual Device"**。


2. **安装命令行工具 (关键！)**：
* 打开 Android Studio。
* 点击界面上的 **More Actions** -> **SDK Manager** (或者进入设置找到 SDK Manager)。
* 点击中间的 **SDK Tools** 标签页。
* **勾选 `Android SDK Command-line Tools (latest)**` (这个默认是不勾选的，必须手动勾选！)。
* 点击 Apply 下载安装。


3. **同意协议**：
* 回到命令行 (CMD/PowerShell)，执行：
```bash
flutter doctor --android-licenses

```


* 遇到提问一路输入 `y` 并回车，直到结束。



---

### 第五步：安装 FVM 并下载指定版本 (3.29.2)

现在基础环境有了，我们来达成你的目标：**用 FVM 管理 Flutter 3.29.2**。

1. **安装 FVM**：
在命令行执行：
```bash
dart pub global activate fvm

```


2. **配置 FVM 环境变量**：
* 安装完成后，命令行会提示你把一个路径添加到 Path（通常是 `C:\Users\你的用户名\AppData\Local\Pub\Cache\bin`）。
* **必须**把这个路径加到系统的 Path 环境变量中（参考第三步的操作），否则系统找不到 `fvm` 命令。


3. **安装 3.29.2**：
重开命令行，执行：
```bash
fvm install 3.29.2

```


*(注：如果 3.29.2 尚未发布到 Stable 渠道，fvm 会尝试在 beta 或 master 渠道查找，或者你可以指定具体的 commit hash。假设该版本已存在)*
4. **设置全局默认（可选）**：
```bash
fvm global 3.29.2

```



---

### 第六步：最终检查

在命令行执行：

```bash
fvm flutter doctor

```

**你应该看到的全是 ✅ (绿色对钩)。**

如果有 ❌ (红色叉号)，通常是 Visual Studio (C++环境) 没装。**对于做 Android 开发，Visual Studio 报错可以忽略**，只要 "Android toolchain" 是绿的就行。

