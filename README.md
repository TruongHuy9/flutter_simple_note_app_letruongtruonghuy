#  Flutter Simple Note App

Ứng dụng ghi chú hiện đại được xây dựng bằng Flutter với giao diện UI/UX theo phong cách Material Design hiện đại.

## Features

-  Tạo ghi chú mới
-  Chỉnh sửa ghi chú
-  Xóa ghi chú bằng swipe
-  Tìm kiếm ghi chú
-  Lưu dữ liệu local
-  Modern UI Design
-  State Management với Provider
-  Responsive Mobile Layout

---


##  Home Screen

> Thêm ảnh màn hình trang chủ tại đây

<img width="413" height="821" alt="Screenshot 2026-05-07 130811" src="https://github.com/user-attachments/assets/82b0d0c1-dfd9-4944-8647-a4fe27f16872" />


---

##  Create Note Screen

> Thêm ảnh màn hình tạo ghi chú

<img width="442" height="830" alt="Screenshot 2026-05-07 130843" src="https://github.com/user-attachments/assets/9dc2cdeb-b0c4-46ef-9c31-6241c117955b" />


---

##  Edit Note Screen

> Thêm ảnh màn hình chỉnh sửa ghi chú

<img width="404" height="809" alt="Screenshot 2026-05-07 130927" src="https://github.com/user-attachments/assets/cf0326b6-81e3-4ab7-84ea-65e25c57ef41" />
<img width="400" height="822" alt="Screenshot 2026-05-07 131151" src="https://github.com/user-attachments/assets/f324754f-4fa7-4085-8de5-8da0c5f63414" />


---

##  Search Notes

> Thêm ảnh chức năng tìm kiếm

<img width="490" height="845" alt="Screenshot 2026-05-07 130858" src="https://github.com/user-attachments/assets/119a9a71-5d72-4c1c-901e-5e6cc8e9e9eb" />


---



##  Delete Notes

> Thêm ảnh chức năng tìm kiếm

<img width="394" height="820" alt="Screenshot 2026-05-07 130819" src="https://github.com/user-attachments/assets/cd7424fa-7ff0-4d7b-8e81-2f5edf874169" />
<img width="439" height="821" alt="Screenshot 2026-05-07 130824" src="https://github.com/user-attachments/assets/e6f4fbb2-10b3-4599-8cb5-c0109acfd757" />
<img width="475" height="866" alt="Screenshot 2026-05-07 130832" src="https://github.com/user-attachments/assets/70711188-4911-4b0c-a4ec-e46b903da0c7" />


---


---

# 📂 Project Structure

```bash
lib/
│
├── database/
│   └── db_helper.dart
│
├── models/
│   └── note.dart
│
├── providers/
│   └── note_providers.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── note_editor_screen.dart
│   └── note_new_screen.dart
│
├── widgets/
│   ├── note_card.dart
│   ├── notes_list.dart
│   └── search_bar.dart
│
├── app_colors.dart
└── main.dart
```

---

#  Getting Started

## 1️⃣Clone Repository

```bash
git clone [https://github.com/your_username/flutter_simple_note_app](https://github.com/TruongHuy9/flutter_simple_note_app_letruongtruonghuy).git
```

---

## 2️⃣ Open Project

```bash
cd flutter_simple_note_app
```

---

## 3️⃣ Install Dependencies

```bash
flutter pub get
```

---

## 4️⃣ Run App

```bash
flutter run
```

---

#  Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  sqflite: ^2.2.8+4
  path_provider: ^2.1.5
  provider: ^6.0.5
  intl: ^0.18.1
  path: ^1.9.1
```

---

#  Future Improvements

-  Dark Mode
-  Cloud Sync
-  Authentication
-  Tags & Categories
-  Pin Notes
-  Voice Notes
-  Attach Images
-  AI Note Summary

---

