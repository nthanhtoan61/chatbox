# Tài Liệu Yêu Cầu

## Giới Thiệu

Tính năng xây dựng 3 màn hình chính sau khi đăng nhập cho ứng dụng Flutter "chatbox_toan":

1. **Chatbox_Screen (Home)** – Màn hình chat chính với AI chatbot, hỗ trợ gợi ý category, hiển thị bubble chat và trạng thái bot đang trả lời.
2. **Profile_Screen** – Màn hình hồ sơ người dùng với avatar, thông tin cá nhân và menu điều hướng.
3. **Conversation_Screen** – Danh sách lịch sử các cuộc hội thoại đã thực hiện.

Tất cả 3 màn hình chia sẻ Bottom_Navigation_Bar chung. Đây là UI tĩnh (static UI), không tích hợp backend thật.

---

## Bảng Thuật Ngữ

- **Chatbox_Screen**: Màn hình chat chính với AI chatbot, là tab "Chatbot" trong Bottom_Navigation_Bar.
- **Profile_Screen**: Màn hình hồ sơ người dùng, là tab "Profile" trong Bottom_Navigation_Bar.
- **Conversation_Screen**: Màn hình danh sách lịch sử hội thoại, truy cập từ icon conversation trên AppBar của Chatbox_Screen.
- **Bottom_Navigation_Bar**: Thanh điều hướng dưới cùng gồm 4 tab: Home, Saved, Chatbot, Profile.
- **Chat_Bubble**: Khung hiển thị một tin nhắn trong cuộc hội thoại.
- **User_Bubble**: Chat_Bubble của người dùng, nền màu Primary_Color (#6C63FF), text màu trắng.
- **Bot_Bubble**: Chat_Bubble của bot, nền màu trắng, có viền, kèm icon copy.
- **Category_Chip**: Thẻ gợi ý chủ đề tên (Business names, Human names, v.v.).
- **Input_Field**: Ô nhập liệu ở dưới cùng Chatbox_Screen.
- **Robot_Mascot**: Hình minh họa robot hiển thị khi chưa có tin nhắn.
- **Typing_Popup**: Popup gợi ý hiện ra khi người dùng đang nhập liệu.
- **Conversation_Card**: Card hiển thị một cuộc hội thoại trong Conversation_Screen.
- **Primary_Color**: Màu tím chủ đạo (#6C63FF).
- **Menu_Item**: Dòng danh sách trong Profile_Screen có icon, nhãn và mũi tên.

---

## Yêu Cầu

### Yêu Cầu 1: Chatbox Screen – Trạng Thái Rỗng (Empty State)

**User Story:** Là người dùng, tôi muốn thấy màn hình chat trực quan khi chưa có tin nhắn nào, để tôi biết mình có thể bắt đầu hội thoại với AI.

#### Tiêu Chí Chấp Nhận

1. WHILE danh sách tin nhắn rỗng, THE Chatbox_Screen SHALL hiển thị Robot_Mascot ở giữa màn hình.
2. WHILE danh sách tin nhắn rỗng, THE Chatbox_Screen SHALL hiển thị tin nhắn chào mừng "Hi, you can ask me anything about names" từ bot bên dưới Robot_Mascot.
3. WHILE danh sách tin nhắn rỗng, THE Chatbox_Screen SHALL hiển thị 6 Category_Chip gợi ý: "Business names", "Human names", "Games names", "Pet names", "Dish names", "Character names".
4. WHEN người dùng nhấn vào một Category_Chip, THE Chatbox_Screen SHALL điền nội dung của Category_Chip đó vào Input_Field.

---

### Yêu Cầu 2: Chatbox Screen – AppBar và Điều Hướng

**User Story:** Là người dùng, tôi muốn truy cập lịch sử hội thoại từ màn hình chat, để tôi có thể xem lại các cuộc trò chuyện trước.

#### Tiêu Chí Chấp Nhận

1. THE Chatbox_Screen SHALL hiển thị AppBar với tiêu đề "Chatbot AI".
2. THE Chatbox_Screen SHALL hiển thị icon conversation ở góc phải AppBar.
3. WHEN người dùng nhấn icon conversation trên AppBar, THE App SHALL điều hướng sang Conversation_Screen.

---

### Yêu Cầu 3: Chatbox Screen – Nhập Liệu và Gửi Tin Nhắn

**User Story:** Là người dùng, tôi muốn nhập và gửi câu hỏi cho AI chatbot, để tôi nhận được gợi ý tên phù hợp.

#### Tiêu Chí Chấp Nhận

1. THE Chatbox_Screen SHALL hiển thị Input_Field ở dưới cùng với placeholder "Generate a name of ....".
2. THE Input_Field SHALL hiển thị icon microphone ở bên phải.
3. THE Input_Field SHALL hiển thị nút send hình tròn màu Primary_Color ở bên phải icon microphone.
4. WHEN người dùng nhập ít nhất 1 ký tự vào Input_Field, THE Chatbox_Screen SHALL hiển thị Typing_Popup với nội dung "You can ask me everything about names" và icon microphone lớn.
5. WHEN người dùng xóa toàn bộ nội dung Input_Field, THE Chatbox_Screen SHALL ẩn Typing_Popup.
6. WHEN người dùng nhấn nút send với Input_Field không rỗng, THE Chatbox_Screen SHALL thêm tin nhắn của người dùng vào danh sách dưới dạng User_Bubble.
7. WHEN người dùng nhấn nút send với Input_Field không rỗng, THE Chatbox_Screen SHALL xóa nội dung Input_Field sau khi gửi.

---

### Yêu Cầu 4: Chatbox Screen – Hiển Thị Tin Nhắn

**User Story:** Là người dùng, tôi muốn thấy rõ sự phân biệt giữa tin nhắn của mình và tin nhắn của bot, để tôi dễ theo dõi cuộc hội thoại.

#### Tiêu Chí Chấp Nhận

1. THE User_Bubble SHALL hiển thị với nền màu Primary_Color (#6C63FF) và text màu trắng, căn phải màn hình.
2. THE Bot_Bubble SHALL hiển thị với nền màu trắng, có viền xám nhạt, căn trái màn hình.
3. THE Bot_Bubble SHALL hiển thị icon copy ở góc dưới phải của bubble.
4. WHEN danh sách tin nhắn có ít nhất 1 tin nhắn, THE Chatbox_Screen SHALL ẩn Robot_Mascot và Category_Chip.
5. THE Chatbox_Screen SHALL cho phép cuộn (scroll) danh sách tin nhắn khi nội dung vượt quá chiều cao màn hình.

---

### Yêu Cầu 5: Chatbox Screen – Trạng Thái Bot Đang Trả Lời

**User Story:** Là người dùng, tôi muốn biết khi nào bot đang xử lý và có thể dừng lại nếu cần, để tôi kiểm soát được cuộc hội thoại.

#### Tiêu Chí Chấp Nhận

1. WHILE bot đang tạo phản hồi, THE Chatbox_Screen SHALL hiển thị nút "Stop generating..." ở phía trên Input_Field.
2. WHEN người dùng nhấn nút "Stop generating...", THE Chatbox_Screen SHALL dừng hiển thị trạng thái bot đang trả lời.
3. WHILE bot đang tạo phản hồi, THE Chatbox_Screen SHALL vô hiệu hóa (disable) nút send.

---

### Yêu Cầu 6: Bottom Navigation Bar

**User Story:** Là người dùng, tôi muốn điều hướng nhanh giữa các màn hình chính, để tôi truy cập các tính năng của ứng dụng một cách thuận tiện.

#### Tiêu Chí Chấp Nhận

1. THE Bottom_Navigation_Bar SHALL hiển thị 4 tab theo thứ tự: Home, Saved, Chatbot, Profile.
2. THE Bottom_Navigation_Bar SHALL hiển thị tab đang active với màu Primary_Color, các tab còn lại màu xám.
3. WHEN người dùng đang ở Chatbox_Screen, THE Bottom_Navigation_Bar SHALL hiển thị tab "Chatbot" ở trạng thái active.
4. WHEN người dùng đang ở Profile_Screen, THE Bottom_Navigation_Bar SHALL hiển thị tab "Profile" ở trạng thái active.
5. WHEN người dùng nhấn tab "Profile" trên Bottom_Navigation_Bar, THE App SHALL điều hướng sang Profile_Screen.
6. WHEN người dùng nhấn tab "Chatbot" trên Bottom_Navigation_Bar, THE App SHALL điều hướng sang Chatbox_Screen.

---

### Yêu Cầu 7: Profile Screen – Thông Tin Người Dùng

**User Story:** Là người dùng, tôi muốn xem thông tin hồ sơ cá nhân của mình, để tôi biết tài khoản nào đang được sử dụng.

#### Tiêu Chí Chấp Nhận

1. THE Profile_Screen SHALL hiển thị AppBar với nút back ở góc trái và tiêu đề "Profile".
2. THE Profile_Screen SHALL hiển thị avatar hình tròn ở giữa phía trên màn hình.
3. THE Profile_Screen SHALL hiển thị tên người dùng bên dưới avatar.
4. THE Profile_Screen SHALL hiển thị địa chỉ email bên dưới tên người dùng.

---

### Yêu Cầu 8: Profile Screen – Menu Điều Hướng

**User Story:** Là người dùng, tôi muốn truy cập các tùy chọn cài đặt và hỗ trợ từ màn hình hồ sơ, để tôi quản lý tài khoản và ứng dụng dễ dàng.

#### Tiêu Chí Chấp Nhận

1. THE Profile_Screen SHALL hiển thị 5 Menu_Item theo thứ tự: Settings, Notifications, History, Support and Help, Logout.
2. THE Menu_Item SHALL hiển thị icon đặc trưng ở bên trái, nhãn văn bản ở giữa và mũi tên (chevron right) ở bên phải.
3. WHEN người dùng nhấn Menu_Item "Logout", THE App SHALL điều hướng về Login_Screen và xóa navigation stack.

---

### Yêu Cầu 9: Conversation Screen – Danh Sách Hội Thoại

**User Story:** Là người dùng, tôi muốn xem lại danh sách các cuộc hội thoại đã thực hiện, để tôi tìm lại thông tin từ các lần chat trước.

#### Tiêu Chí Chấp Nhận

1. THE Conversation_Screen SHALL hiển thị AppBar với nút back ở góc trái và tiêu đề "Conversation".
2. THE Conversation_Screen SHALL hiển thị danh sách các Conversation_Card theo thứ tự thời gian mới nhất lên đầu.
3. THE Conversation_Card SHALL hiển thị tiêu đề là tin nhắn đầu tiên của người dùng trong cuộc hội thoại đó.
4. THE Conversation_Card SHALL hiển thị preview là đoạn đầu của tin nhắn bot trong cuộc hội thoại đó.
5. THE Conversation_Card SHALL hiển thị icon 3 chấm (more options) ở góc phải.
6. THE Conversation_Screen SHALL cho phép cuộn (scroll) danh sách khi số lượng Conversation_Card vượt quá chiều cao màn hình.
7. WHEN người dùng nhấn nút back trên AppBar của Conversation_Screen, THE App SHALL quay lại Chatbox_Screen.
