use jni::JNIEnv;
use jni::objects::{JClass, JString};
use jni::sys::{jint, jstring};

/// 计算斐波那契数列
/// 对应 Java 方法: public native int calculateFibonacci(int n);
#[no_mangle]
pub extern "C" fn Java_com_example_rustndk_MainActivity_calculateFibonacci(
    _env: JNIEnv,
    _class: JClass,
    n: jint,
) -> jint {
    calculate_fibonacci(n)
}

/// 字符串处理函数 - 将输入字符串转换为大写并添加前缀
/// 对应 Java 方法: public native String processString(String input);
#[no_mangle]
pub extern "C" fn Java_com_example_rustndk_MainActivity_processString(
    mut env: JNIEnv,
    _class: JClass,
    input: JString,
) -> jstring {
    // 从 JString 获取 Rust String
    let input_str: String = match env.get_string(&input) {
        Ok(s) => s.into(),
        Err(_) => {
            return env
                .new_string("Error: Invalid input string")
                .unwrap()
                .into_raw();
        }
    };

    // 处理字符串
    let result = format!("Rust处理: {}", input_str.to_uppercase());

    // 创建新的 JString 并返回
    match env.new_string(&result) {
        Ok(jstring) => jstring.into_raw(),
        Err(_) => std::ptr::null_mut(),
    }
}

/// 计算数组元素的和
/// 对应 Java 方法: public native int calculateSum(int[] numbers);
#[no_mangle]
pub extern "C" fn Java_com_example_rustndk_MainActivity_calculateSum(
    mut env: JNIEnv,
    _class: JClass,
    numbers: jni::sys::jintArray,
) -> jint {
    // 将原始指针转换为 JPrimitiveArray
    let jarray = unsafe { jni::objects::JPrimitiveArray::from_raw(numbers) };

    // 获取数组元素
    let elements =
        match unsafe { env.get_array_elements(&jarray, jni::objects::ReleaseMode::NoCopyBack) } {
            Ok(elements) => elements,
            Err(_) => return 0,
        };

    // 计算和
    let sum: i32 = elements.iter().sum();

    // 释放数组元素
    drop(elements);

    sum
}

/// 获取系统信息
/// 对应 Java 方法: public native String getSystemInfo();
#[no_mangle]
pub extern "C" fn Java_com_example_rustndk_MainActivity_getSystemInfo(
    env: JNIEnv,
    _class: JClass,
) -> jstring {
    let info = format!(
        "Rust版本: 1.70+\n编译目标: {}\n时间戳: {}",
        std::env::consts::ARCH,
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .unwrap()
            .as_secs()
    );

    match env.new_string(&info) {
        Ok(jstring) => jstring.into_raw(),
        Err(_) => std::ptr::null_mut(),
    }
}

// Rust 内部实现函数
fn calculate_fibonacci(n: i32) -> i32 {
    match n {
        0 => 0,
        1 => 1,
        _ => {
            let mut a = 0;
            let mut b = 1;
            for _ in 2..=n {
                let temp = a + b;
                a = b;
                b = temp;
            }
            b
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_fibonacci() {
        assert_eq!(calculate_fibonacci(0), 0);
        assert_eq!(calculate_fibonacci(1), 1);
        assert_eq!(calculate_fibonacci(10), 55);
        assert_eq!(calculate_fibonacci(20), 6765);
    }
}
