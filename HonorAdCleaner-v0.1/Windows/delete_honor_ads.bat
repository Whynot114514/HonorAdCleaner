@echo off
echo 正在检查设备连接...
adb devices | findstr /i "device" >nul
if %errorlevel% neq 0 (
    echo 未检测到设备，请确保手机已连接并开启USB调试
    pause
    exit /b 1
)

echo 等待3秒确认连接...
timeout /t 3 /nobreak >nul

echo 开始处理广告应用...
set ad_packages=(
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

for %%p in %ad_packages% do (
    adb shell pm uninstall --user 0 %%p >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ 卸载成功：%%p
    ) else (
        adb shell pm disable-user --user 0 %%p >nul 2>&1
        if %errorlevel% equ 0 (
            echo 🔒 禁用成功：%%p
        ) else (
            echo ❌ 未预装或无权限：%%p
        )
    )
)

echo 操作完成！
pause
