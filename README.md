# HonorAdCleaner
荣耀手机广告清理工具（全平台版）  支持 Windows、macOS、Linux 的 ADB 脚本，批量卸载/禁用荣耀/华为手机广告应用。
## 支持系统
- Windows 7/10/11
- macOS 10.15+
- Linux（Ubuntu/Debian/Fedora 等）

## 前提条件
1. 手机开启「USB 调试」（步骤见下方）
2. 电脑安装 ADB 工具：
   - Windows：下载 [platform-tools](https://developer.android.com/studio/releases/platform-tools) 并解压，将路径添加到环境变量
   - macOS：`brew install android-platform-tools`
   - Linux：`sudo apt install adb`（Debian/Ubuntu）或 `sudo dnf install adb`（Fedora）

## 开启 USB 调试步骤
1. 手机打开「设置 → 关于手机」，连续点击「版本号」7 次激活开发者模式
2. 返回「设置 → 系统和更新 → 开发者选项」，开启「USB 调试」和「仅充电模式下允许调试」
3. 连接电脑，在手机弹窗中选择「允许调试」并信任设备

## 使用方法
1. 下载对应系统的脚本（windows/macos/linux 文件夹）
2. 赋予执行权限（macOS/Linux）：
   ```bash
   chmod +x delete_honor_ads.sh
