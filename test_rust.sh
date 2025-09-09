#!/bin/bash

# 测试 Rust 库编译的脚本

echo "=== Rust Android NDK 测试脚本 ==="
echo ""

# 检查 Rust 是否安装
if ! command -v rustc &> /dev/null; then
    echo "❌ 错误: 未找到 Rust 编译器"
    echo "请安装 Rust: https://rustup.rs/"
    exit 1
fi

if ! command -v cargo &> /dev/null; then
    echo "❌ 错误: 未找到 Cargo"
    echo "请安装 Rust: https://rustup.rs/"
    exit 1
fi

echo "✅ Rust 版本: $(rustc --version)"
echo "✅ Cargo 版本: $(cargo --version)"
echo ""

# 检查 Android 目标是否已安装
echo "检查 Android 编译目标..."
targets=("aarch64-linux-android" "armv7-linux-androideabi" "i686-linux-android" "x86_64-linux-android")

for target in "${targets[@]}"; do
    if rustup target list --installed | grep -q "$target"; then
        echo "✅ $target 已安装"
    else
        echo "❌ $target 未安装"
        echo "运行: rustup target add $target"
    fi
done

echo ""

# 检查环境变量
if [ -z "$ANDROID_NDK_HOME" ]; then
    echo "⚠️  警告: ANDROID_NDK_HOME 环境变量未设置"
    echo "请设置: export ANDROID_NDK_HOME=/path/to/your/ndk"
else
    echo "✅ ANDROID_NDK_HOME: $ANDROID_NDK_HOME"
fi

echo ""

# 测试编译
echo "测试编译 Rust 库..."
cd rust

if cargo check --target aarch64-linux-android; then
    echo "✅ Rust 库语法检查通过"
else
    echo "❌ Rust 库语法检查失败"
    exit 1
fi

echo ""
echo "=== 测试完成 ==="
echo ""
echo "下一步:"
echo "1. 设置 ANDROID_NDK_HOME 环境变量"
echo "2. 运行 ./build_rust.sh 编译库"
echo "3. 在 Android Studio 中打开项目并运行"
