# Firebase Login App

Ứng dụng Flutter với Firebase Authentication - Đăng nhập/Đăng ký bằng email & password.

## 🎯 Tính Năng

✅ Đăng ký tài khoản mới
✅ Đăng nhập với email & password
✅ StreamBuilder theo dõi trạng thái đăng nhập
✅ Hiển thị thông tin người dùng
✅ Xác thực email
✅ Đăng xuất
✅ Giao diện Material Design 3

## 📋 Công Nghệ

- **Flutter SDK**: ^3.9.0
- **firebase_core**: ^3.6.0
- **firebase_auth**: ^5.3.1

## 📁 Cấu Trúc Project

```
lib/
├── main.dart                 # Khởi tạo Firebase và app
├── firebase_options.dart     # Cấu hình Firebase
├── screens/
│   ├── auth_wrapper.dart    # StreamBuilder theo dõi auth state
│   ├── login_screen.dart    # Màn hình đăng nhập
│   ├── register_screen.dart # Màn hình đăng ký
│   └── home_screen.dart     # Màn hình chính (sau khi đăng nhập)
└── services/
    └── auth_service.dart    # Service xử lý Firebase Auth
```

## 🚀 Hướng Dẫn Chạy

### Bước 1: Cài Đặt Dependencies

```bash
flutter pub get
```

### Bước 2: Cấu Hình Firebase (BẮT BUỘC)

**Cách 1: Sử dụng FlutterFire CLI (Khuyên dùng - Nhanh nhất)**

```bash
# Cài đặt FlutterFire CLI
dart pub global activate flutterfire_cli

# Đăng nhập Firebase (nếu chưa)
firebase login

# Cấu hình Firebase cho project
flutterfire configure
```

Lệnh này sẽ:
- Tạo hoặc chọn Firebase project
- Đăng ký app với Firebase
- Tự động tạo file `firebase_options.dart`

**Cách 2: Cấu hình thủ công**

1. Vào [Firebase Console](https://console.firebase.google.com/)
2. Tạo project mới hoặc chọn project có sẵn
3. Thêm app cho từng platform:
   - **Android**: Tải `google-services.json` → đặt vào `android/app/`
   - **iOS**: Tải `GoogleService-Info.plist` → đặt vào `ios/Runner/`
   - **Web**: Copy config và cập nhật vào `lib/firebase_options.dart`

### Bước 3: Bật Email/Password Authentication

1. Vào Firebase Console
2. Chọn **Authentication** → **Sign-in method**
3. Bật **Email/Password**
4. Lưu thay đổi

### Bước 4: Chạy Ứng Dụng

```bash
flutter run
```

## 💡 Cách Sử Dụng

### Đăng Ký Tài Khoản Mới

1. Mở app → Nhấn "Register"
2. Điền thông tin:
   - Họ tên
   - Email
   - Mật khẩu (tối thiểu 6 ký tự)
   - Xác nhận mật khẩu
3. Nhấn "Register"
4. Tự động chuyển đến màn hình Home

### Đăng Nhập

1. Nhập email và password đã đăng ký
2. Nhấn "Login"
3. Chuyển đến màn hình Home

### Xem Thông Tin & Đăng Xuất

- Màn hình Home hiển thị:
  - Tên người dùng
  - Email
  - User ID
  - Trạng thái xác thực email
- Nhấn nút "Send Verification Email" để gửi email xác thực
- Nhấn icon đăng xuất (góc trên phải) để đăng xuất

## 🔧 Xử Lý Lỗi Thường Gặp

### Lỗi: App bị crash khi khởi động

**Nguyên nhân**: Chưa cấu hình Firebase

**Giải pháp**: Chạy `flutterfire configure` hoặc cấu hình thủ công

### Lỗi: "Email/Password sign-in is disabled"

**Nguyên nhân**: Chưa bật Email/Password authentication

**Giải pháp**: 
1. Vào Firebase Console
2. Authentication → Sign-in method
3. Bật Email/Password

### Lỗi: "Invalid API key"

**Nguyên nhân**: Sai cấu hình trong `firebase_options.dart`

**Giải pháp**: Chạy lại `flutterfire configure` hoặc kiểm tra lại API keys

## 🎨 Các Màn Hình

### 1. Màn Hình Đăng Nhập (Login)
- Input email & password
- Validate form
- Hiển thị lỗi
- Link đến màn hình đăng ký

### 2. Màn Hình Đăng Ký (Register)
- Input: Họ tên, email, password, xác nhận password
- Validate form (email hợp lệ, mật khẩu khớp, độ dài tối thiểu)
- Tự động cập nhật display name
- Link quay lại đăng nhập

### 3. Màn Hình Home
- Avatar người dùng
- Thông tin: Tên, email, user ID
- Trạng thái xác thực email
- Nút gửi email xác thực
- Nút đăng xuất (có confirm)

## 🔑 Các Tính Năng Kỹ Thuật

### StreamBuilder cho Auth State

```dart
StreamBuilder<User?>(
  stream: FirebaseAuth.instance.authStateChanges(),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return const HomeScreen(); // Đã đăng nhập
    }
    return const LoginScreen(); // Chưa đăng nhập
  },
)
```

Tự động cập nhật UI khi:
- Người dùng đăng nhập
- Người dùng đăng xuất
- Auth state thay đổi

### Service Layer (AuthService)

Tất cả operations với Firebase được tập trung tại `AuthService`:

- ✅ `signInWithEmailPassword()` - Đăng nhập
- ✅ `registerWithEmailPassword()` - Đăng ký
- ✅ `signOut()` - Đăng xuất
- ✅ `sendPasswordResetEmail()` - Reset password
- ✅ `sendEmailVerification()` - Gửi email xác thực

### Xử Lý Lỗi Firebase

App xử lý các lỗi Firebase Auth:

- `user-not-found` → "Không tìm thấy tài khoản"
- `wrong-password` → "Mật khẩu không đúng"
- `invalid-email` → "Email không hợp lệ"
- `email-already-in-use` → "Email đã được sử dụng"
- `weak-password` → "Mật khẩu quá yếu"
- `user-disabled` → "Tài khoản đã bị vô hiệu hóa"

## 🛠️ Commands Hữu Ích

```bash
# Cài dependencies
flutter pub get

# Cấu hình Firebase
flutterfire configure

# Chạy app
flutter run

# Kiểm tra lỗi
flutter analyze

# Clean build
flutter clean
```

## 📚 Tài Liệu Tham Khảo

- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Flutter Documentation](https://flutter.dev/docs)

## ⚡ Quick Start (TL;DR)

```bash
# 1. Cài dependencies
flutter pub get

# 2. Cấu hình Firebase
dart pub global activate flutterfire_cli
flutterfire configure

# 3. Bật Email/Password trong Firebase Console

# 4. Chạy app
flutter run
```

---

**Tạo bởi Flutter & Firebase** ❤️

