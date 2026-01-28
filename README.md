# Ứng dụng Đọc Từ Ngẫu Nhiên

Ứng dụng Android đơn giản để đọc ngẫu nhiên các từ từ file dữ liệu.

## Tính năng

- Đọc từ ngẫu nhiên từ file `words.txt` trong thư mục `assets`
- Hỗ trợ các delimiter thông thường: khoảng trắng, dấu phẩy, xuống dòng, tab
- Giao diện đơn giản, dễ sử dụng

## Cấu trúc dự án

```
pronounce/
├── app/
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/pronounce/
│   │   │   │   └── MainActivity.kt
│   │   │   ├── res/
│   │   │   │   ├── layout/
│   │   │   │   │   └── activity_main.xml
│   │   │   │   └── values/
│   │   │   │       └── strings.xml
│   │   │   ├── assets/
│   │   │   │   └── words.txt
│   │   │   └── AndroidManifest.xml
│   │   └── build.gradle.kts
├── build.gradle.kts
├── settings.gradle.kts
└── gradle.properties
```

## Cách sử dụng

1. **Chuẩn bị file dữ liệu**: 
   - File `words.txt` đã được tạo sẵn trong `app/src/main/assets/`
   - Bạn có thể chỉnh sửa file này để thêm/bớt từ
   - Các từ có thể được phân tách bằng: khoảng trắng, dấu phẩy, xuống dòng, tab

2. **Mở dự án**:
   - Mở dự án trong Android Studio
   - Đợi Gradle sync hoàn tất

3. **Chạy ứng dụng**:
   - Kết nối thiết bị Android hoặc khởi động emulator
   - Nhấn Run để chạy ứng dụng

4. **Sử dụng ứng dụng**:
   - Ứng dụng sẽ tự động hiển thị một từ ngẫu nhiên khi khởi động
   - Nhấn nút "Đọc Từ Ngẫu Nhiên" để hiển thị từ mới

## Tùy chỉnh file dữ liệu

Bạn có thể chỉnh sửa file `app/src/main/assets/words.txt` với định dạng:

```
từ1 từ2 từ3
từ4, từ5, từ6
từ7
từ8    từ9
```

Ứng dụng sẽ tự động tách các từ bằng các delimiter: khoảng trắng, dấu phẩy, xuống dòng, tab.

## Yêu cầu hệ thống

- Android Studio Hedgehog hoặc mới hơn
- Android SDK 24 (Android 7.0) trở lên
- Kotlin 1.9.20+

## Ghi chú

- File `words.txt` phải được đặt trong thư mục `assets` để ứng dụng có thể đọc được
- Nếu file không tồn tại hoặc rỗng, ứng dụng sẽ hiển thị thông báo lỗi
