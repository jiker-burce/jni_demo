#!/bin/bash

# 测试 JNI 功能的脚本

echo "=== Rust Android NDK JNI 功能测试 ==="
echo ""

# 检查应用是否已安装
echo "1. 检查应用安装状态..."
if adb shell pm list packages | grep -q "com.example.rustndk"; then
    echo "✅ 应用已安装"
else
    echo "❌ 应用未安装"
    exit 1
fi

# 检查应用是否正在运行
echo ""
echo "2. 检查应用运行状态..."
if adb shell ps | grep -q "com.example.rustndk"; then
    echo "✅ 应用正在运行"
else
    echo "⚠️  应用未运行，正在启动..."
    adb shell am start -n com.example.rustndk/.MainActivity
    sleep 3
fi

# 检查 Rust 库是否正确加载
echo ""
echo "3. 检查 Rust 库加载状态..."
if adb shell cat /proc/$(adb shell pidof com.example.rustndk)/maps | grep -q "android_rust_lib"; then
    echo "✅ Rust 库已正确加载"
else
    echo "❌ Rust 库未加载"
fi

# 测试 JNI 函数调用
echo ""
echo "4. 测试 JNI 函数调用..."
echo "   通过 UI 测试以下功能："
echo "   - 斐波那契计算"
echo "   - 字符串处理"
echo "   - 数组求和"
echo "   - 系统信息获取"

# 检查应用崩溃日志
echo ""
echo "5. 检查应用崩溃日志..."
crash_log=$(adb logcat -d | grep -A 5 -B 5 "FATAL EXCEPTION.*com.example.rustndk" | tail -20)
if [ -n "$crash_log" ]; then
    echo "❌ 发现崩溃日志："
    echo "$crash_log"
else
    echo "✅ 未发现崩溃日志"
fi

# 检查 JNI 相关错误
echo ""
echo "6. 检查 JNI 相关错误..."
jni_errors=$(adb logcat -d | grep -i "jni\|unsatisfiedlinkerror\|dlopen" | grep "com.example.rustndk" | tail -10)
if [ -n "$jni_errors" ]; then
    echo "⚠️  发现 JNI 相关错误："
    echo "$jni_errors"
else
    echo "✅ 未发现 JNI 相关错误"
fi

echo ""
echo "=== 测试完成 ==="
echo ""
echo "📱 请在模拟器中手动测试以下功能："
echo "1. 点击 '斐波那契' 按钮，输入数字 10，查看结果"
echo "2. 点击 '字符串处理' 按钮，输入文本，查看结果"
echo "3. 点击 '数组求和' 按钮，查看结果"
echo "4. 点击 '系统信息' 按钮，查看 Rust 编译信息"
echo ""
echo "如果所有功能都正常工作，说明 Rust NDK 集成成功！"
