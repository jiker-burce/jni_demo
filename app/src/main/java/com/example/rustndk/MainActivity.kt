package com.example.rustndk

import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {
    
    companion object {
        init {
            // 加载 Rust 编译的库
            System.loadLibrary("android_rust_lib")
        }
    }
    
    // 声明 native 方法
    private external fun calculateFibonacci(n: Int): Int
    private external fun processString(input: String): String
    private external fun calculateSum(numbers: IntArray): Int
    private external fun getSystemInfo(): String
    
    private lateinit var resultTextView: TextView
    private lateinit var inputEditText: EditText
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        setupViews()
        setupClickListeners()
        
        // 显示系统信息
        displaySystemInfo()
    }
    
    private fun setupViews() {
        resultTextView = findViewById(R.id.resultTextView)
        inputEditText = findViewById(R.id.inputEditText)
    }
    
    private fun setupClickListeners() {
        // 斐波那契计算按钮
        findViewById<Button>(R.id.btnFibonacci).setOnClickListener {
            val input = inputEditText.text.toString().toIntOrNull() ?: 10
            val result = calculateFibonacci(input)
            resultTextView.text = "斐波那契($input) = $result"
        }
        
        // 字符串处理按钮
        findViewById<Button>(R.id.btnProcessString).setOnClickListener {
            val input = inputEditText.text.toString().ifEmpty { "Hello Rust!" }
            val result = processString(input)
            resultTextView.text = result
        }
        
        // 数组求和按钮
        findViewById<Button>(R.id.btnCalculateSum).setOnClickListener {
            val input = inputEditText.text.toString().ifEmpty { "1,2,3,4" }
            val numbers = try {
                input.split(",").map { it.trim().toInt() }.toIntArray()
            } catch (e: NumberFormatException) {
                intArrayOf(1, 2, 3, 4) // 默认值
            }
            val result = calculateSum(numbers)
            resultTextView.text = "数组 ${numbers.contentToString()} 的和 = $result"
        }
        
        // 系统信息按钮
        findViewById<Button>(R.id.btnSystemInfo).setOnClickListener {
            displaySystemInfo()
        }
    }
    
    private fun displaySystemInfo() {
        val info = getSystemInfo()
        resultTextView.text = info
    }
}
