#include <jni.h>
#include <string>
#include <android/log.h>

#define LOG_TAG "RustNDK"
#define LOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

extern "C" JNIEXPORT jstring JNICALL
Java_com_example_rustndk_MainActivity_stringFromJNI(
        JNIEnv* env,
        jobject /* this */) {
    std::string hello = "Hello from C++!";
    LOGI("C++ library loaded successfully");
    return env->NewStringUTF(hello.c_str());
}

// 这个文件展示了如何混合使用 C++ 和 Rust
// 在实际项目中，可以在这里添加 C++ 特定的功能
// 然后通过 JNI 调用 Rust 函数
