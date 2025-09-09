# 快速启动指南

## 🚀 5分钟快速体验

### 1. 环境检查

```bash
# 检查 Rust 环境
rustc --version
cargo --version

# 运行测试脚本
./test_rust.sh
```

### 2. 设置 Android NDK

```bash
# 设置环境变量（替换为你的 NDK 路径）
export ANDROID_NDK_HOME=/Users/你的用户名/Library/Android/sdk/ndk/25.2.9519653
export ANDROID_NDK_ROOT=$ANDROID_NDK_HOME
```

### 3. 编译 Rust 库

```bash
# 编译所有架构
./build_rust.sh

# 或只编译 ARM64
cd rust && cargo build --target aarch64-linux-android --release
```

### 4. 运行 Android 应用

```bash
# 在 Android Studio 中打开项目
# 或使用命令行构建
./gradlew assembleDebug
./gradlew installDebug
```

## 📱 应用功能演示

1. **斐波那契计算** - 输入数字，计算斐波那契数列
2. **字符串处理** - 输入文本，转换为大写并添加前缀
3. **数组求和** - 计算预定义数组的和
4. **系统信息** - 显示 Rust 编译和运行时信息

## 🔧 故障排除

### 常见问题

- **NDK 路径错误**: 检查 `ANDROID_NDK_HOME` 环境变量
- **编译目标缺失**: 运行 `./setup_rust_targets.sh`
- **权限问题**: 确保脚本有执行权限 `chmod +x *.sh`

### 调试技巧

- 查看编译日志: `cargo build --target aarch64-linux-android --verbose`
- 检查库文件: `ls -la rust/target/aarch64-linux-android/release/`
- 查看 APK 内容: `unzip -l app/build/outputs/apk/debug/app-debug.apk`

## 🎯 面试要点

### 技术亮点

- ✅ Rust 内存安全特性
- ✅ JNI 跨语言调用
- ✅ 多架构交叉编译
- ✅ Gradle 构建集成
- ✅ CMake 链接配置

### 扩展方向

- 添加更多数学计算函数
- 集成第三方 Rust crate
- 实现异步处理
- 添加单元测试
- 性能基准测试
