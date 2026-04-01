# Tài Liệu Thiết Kế: Flutter Onboarding & Login UI

## Tổng Quan

Dự án xây dựng 2 màn hình UI tĩnh cho ứng dụng Flutter "chatbox_toan":
- **OnboardingScreen**: Màn hình giới thiệu với Diamond Grid layout và page indicator.
- **LoginScreen**: Màn hình đăng nhập với form input, social login buttons.

Không có backend, API hay state management phức tạp. Chỉ dùng `StatefulWidget` cho toggle password visibility và điều hướng đơn giản bằng `Navigator`.

---

## Kiến Trúc

```
lib/
├── main.dart                  # Entry point, MaterialApp setup
├── screens/
│   ├── onboarding_screen.dart # Màn hình Onboarding
│   └── login_screen.dart      # Màn hình Login
├── widgets/
│   ├── diamond_grid.dart      # Widget Diamond Grid 4 ảnh
│   ├── page_indicator.dart    # Widget Page Indicator dots
│   ├── social_login_button.dart # Widget nút Social Login
│   └── or_divider.dart        # Widget divider "Or"
└── constants/
    └── app_colors.dart        # Màu sắc constants
```

**Luồng điều hướng:**
```
OnboardingScreen → [Nhấn "Next"] → LoginScreen
```

---

## Các Thành Phần và Giao Diện

### 1. `AppColors` (constants/app_colors.dart)

```dart
class AppColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color cyan = Color(0xFF00BCD4);
  static const Color grey = Color(0xFFCCCCCC);
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
}
```

### 2. `DiamondGrid` Widget

Bố cục 4 ảnh hình thoi sử dụng `Stack` + `Transform.rotate`:
- Container ngoài xoay 45 độ
- 4 ảnh trong Grid 2x2, mỗi ảnh xoay ngược lại -45 độ để hiển thị thẳng
- Mỗi ảnh là `ClipRRect` với `borderRadius` để bo góc

```
     [Ảnh 1]
  [Ảnh 2] [Ảnh 3]
     [Ảnh 4]
```

### 3. `PageIndicator` Widget

- Nhận `count` (số chấm) và `activeIndex` (chấm đang active)
- Chấm active: màu `AppColors.primary`, kích thước lớn hơn
- Chấm inactive: màu `AppColors.grey`
- Dùng `Row` với `List.generate`

### 4. `OrDivider` Widget

- `Row` gồm: `Expanded(Divider)` + `Text("Or")` + `Expanded(Divider)`

### 5. `SocialLoginButton` Widget

- Nhận `label`, `icon` (Widget), `onPressed`
- Nền trắng, viền xám, bo góc đầy đủ
- Icon bên trái, text ở giữa

### 6. `OnboardingScreen`

- `Scaffold` với `SafeArea`
- `SingleChildScrollView` để hỗ trợ màn hình nhỏ
- Cấu trúc từ trên xuống:
  1. `DiamondGrid` (ảnh placeholder từ `assets/` hoặc `NetworkImage`)
  2. Tiêu đề lớn
  3. Mô tả nhỏ
  4. `PageIndicator`
  5. Nút "Next" (`ElevatedButton`)

### 7. `LoginScreen`

- `Scaffold` với `SafeArea`
- `SingleChildScrollView`
- Cấu trúc từ trên xuống:
  1. Logo (Stack: Container tím + Text "MG" + Icon sparkle)
  2. Tiêu đề "Welcome Back!"
  3. Phụ đề "Enter your login details"
  4. 3 `TextField` (Name, Email, Password)
  5. Nút "Login"
  6. `OrDivider`
  7. `SocialLoginButton` Facebook
  8. `SocialLoginButton` Google
  9. Text "Already have an account? Login"

---

## Mô Hình Dữ Liệu

Không có data model phức tạp. Chỉ có state cục bộ:

```dart
// LoginScreen state
bool _obscurePassword = true; // Toggle hiển thị/ẩn mật khẩu
```

---

## Thuộc Tính Đúng Đắn (Correctness Properties)

*Một thuộc tính là đặc điểm hoặc hành vi phải đúng trong mọi lần thực thi hợp lệ của hệ thống — về cơ bản là một phát biểu hình thức về những gì hệ thống phải làm. Các thuộc tính là cầu nối giữa đặc tả dễ đọc và đảm bảo đúng đắn có thể kiểm chứng tự động.*

### Property 1: Toggle mật khẩu là idempotent theo cặp

*Với bất kỳ* trạng thái ban đầu của `_obscurePassword`, nhấn icon mắt hai lần liên tiếp phải trả về trạng thái ban đầu.
**Validates: Requirements 4.5**

### Property 2: Page Indicator hiển thị đúng số chấm

*Với bất kỳ* giá trị `count` hợp lệ (count > 0), `PageIndicator` phải render đúng `count` chấm tròn.
**Validates: Requirements 1.5, 1.6**

### Property 3: Chấm active luôn có màu Primary

*Với bất kỳ* `activeIndex` hợp lệ (0 <= activeIndex < count), chấm tại vị trí `activeIndex` phải có màu `AppColors.primary`, tất cả chấm còn lại phải có màu xám.
**Validates: Requirements 1.6**

### Property 4: Nút Next luôn điều hướng sang LoginScreen

*Với bất kỳ* trạng thái nào của `OnboardingScreen`, nhấn nút "Next" phải dẫn đến `LoginScreen` được push vào navigation stack.
**Validates: Requirements 2.1**

---

## Xử Lý Lỗi

Vì đây là UI tĩnh, xử lý lỗi chủ yếu là:
- Ảnh placeholder nếu asset không tải được: dùng `Container` màu xám với icon
- Không có network call nên không cần error handling cho API

---

## Chiến Lược Kiểm Thử

### Unit Tests (Widget Tests)

- Test `PageIndicator` render đúng số chấm với các giá trị `count` khác nhau
- Test `PageIndicator` chấm active có màu đúng
- Test `LoginScreen` toggle password visibility khi nhấn icon mắt
- Test `OnboardingScreen` có nút "Next" và điều hướng đúng

### Property-Based Tests

Dùng thư viện `fast_check` (Dart) hoặc viết property test thủ công với nhiều input:

- **Property 1**: Toggle password 2 lần → trạng thái không đổi
- **Property 2**: PageIndicator với count=N → render N widget chấm
- **Property 3**: activeIndex=i → chỉ chấm thứ i có màu primary

**Cấu hình**: Mỗi property test chạy tối thiểu 100 lần với input ngẫu nhiên.

**Tag format**: `Feature: flutter-onboarding-login-ui, Property {N}: {mô tả}`
