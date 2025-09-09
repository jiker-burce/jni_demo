#!/bin/bash

# 编译 Rust 库为所有 Android 架构的脚本

echo "开始编译 Rust 库..."

# 检查环境变量
if [ -z "$ANDROID_NDK_HOME" ]; then
    echo "错误: 请设置 ANDROID_NDK_HOME 环境变量"
    echo "例如: export ANDROID_NDK_HOME=/path/to/your/ndk"
    exit 1
fi

# 进入 Rust 项目目录
cd rust

# 编译所有目标架构
echo "编译 aarch64-linux-android..."
cargo build --target aarch64-linux-android --release

echo "编译 armv7-linux-androideabi..."
cargo build --target armv7-linux-androideabi --release

echo "编译 i686-linux-android..."
cargo build --target i686-linux-android --release

echo "编译 x86_64-linux-android..."
cargo build --target x86_64-linux-android --release

echo "编译完成！"
echo ""
echo "编译产物位置:"
echo "- target/aarch64-linux-android/release/libandroid_rust_lib.so"
echo "- target/armv7-linux-androideabi/release/libandroid_rust_lib.so"
echo "- target/i686-linux-android/release/libandroid_rust_lib.so"
echo "- target/x86_64-linux-android/release/libandroid_rust_lib.so"
