package com.pronounce

import android.os.Bundle
import android.speech.tts.TextToSpeech
import android.util.Log
import android.widget.Button
import android.widget.EditText
import android.widget.ImageButton
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import java.io.File
import java.io.InputStream
import java.util.*

class MainActivity : AppCompatActivity(), TextToSpeech.OnInitListener {
    
    private lateinit var wordTextView: TextView
    private lateinit var randomButton: Button
    private lateinit var editButton: ImageButton
    private var wordsList: MutableList<String> = mutableListOf()
    private var tts: TextToSpeech? = null

    private val fileName = "words_v2.txt"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        wordTextView = findViewById(R.id.wordTextView)
        randomButton = findViewById(R.id.randomButton)
        editButton = findViewById(R.id.editButton)

        tts = TextToSpeech(this, this)
        
        loadWords()
        
        randomButton.setOnClickListener {
            showRandomWord()
        }
        
        editButton.setOnClickListener {
            showEditDialog()
        }

        showRandomWord()
    }
    
    override fun onInit(status: Int) {
        if (status == TextToSpeech.SUCCESS) {
            tts?.setLanguage(Locale.US)
        }
    }
    
    private fun loadWords() {
        try {
            val file = File(filesDir, fileName)
            val content = if (file.exists()) {
                file.readText()
            } else {
                // Lần đầu chạy, đọc từ assets
                val inputStream: InputStream = assets.open("words.txt")
                val text = inputStream.bufferedReader().use { it.readText() }
                // Lưu vào bộ nhớ trong để có thể sửa đổi sau này
                file.writeText(text)
                text
            }
            
            wordsList = content.split(Regex("[\\s\\n\\r\\t,]+"))
                .map { it.trim() }
                .filter { it.isNotEmpty() }
                .toMutableList()

        } catch (e: Exception) {
            Log.e("Error", "Load words failed: ${e.message}")
        }
    }

    private fun showEditDialog() {
        val file = File(filesDir, fileName)
        val currentContent = if (file.exists()) file.readText() else ""

        val editText = EditText(this)
        editText.setText(currentContent)
        editText.setPadding(40, 40, 40, 40)

        AlertDialog.Builder(this)
            .setTitle("Chỉnh sửa danh sách từ")
            .setMessage("Nhập các từ cách nhau bởi dấu cách hoặc xuống dòng")
            .setView(editText)
            .setPositiveButton("Lưu") { _, _ ->
                val newContent = editText.text.toString()
                saveWords(newContent)
            }
            .setNegativeButton("Hủy", null)
            .show()
    }

    private fun saveWords(content: String) {
        try {
            val file = File(filesDir, fileName)
            file.writeText(content)

            // Cập nhật lại list đang chạy
            wordsList = content.split(Regex("[\\s\\n\\r\\t,]+"))
                .map { it.trim() }
                .filter { it.isNotEmpty() }
                .toMutableList()
            
        } catch (e: Exception) {
            Log.e("Error", "Save words failed: ${e.message}")
        }
    }
    
    private fun showRandomWord() {
        if (wordsList.isNotEmpty()) {
            val randomWord = wordsList.random()
            wordTextView.text = randomWord
            speakWord(randomWord)
        } else {
            wordTextView.text = "Trống!"
        }
    }
    
    private fun speakWord(word: String) {
        tts?.speak(word, TextToSpeech.QUEUE_FLUSH, null, null)
    }
    
    override fun onDestroy() {
        tts?.shutdown()
        super.onDestroy()
    }
}
