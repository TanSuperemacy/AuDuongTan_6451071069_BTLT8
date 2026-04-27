# Bài Tập Chương 11 - Lập Trình Ứng Dụng Di Động

## Cấu trúc project

```
lib/
├── main.dart              ← Menu chọn bài tập
├── bai1/                  ← Bài 1: Ghi chú cơ bản (SQLite CRUD)
│   ├── apps/bai1_app.dart
│   ├── controllers/note_controller.dart
│   ├── demo/              ← Đặt ảnh demo vào đây
│   ├── models/note.dart
│   ├── utils/note_database.dart
│   └── views/
│       ├── note_list_view.dart
│       └── note_form_view.dart
├── bai2/                  ← Bài 2: Ghi chú có danh mục (Foreign Key)
├── bai3/                  ← Bài 3: To-do List + JSON backup
├── bai4/                  ← Bài 4: Quản lý chi tiêu
├── bai5/                  ← Bài 5: Từ điển offline
├── bai6/                  ← Bài 6: Lưu ảnh offline
└── bai7/                  ← Bài 7: Sinh viên - Môn học (nhiều-nhiều)

assets/
└── dictionary.json        ← Dữ liệu từ điển cho Bài 5
```

## Dependencies

```yaml
sqflite: ^2.3.2
path: ^1.9.0
path_provider: ^2.1.2
image_picker: ^1.0.7
```

## Cài đặt

```bash
flutter pub get
flutter run
```

## Ghi chú từng bài

| Bài | Chức năng | Kỹ thuật |
|-----|-----------|----------|
| 1 | Ghi chú CRUD | SQLite cơ bản |
| 2 | Ghi chú + danh mục | SQLite Foreign Key, Dropdown, Filter |
| 3 | To-do list + backup | SQLite + File JSON (Export/Import) |
| 4 | Chi tiêu cá nhân | SQLite nhiều bảng, SUM GROUP BY |
| 5 | Từ điển offline | Load JSON → SQLite, tìm kiếm LIKE |
| 6 | Gallery ảnh | File (image_picker) + SQLite path |
| 7 | SV - Môn học | SQLite quan hệ nhiều-nhiều, TabBar |

## Lưu ý Bài 6

Cần thêm permission trong `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
```

Và trong `ios/Runner/Info.plist`:
```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>Cần truy cập thư viện ảnh</string>
```
