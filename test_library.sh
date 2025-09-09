#!/bin/bash

# 测试 Rust 库编译结果的脚本

echo "=== Rust Android 库测试 ==="
echo ""

# 检查库文件是否存在
echo "检查编译产物..."
architectures=("aarch64-linux-android" "armv7-linux-androideabi" "i686-linux-android" "x86_64-linux-android")
android_archs=("arm64-v8a" "armeabi-v7a" "x86" "x86_64")

for i in "${!architectures[@]}"; do
    rust_arch="${architectures[$i]}"
    android_arch="${android_archs[$i]}"
    
    lib_file="rust/target/$rust_arch/release/libandroid_rust_lib.so"
    android_lib="app/src/main/jniLibs/$android_arch/libandroid_rust_lib.so"
    
    if [ -f "$lib_file" ]; then
        echo "✅ $rust_arch: $lib_file ($(stat -f%z "$lib_file") bytes)"
        
        # 检查是否复制到 Android 目录
        if [ -f "$android_lib" ]; then
            echo "   ✅ 已复制到 $android_lib"
        else
            echo "   ❌ 未复制到 Android 目录"
        fi
    else
        echo "❌ $rust_arch: 库文件不存在"
    fi
done

echo ""
echo "=== 库文件信息 ==="
for android_arch in "${android_archs[@]}"; do
    lib_file="app/src/main/jniLibs/$android_arch/libandroid_rust_lib.so"
    if [ -f "$lib_file" ]; then
        echo "📱 $android_arch:"
        echo "   文件大小: $(stat -f%z "$lib_file") bytes"
        echo "   架构: $(file "$lib_file" | cut -d: -f2)"
        echo ""
    fi
done

echo "=== 模拟器状态 ==="
adb devices

echo ""
echo "=== 下一步 ==="
echo "1. 在 Android Studio 中打开项目"
echo "2. 连接设备或启动模拟器"
echo "3. 运行应用并测试 JNI 功能"
echo ""
echo "或者手动安装 APK:"
echo "adb install app/build/outputs/apk/debug/app-debug.apk"
