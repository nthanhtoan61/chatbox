# Tài Liệu Yêu Cầu

## Giới Thiệu

Dự án Flutter "chatbox_toan" cần xây dựng 2 màn hình giao diện người dùng (UI only):
1. **Màn hình Onboarding** – giới thiệu ứng dụng với bố cục hình thoi và nút điều hướng.
2. **Màn hình Sign Up / Login** – cho phép người dùng nhập thông tin đăng nhập hoặc sử dụng đăng nhập qua mạng xã hội.

Không có tích hợp backend, API hay xác thực thật. Toàn bộ là giao diện tĩnh (static UI).

---

## Bảng Thuật Ngữ

- **Onboarding_Screen**: Màn hình giới thiệu ứng dụng hiển thị khi người dùng mở app lần đầu.
- **Login_Screen**: Màn hình đăng nhập / đăng ký tài khoản.
- **Diamond_Grid**: Bố cục 4 ảnh xếp theo hình thoi (hình thoi/diamond layout).
- **Page_Indicator**: Dãy chấm tròn nhỏ chỉ vị trí trang hiện tại.
- **Primary_Color**: Màu tím chủ đạo (#6C63FF).
- **Input_Field**: Ô nhập liệu có icon và placeholder text.
- **Social_Login_Button**: Nút đăng nhập qua mạng xã hội (Facebook, Google).

---

## Yêu Cầu

### Yêu Cầu 1: Màn Hình Onboarding – Bố Cục Hình Thoi

**User Story:** Là người dùng mới, tôi muốn thấy màn hình giới thiệu ứng dụng với hình ảnh bắt mắt, để tôi có ấn tượng tốt về ứng dụng ngay từ đầu.

#### Tiêu Chí Chấp Nhận

1. THE Onboarding_Screen SHALL hiển thị 4 ảnh được xếp theo bố cục hình thoi (Diamond_Grid) ở giữa màn hình.
2. THE Diamond_Grid SHALL bố trí 4 ảnh theo dạng: 1 ảnh trên cùng, 2 ảnh ở giữa (trái và phải), 1 ảnh dưới cùng, tạo thành hình thoi.
3. THE Onboarding_Screen SHALL hiển thị tiêu đề lớn "Your One-Stop Name Solution" phía dưới Diamond_Grid.
4. THE Onboarding_Screen SHALL hiển thị mô tả "Simplify the process of finding the perfect and professional name." bên dưới tiêu đề.
5. THE Onboarding_Screen SHALL hiển thị Page_Indicator gồm nhiều chấm tròn ở phía dưới mô tả.
6. THE Page_Indicator SHALL hiển thị chấm đầu tiên với màu Primary_Color (#6C63FF) và các chấm còn lại màu xám (#CCCCCC).
7. THE Onboarding_Screen SHALL hiển thị nút "Next" với nền màu Primary_Color, bo góc đầy đủ (fully rounded), ở phía dưới cùng màn hình.

---

### Yêu Cầu 2: Màn Hình Onboarding – Điều Hướng

**User Story:** Là người dùng, tôi muốn nhấn nút "Next" để chuyển sang màn hình tiếp theo, để tôi có thể tiến hành đăng nhập hoặc đăng ký.

#### Tiêu Chí Chấp Nhận

1. WHEN người dùng nhấn nút "Next" trên Onboarding_Screen, THE App SHALL điều hướng sang Login_Screen.
2. THE Onboarding_Screen SHALL hiển thị nút "Next" luôn hiển thị và có thể nhấn được (tappable).

---

### Yêu Cầu 3: Màn Hình Login – Logo và Tiêu Đề

**User Story:** Là người dùng, tôi muốn thấy logo và tiêu đề rõ ràng trên màn hình đăng nhập, để tôi nhận biết được ứng dụng và biết mình đang ở đâu.

#### Tiêu Chí Chấp Nhận

1. THE Login_Screen SHALL hiển thị logo hình vuông bo góc với nền màu Primary_Color chứa chữ "MG" màu trắng.
2. THE Login_Screen SHALL hiển thị icon ngôi sao sparkle màu cyan (#00BCD4 hoặc tương tự) ở góc trên phải của logo.
3. THE Login_Screen SHALL hiển thị tiêu đề "Welcome Back!" bên dưới logo.
4. THE Login_Screen SHALL hiển thị phụ đề "Enter your login details" bên dưới tiêu đề.

---

### Yêu Cầu 4: Màn Hình Login – Các Ô Nhập Liệu

**User Story:** Là người dùng, tôi muốn thấy các ô nhập liệu rõ ràng với icon gợi ý, để tôi biết cần nhập thông tin gì vào từng ô.

#### Tiêu Chí Chấp Nhận

1. THE Login_Screen SHALL hiển thị Input_Field đầu tiên với placeholder "Enter Name" và icon người dùng (person icon) ở bên trái.
2. THE Login_Screen SHALL hiển thị Input_Field thứ hai với placeholder "Enter Email" và icon email/phong bì (envelope icon) ở bên trái.
3. THE Login_Screen SHALL hiển thị Input_Field thứ ba với placeholder "Enter Password" và icon khóa (lock icon) ở bên trái.
4. THE Login_Screen SHALL hiển thị icon mắt (eye icon) ở bên phải của Input_Field mật khẩu để toggle hiển thị/ẩn mật khẩu.
5. WHEN người dùng nhấn icon mắt trên Input_Field mật khẩu, THE Login_Screen SHALL chuyển đổi trạng thái hiển thị/ẩn ký tự mật khẩu.
6. THE Input_Field SHALL có viền bo góc nhẹ và hiển thị đầy đủ trên màn hình.

---

### Yêu Cầu 5: Màn Hình Login – Nút Đăng Nhập và Phân Cách

**User Story:** Là người dùng, tôi muốn thấy nút đăng nhập nổi bật và phân cách rõ ràng giữa các phương thức đăng nhập, để tôi dễ dàng chọn cách đăng nhập phù hợp.

#### Tiêu Chí Chấp Nhận

1. THE Login_Screen SHALL hiển thị nút "Login" với nền màu Primary_Color, bo góc đầy đủ (fully rounded), chiều rộng đầy đủ (full width).
2. THE Login_Screen SHALL hiển thị divider với chữ "Or" ở giữa, hai bên là đường kẻ ngang, bên dưới nút "Login".
3. THE Login_Screen SHALL hiển thị nút "Login with Facebook" với icon Facebook màu xanh (#1877F2), viền xám, nền trắng, bên dưới divider.
4. THE Login_Screen SHALL hiển thị nút "Login with Google" với icon Google, viền xám, nền trắng, bên dưới nút Facebook.
5. THE Login_Screen SHALL hiển thị dòng chữ "Already have an account? Login" ở dưới cùng, trong đó chữ "Login" có màu Primary_Color.

---

### Yêu Cầu 6: Giao Diện Tổng Thể và Màu Sắc

**User Story:** Là người dùng, tôi muốn giao diện ứng dụng nhất quán về màu sắc và phong cách, để trải nghiệm thị giác được liền mạch và chuyên nghiệp.

#### Tiêu Chí Chấp Nhận

1. THE App SHALL sử dụng màu Primary_Color (#6C63FF) nhất quán cho tất cả các thành phần chính (nút, chấm active, text link, logo).
2. THE App SHALL sử dụng font mặc định của Flutter cho toàn bộ văn bản.
3. THE App SHALL có nền màu trắng (#FFFFFF) cho cả hai màn hình.
4. WHERE ứng dụng chạy trên thiết bị có màn hình nhỏ, THE App SHALL đảm bảo toàn bộ nội dung có thể cuộn (scrollable) để không bị cắt xén.
