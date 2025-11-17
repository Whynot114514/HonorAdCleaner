#!/bin/bash
echo "正在检查设备连接..."
adb devices | grep -q "device" || { echo "未检测到设备，请确保手机已连接并开启USB调试"; exit 1; }

echo "等待3秒确认连接..."
sleep 3

ad_packages=(
    "com.hihonor.advertise"
    "com.huawei.hwid.ad"
    "com.hihonor.magazine"
    "com.huawei.ad"
    "com.huawei.android.hwpay.ad"
    "com.hihonor.browser.ad"
    "com.huawei.systemserver.ad"
    "com.hihonor.push"
    "com.huawei.pushagent"
)

echo "开始处理广告应用..."
for pkg in "${ad_packages[@]}"; do
    if adb shell pm uninstall --user 0 "$pkg" >/dev/null 2>&1; then
        echo "✅ 卸载成功：$pkg"
    else
        if adb shell pm disable-user --user 0 "$pkg" >/dev/null 2>&1; then
            echo "🔒 禁用成功：$pkg"
        else
            echo "❌ 未预装或无权限：$pkg"
        fi
    fi
done

echo "操作完成！"
