# Design Document: Chatbot Main Screens

## Overview

Tính năng xây dựng các màn hình chính sau đăng nhập cho ứng dụng Flutter "chatbox_toan". Bao gồm một shell điều hướng (`MainScreen`) chứa Bottom Navigation Bar với 4 tab, cùng 3 màn hình nội dung: `ChatboxScreen` (chat AI), `ProfileScreen` (hồ sơ), và `ConversationScreen` (lịch sử hội thoại).

Đây là **static UI** — không tích hợp backend thật. Dữ liệu tin nhắn và hội thoại được quản lý hoàn toàn trong bộ nhớ (in-memory state) bằng `StatefulWidget` thuần, không dùng state management package.

Màu chủ đạo: `AppColors.primary = Color(0xFF6C63FF)` (tím/indigo), đã định nghĩa sẵn.

---

## Architecture

Ứng dụng dùng kiến trúc **Widget-centric** với Flutter `StatefulWidget`. Không có layer riêng cho business logic hay data — state được giữ trực tiếp trong `State` class của từng widget.

```mermaid
graph TD
    LoginScreen -->|pushReplacement| MainScreen
    MainScreen -->|tab index 0| HomePlaceholder
    MainScreen -->|tab index 1| SavedPlaceholder
    MainScreen -->|tab index 2| ChatboxScreen
    MainScreen -->|tab index 3| ProfileScreen
    ChatboxScreen -->|push| ConversationScreen
    ConversationScreen -->|pop| ChatboxScreen
    ProfileScreen -->|pushAndRemoveUntil| LoginScreen
```

### Navigation Strategy

- `LoginScreen → MainScreen`: dùng `Navigator.pushReplacement` để xóa LoginScreen khỏi stack.
- `MainScreen → ConversationScreen`: dùng `Navigator.push` (giữ MainScreen trong stack).
- `ProfileScreen → LoginScreen` (Logout): dùng `Navigator.pushAndRemoveUntil` để xóa toàn bộ stack.
- Các tab trong `MainScreen`: dùng `IndexedStack` để giữ state của từng tab khi chuyển tab.

---

## Components and Interfaces

### 1. `MainScreen` (`lib/screens/main_screen.dart`)

Shell widget chứa `BottomNavigationBar` và `IndexedStack`.

```dart
class MainScreen extends StatefulWidget {
  final int initialIndex; // mặc định 2 (Chatbot tab)
}
```

- Quản lý `_currentIndex` (int) bằng `setState`.
- Dùng `IndexedStack` để render 4 tab: `HomePlaceholder`, `SavedPlaceholder`, `ChatboxScreen`, `ProfileScreen`.
- `BottomNavigationBar` với 4 item: Home, Saved, Chatbot, Profile.
- Tab active màu `AppColors.primary`, inactive màu xám.

### 2. `ChatboxScreen` (`lib/screens/chatbox_screen.dart`)

Màn hình chat chính.

```dart
class ChatboxScreen extends StatefulWidget { }

// State fields:
List<ChatMessage> _messages       // danh sách tin nhắn
TextEditingController _controller // input field
bool _isGenerating                // trạng thái bot đang trả lời
bool _showTypingPopup             // hiển thị typing popup
```

**Sub-widgets (private hoặc tách file):**
- `_EmptyState`: Robot mascot + welcome text + category chips (hiển thị khi `_messages.isEmpty`).
- `_ChatBubble`: Render một tin nhắn (user hoặc bot).
- `_InputBar`: Input field + mic icon + send button + typing popup.
- `_StopGeneratingButton`: Nút "Stop generating..." (hiển thị khi `_isGenerating == true`).

### 3. `ProfileScreen` (`lib/screens/profile_screen.dart`)

Màn hình hồ sơ người dùng.

```dart
class ProfileScreen extends StatelessWidget { }
```

- Hiển thị avatar, tên, email (hardcoded placeholder).
- Danh sách 5 `_MenuItem`: Settings, Notifications, History, Support and Help, Logout.
- Logout gọi `Navigator.pushAndRemoveUntil` về `LoginScreen`.

### 4. `ConversationScreen` (`lib/screens/conversation_screen.dart`)

Danh sách lịch sử hội thoại.

```dart
class ConversationScreen extends StatelessWidget {
  final List<Conversation> conversations; // truyền từ ChatboxScreen
}
```

- Hiển thị `ListView` các `_ConversationCard`.
- AppBar với nút back.

---

## Data Models

Các model đơn giản, định nghĩa trong `lib/models/`:

```dart
// lib/models/chat_message.dart
enum MessageSender { user, bot }

class ChatMessage {
  final String text;
  final MessageSender sender;
  final DateTime timestamp;

  const ChatMessage({
    required this.text,
    required this.sender,
    required this.timestamp,
  });
}
```

```dart
// lib/models/conversation.dart
class Conversation {
  final String id;
  final List<ChatMessage> messages;
  final DateTime createdAt;

  const Conversation({
    required this.id,
    required this.messages,
    required this.createdAt,
  });

  // Tiêu đề = tin nhắn đầu tiên của user
  String get title => messages
      .firstWhere((m) => m.sender == MessageSender.user,
          orElse: () => messages.first)
      .text;

  // Preview = đoạn đầu tin nhắn bot đầu tiên
  String get preview {
    final bot = messages.firstWhere(
      (m) => m.sender == MessageSender.bot,
      orElse: () => messages.last,
    );
    return bot.text.length > 60 ? '${bot.text.substring(0, 60)}...' : bot.text;
  }
}
```

### Cấu trúc file sau khi hoàn thành

```
lib/
  constants/
    app_colors.dart          (đã có)
  models/
    chat_message.dart        (mới)
    conversation.dart        (mới)
  screens/
    login_screen.dart        (đã có)
    onboarding_screen.dart   (đã có)
    main_screen.dart         (mới)
    chatbox_screen.dart      (mới)
    profile_screen.dart      (mới)
    conversation_screen.dart (mới)
  widgets/
    diamond_grid.dart        (đã có)
    or_divider.dart          (đã có)
    page_indicator.dart      (đã có)
    social_login_button.dart (đã có)
  main.dart                  (cập nhật: home → LoginScreen)
```

---

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system — essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

### Property 1: Empty state visibility

*For any* `ChatboxScreen` state, the Robot_Mascot, welcome message, and all Category_Chips SHALL be visible if and only if the message list is empty; when the list is non-empty, all three SHALL be hidden.

**Validates: Requirements 1.1, 1.2, 1.3, 4.4**

---

### Property 2: Category chip fills input

*For any* Category_Chip label string, tapping that chip SHALL result in the Input_Field containing exactly that label's text.

**Validates: Requirements 1.4**

---

### Property 3: Send message appends and clears input

*For any* non-empty input string, pressing the send button SHALL (a) append exactly one `ChatMessage` with `sender == MessageSender.user` and `text == inputString` to the message list, and (b) leave the Input_Field empty afterward.

**Validates: Requirements 3.6, 3.7**

---

### Property 4: Typing popup visibility

*For any* string typed into the Input_Field, the Typing_Popup SHALL be visible if and only if the string is non-empty.

**Validates: Requirements 3.4, 3.5**

---

### Property 5: Generating state UI invariant

*For any* state where `_isGenerating == true`, the "Stop generating..." button SHALL be visible AND the send button SHALL be disabled; when `_isGenerating == false`, both conditions SHALL be reversed.

**Validates: Requirements 5.1, 5.2, 5.3**

---

### Property 6: Active tab indicator matches selected index

*For any* tab index (0–3) selected in `MainScreen`, the `BottomNavigationBar` SHALL highlight exactly that tab with `AppColors.primary` and all other tabs SHALL be unhighlighted.

**Validates: Requirements 6.2, 6.3, 6.4**

---

### Property 7: Conversation list ordering

*For any* list of `Conversation` objects with distinct `createdAt` values, `ConversationScreen` SHALL display them ordered by `createdAt` descending (newest first).

**Validates: Requirements 9.2**

---

### Property 8: Conversation card content

*For any* `Conversation` with at least one user message and one bot message, the rendered `_ConversationCard` SHALL display the first user message text as title and the first bot message excerpt as preview.

**Validates: Requirements 9.3, 9.4**

---

## Error Handling

Vì đây là static UI không có network call, các trường hợp lỗi chủ yếu là edge case của UI state:

| Tình huống | Xử lý |
|---|---|
| Nhấn send khi Input_Field rỗng | Không làm gì (nút send disabled hoặc guard check) |
| Nhấn send khi `_isGenerating == true` | Không làm gì (nút send disabled) |
| `ConversationScreen` nhận list rỗng | Hiển thị empty state với text "No conversations yet" |
| `Conversation.messages` rỗng | `title` và `preview` getter trả về chuỗi rỗng, không crash |

---

## Testing Strategy

### Dual Testing Approach

Dùng kết hợp **unit tests** và **property-based tests**:

- **Unit tests**: Kiểm tra các ví dụ cụ thể, edge case, và tích hợp navigation.
- **Property tests**: Kiểm tra các property phổ quát trên nhiều input ngẫu nhiên.

### Unit Tests (package:flutter_test)

Tập trung vào:
- Widget rendering: `ChatboxScreen` hiển thị empty state khi `_messages` rỗng.
- Navigation: Logout từ `ProfileScreen` xóa stack và về `LoginScreen`.
- Edge case: Gửi tin nhắn rỗng không thêm vào list.
- Integration: Nhấn Category_Chip điền đúng text vào Input_Field.

### Property-Based Tests (package:fast_check hoặc package:glados)

Thư viện đề xuất: **`glados`** (Dart-native PBT library).

Mỗi property test chạy tối thiểu **100 iterations**.

Mỗi test được tag theo format:
`// Feature: chatbot-main-screens, Property {N}: {property_text}`

**Mapping property → test:**

| Property | Test |
|---|---|
| Property 1 | `glados`: generate list of ChatMessage (kể cả empty list), assert mascot/chips/welcome visible iff list.isEmpty |
| Property 2 | `glados`: generate category label string, tap chip, assert controller.text == label |
| Property 3 | `glados`: generate non-empty string, send, assert messages.last.text == input AND controller.text.isEmpty |
| Property 4 | `glados`: generate string, assert popup visible iff string.isNotEmpty |
| Property 5 | `glados`: set isGenerating=true, assert stop button visible AND send disabled; tap stop, assert both reversed |
| Property 6 | `glados`: generate tab index 0-3, tap, assert selectedIndex == tapped AND only that tab highlighted |
| Property 7 | `glados`: generate list of Conversation with random createdAt, assert displayed order is sorted desc |
| Property 8 | `glados`: generate Conversation with user+bot messages, render card, assert title == first user msg AND preview == bot excerpt |
