# Implementation Plan: Chatbot Main Screens

## Overview

Xây dựng các màn hình chính sau đăng nhập: MainScreen (shell + BottomNavigationBar), ChatboxScreen, ProfileScreen, ConversationScreen. Dùng Flutter StatefulWidget thuần, không có state management package. Dữ liệu in-memory.

## Tasks

- [ ] 1. Tạo data models
  - [ ] 1.1 Tạo `lib/models/chat_message.dart` với enum `MessageSender` và class `ChatMessage`
    - _Requirements: 4.1, 4.2, 3.6_
  - [ ]* 1.2 Viết unit test cho `ChatMessage` constructor và fields
    - _Requirements: 4.1, 4.2_
  - [ ] 1.3 Tạo `lib/models/conversation.dart` với class `Conversation`, getter `title` và `preview`
    - _Requirements: 9.3, 9.4_
  - [ ]* 1.4 Viết property test cho `Conversation.title` và `Conversation.preview`
    - **Property 8: Conversation card content**
    - **Validates: Requirements 9.3, 9.4**

- [ ] 2. Tạo MainScreen và BottomNavigationBar
  - [ ] 2.1 Tạo `lib/screens/main_screen.dart` với `IndexedStack` và `BottomNavigationBar` 4 tab (Home, Saved, Chatbot, Profile), `initialIndex: 2`
    - _Requirements: 6.1, 6.2, 6.3, 6.4, 6.5, 6.6_
  - [ ]* 2.2 Viết property test cho active tab indicator
    - **Property 6: Active tab indicator matches selected index**
    - **Validates: Requirements 6.2, 6.3, 6.4**

- [ ] 3. Tạo ChatboxScreen
  - [ ] 3.1 Tạo `lib/screens/chatbox_screen.dart` với AppBar, empty state (Robot_Mascot + welcome text + 6 Category_Chip)
    - _Requirements: 1.1, 1.2, 1.3, 2.1, 2.2_
  - [ ]* 3.2 Viết property test cho empty state visibility
    - **Property 1: Empty state visibility**
    - **Validates: Requirements 1.1, 1.2, 1.3, 4.4**
  - [ ] 3.3 Implement Category_Chip tap điền vào Input_Field
    - _Requirements: 1.4_
  - [ ]* 3.4 Viết property test cho category chip fills input
    - **Property 2: Category chip fills input**
    - **Validates: Requirements 1.4**
  - [ ] 3.5 Implement Input_Field với Typing_Popup (hiện/ẩn theo nội dung), mic icon, send button
    - _Requirements: 3.1, 3.2, 3.3, 3.4, 3.5_
  - [ ]* 3.6 Viết property test cho typing popup visibility
    - **Property 4: Typing popup visibility**
    - **Validates: Requirements 3.4, 3.5**
  - [ ] 3.7 Implement gửi tin nhắn: append User_Bubble, clear Input_Field, trigger bot response giả lập với `_isGenerating`
    - _Requirements: 3.6, 3.7, 4.1, 4.2, 4.3, 4.4, 4.5_
  - [ ]* 3.8 Viết property test cho send message appends and clears input
    - **Property 3: Send message appends and clears input**
    - **Validates: Requirements 3.6, 3.7**
  - [ ] 3.9 Implement Stop_Generating button và disable send khi `_isGenerating == true`
    - _Requirements: 5.1, 5.2, 5.3_
  - [ ]* 3.10 Viết property test cho generating state UI invariant
    - **Property 5: Generating state UI invariant**
    - **Validates: Requirements 5.1, 5.2, 5.3**
  - [ ] 3.11 Implement navigation từ AppBar icon sang ConversationScreen
    - _Requirements: 2.3_

- [ ] 4. Checkpoint – Đảm bảo ChatboxScreen và MainScreen hoạt động đúng
  - Ensure all tests pass, ask the user if questions arise.

- [ ] 5. Tạo ProfileScreen
  - [ ] 5.1 Tạo `lib/screens/profile_screen.dart` với avatar, tên, email hardcoded và 5 Menu_Item
    - _Requirements: 7.1, 7.2, 7.3, 7.4, 8.1, 8.2_
  - [ ] 5.2 Implement Logout: `Navigator.pushAndRemoveUntil` về `LoginScreen`
    - _Requirements: 8.3_

- [ ] 6. Tạo ConversationScreen
  - [ ] 6.1 Tạo `lib/screens/conversation_screen.dart` nhận `List<Conversation>`, hiển thị ListView các `_ConversationCard` sắp xếp mới nhất lên đầu
    - _Requirements: 9.1, 9.2, 9.3, 9.4, 9.5, 9.6, 9.7_
  - [ ]* 6.2 Viết property test cho conversation list ordering
    - **Property 7: Conversation list ordering**
    - **Validates: Requirements 9.2**

- [ ] 7. Cập nhật navigation và wiring
  - [ ] 7.1 Sửa `lib/screens/login_screen.dart`: `onPressed` navigate `pushReplacement` sang `MainScreen`
    - _Requirements: 6.1_
  - [ ] 7.2 Sửa `lib/main.dart`: đổi `home` từ `OnboardingScreen` sang `LoginScreen`

- [ ] 8. Final checkpoint – Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.

## Notes

- Tasks đánh dấu `*` là optional, có thể bỏ qua để MVP nhanh hơn
- Dữ liệu hoàn toàn in-memory, không có network call
- Property tests dùng `glados` (Dart-native PBT library)
