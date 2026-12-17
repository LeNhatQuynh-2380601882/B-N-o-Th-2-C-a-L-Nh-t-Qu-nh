# Đề xuất: Bổ sung stack Flutter Mobile thực chiến (Provider, SQLite, MediaPipe Native, TTS)

- **Ngày / AI / Dự án:** [2026-12-17 | antigravity | handspeak-mobile-app]
- **Loại:** công-nghệ-mới
- **File đích đề xuất cập nhật:** `00-core/tech-stack.md`

## Nội dung đề xuất

- Trong mục **Frontend** (`00-core/tech-stack.md`), nâng trạng thái Flutter từ `🧪` lên `✅` và bổ sung:
  - `| Flutter (Provider, Dark Mode, Responsive Tablet) | ✅ | handspeak-mobile-app | 6 màn hình, NavigationBar/NavigationRail, 18 unit/widget test [2026-12-17 | antigravity | handspeak-mobile-app] |`
- Trong mục **Database & lưu trữ**, bổ sung:
  - `| SQLite (sqflite) | ✅ | handspeak-mobile-app | CSDL offline-first 8 bảng trên Android [2026-12-17 | antigravity | handspeak-mobile-app] |`
- Trong mục **AI / API & Công cụ phân tích**, bổ sung:
  - `| MediaPipe Tasks Vision (0.10.14, Android Kotlin + hand_landmarker.task) | ✅ | handspeak-mobile-app | Nhận diện 21 điểm khung xương bàn tay real-time on-device qua MethodChannel/EventChannel [2026-12-17 | antigravity | handspeak-mobile-app] |`
  - `| flutter_tts, audioplayers, vibration | ✅ | handspeak-mobile-app | Đọc tiếng Việt TTS & cảnh báo SOS [2026-12-17 | antigravity | handspeak-mobile-app] |`

## Bằng chứng / lý do

- Quỳnh đã triển khai thực tế toàn bộ stack trên trong đồ án cuối kỳ `handspeak-mobile-app` (pass 18/18 unit/widget test, 0 lỗi `flutter analyze`).

## Mức chắc chắn

- [x] Quỳnh nói trực tiếp (yêu cầu đồng bộ dự án `handspeak-mobile-app` vào Bộ Não Thứ 2)
- [ ] Suy ra từ hành động của Quỳnh (cần xác nhận)
