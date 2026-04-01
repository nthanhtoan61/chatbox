# Kế Hoạch Triển Khai: Flutter Onboarding & Login UI

## Tổng Quan

Xây dựng 2 màn hình UI tĩnh cho ứng dụng Flutter "chatbox_toan":
- OnboardingScreen với Diamond Grid layout
- LoginScreen với form inputs và social login buttons

Không có backend hay state management phức tạp. Chỉ cần UI widgets và điều hướng đơn giản.

---

## Tasks

- [x] 1. Khởi tạo dự án Flutter và cấu trúc thư mục
  - Tạo dự án Flutter mới tên "chatbox_toan"
  - Tạo cấu trúc thư mục: `lib/screens/`, `lib/widgets/`, `lib/constants/`
  - Tạo file `lib/constants/app_colors.dart` với các màu constants (Primary #6C63FF, Cyan, Grey, Facebook Blue, White)
  - _Requirements: 6.1, 6.3_

- [x] 2. Tạo các widget tái sử dụng
  - [x] 2.1 Tạo widget `PageIndicator` (lib/widgets/page_indicator.dart)
    - Nhận `count` và `activeIndex` làm parameters
    - Render dãy chấm tròn, chấm active màu primary, các chấm khác màu xám
    - Dùng `Row` với `List.generate` để tạo các chấm
    - _Requirements: 1.5, 1.6_

  - [ ]* 2.2 Viết property test cho PageIndicator
    - **Property 2: Page Indicator hiển thị đúng số chấm**
    - **Validates: Requirements 1.5, 1.6**

  - [x] 2.3 Tạo widget `DiamondGrid` (lib/widgets/diamond_grid.dart)
    - Nhận list 4 image paths làm parameter
    - Dùng `Stack` + `Transform.rotate` để tạo bố cục hình thoi
    - Container ngoài xoay 45 độ, 4 ảnh trong Grid 2x2, mỗi ảnh xoay -45 độ
    - Mỗi ảnh dùng `ClipRRect` với `borderRadius` để bo góc
    - _Requirements: 1.1, 1.2_

  - [x] 2.4 Tạo widget `OrDivider` (lib/widgets/or_divider.dart)
    - Render `Row` với: `Expanded(Divider)` + `Text("Or")` + `Expanded(Divider)`
    - _Requirements: 5.2_

  - [x] 2.5 Tạo widget `SocialLoginButton` (lib/widgets/social_login_button.dart)
    - Nhận `label`, `icon` (Widget), `onPressed` làm parameters
    - Nền trắng, viền xám, bo góc đầy đủ
    - Icon bên trái, text ở giữa
    - _Requirements: 5.3, 5.4_

- [x] 3. Xây dựng màn hình Onboarding
  - [x] 3.1 Tạo `OnboardingScreen` (lib/screens/onboarding_screen.dart)
    - Dùng `Scaffold` với `SafeArea` và `SingleChildScrollView`
    - Hiển thị `DiamondGrid` với 4 ảnh placeholder (có thể dùng assets hoặc NetworkImage)
    - Hiển thị tiêu đề "Your One-Stop Name Solution" (fontSize lớn, fontWeight bold)
    - Hiển thị mô tả "Simplify the process of finding the perfect and professional name."
    - Hiển thị `PageIndicator` với count=4, activeIndex=0
    - Hiển thị nút "Next" (`ElevatedButton`) màu primary, bo góc đầy đủ, full width
    - Khi nhấn "Next", điều hướng sang `LoginScreen` bằng `Navigator.push`
    - _Requirements: 1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 2.1, 2.2, 6.3, 6.4_

  - [ ]* 3.2 Viết widget test cho OnboardingScreen
    - Test render đúng tiêu đề, mô tả, nút "Next"
    - Test nhấn nút "Next" điều hướng sang LoginScreen (dùng NavigatorObserver mock)
    - _Requirements: 1.3, 1.4, 1.7, 2.1_

- [x] 4. Xây dựng màn hình Login
  - [x] 4.1 Tạo `LoginScreen` (lib/screens/login_screen.dart) - Phần 1: Logo và tiêu đề
    - Dùng `Scaffold` với `SafeArea` và `SingleChildScrollView`
    - Tạo logo: `Stack` với Container hình vuông bo góc, nền primary, chứa Text "MG" màu trắng
    - Thêm Icon sparkle màu cyan ở góc trên phải logo (dùng `Positioned`)
    - Hiển thị tiêu đề "Welcome Back!" (fontSize lớn, fontWeight bold)
    - Hiển thị phụ đề "Enter your login details" (fontSize nhỏ, màu xám)
    - _Requirements: 3.1, 3.2, 3.3, 3.4, 6.3, 6.4_

  - [x] 4.2 Tạo `LoginScreen` - Phần 2: Input fields
    - Thêm `TextField` "Enter Name" với icon người dùng (`Icons.person`)
    - Thêm `TextField` "Enter Email" với icon email (`Icons.email`)
    - Thêm `TextField` "Enter Password" với icon khóa (`Icons.lock`)
    - Thêm `IconButton` với icon mắt (`Icons.visibility` / `Icons.visibility_off`) bên phải password field
    - Dùng `StatefulWidget` với state `_obscurePassword` để toggle hiển thị/ẩn mật khẩu
    - Khi nhấn icon mắt, toggle `_obscurePassword` và rebuild
    - _Requirements: 4.1, 4.2, 4.3, 4.4, 4.5, 4.6_

  - [ ]* 4.3 Viết property test cho toggle password
    - **Property 1: Toggle mật khẩu là idempotent theo cặp**
    - **Validates: Requirements 4.5**

  - [x] 4.4 Tạo `LoginScreen` - Phần 3: Buttons và divider
    - Thêm nút "Login" (`ElevatedButton`) màu primary, bo góc đầy đủ, full width
    - Thêm `OrDivider` widget
    - Thêm `SocialLoginButton` cho Facebook (icon Facebook, label "Login with Facebook")
    - Thêm `SocialLoginButton` cho Google (icon Google, label "Login with Google")
    - Thêm `RichText` "Already have an account? Login" (chữ "Login" màu primary)
    - _Requirements: 5.1, 5.2, 5.3, 5.4, 5.5_

  - [ ]* 4.5 Viết widget test cho LoginScreen
    - Test render đúng logo, tiêu đề, phụ đề
    - Test render đủ 3 input fields
    - Test render đủ các nút (Login, Facebook, Google)
    - Test toggle password visibility khi nhấn icon mắt
    - _Requirements: 3.1, 3.3, 3.4, 4.1, 4.2, 4.3, 4.4, 4.5, 5.1, 5.3, 5.4, 5.5_

- [x] 5. Cấu hình main.dart và điều hướng
  - Cập nhật `lib/main.dart` để set `OnboardingScreen` làm home
  - Cấu hình `MaterialApp` với theme màu primary (#6C63FF)
  - Đảm bảo `debugShowCheckedModeBanner: false`
  - _Requirements: 6.1, 6.2_

- [x] 6. Checkpoint - Đảm bảo tất cả tests pass
  - Chạy `flutter test` để kiểm tra tất cả widget tests và property tests
  - Chạy `flutter run` để kiểm tra UI trên emulator/device
  - Hỏi người dùng nếu có thắc mắc hoặc cần điều chỉnh

## Ghi Chú

- Tasks đánh dấu `*` là optional (tests) và có thể bỏ qua để có MVP nhanh hơn
- Mỗi task tham chiếu đến requirements cụ thể để dễ truy vết
- Property tests validate các thuộc tính đúng đắn phổ quát
- Widget tests validate các ví dụ cụ thể và edge cases
- Checkpoint đảm bảo validation từng bước
