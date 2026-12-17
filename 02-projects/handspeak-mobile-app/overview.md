# Tổng quan dự án: HandSpeak (`handspeak-mobile-app`)

## Thông tin chung

- **Tên dự án:** `handspeak-mobile-app` (HandSpeak — Ứng dụng hỗ trợ giao tiếp bằng cử chỉ tay) `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Mô tả 1 câu:** Ứng dụng di động Flutter (offline-first) nhận diện 21 điểm khung xương bàn tay trực tiếp qua camera để chuyển cử chỉ thành giọng nói tiếng Việt (TTS), kích hoạt cảnh báo SOS, tra cứu từ điển ký hiệu và chấm điểm luyện tập theo khuôn cố định. `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Mục tiêu:** Đồ án cuối kỳ môn Lập trình trên thiết bị di động (nhóm 5 thành viên, hạn nộp trước 01/01/2027), đạt trọn vẹn các tiêu chí bắt buộc (6 màn hình, Provider, xử lý lỗi/loading) và điểm cộng (Đa ngôn ngữ Việt/Anh, Dark Mode, Responsive Tablet, 18 unit/widget test). `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Người dùng đích:** Người khiếm thính, người khuyết tật vận động, người chăm sóc và người học ký hiệu giao tiếp cơ bản. `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Ngày bắt đầu:** 2026-12-10 `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Trạng thái:** 🟢 đang làm `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Link repo:** Chưa khởi tạo Git remote (local: `d:\LapTrinhDiDong\handspeak-mobile-app\handspeak-mobile-app`) `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Link demo / production:** Chưa xuất APK chính thức `[2026-12-17 | antigravity | handspeak-mobile-app]`

## Phạm vi

- **Có làm:**
  - 6 màn hình hoàn chỉnh: Giao tiếp (`CommunicationScreen`), Từ điển (`DictionaryScreen`), Chi tiết ký hiệu (`SignDetailScreen`), Luyện tập (`QuizScreen`: trắc nghiệm `IMAGE_QUIZ` + thực hành camera theo khuôn `CAMERA_PRACTICE`), Lịch sử (`HistoryScreen`: Giao tiếp lọc SOS + Luyện tập), Tài khoản & Cài đặt (`AuthCustomGestureScreen`). `[2026-12-17 | antigravity | handspeak-mobile-app]`
  - Nhận diện 21 điểm khung xương bàn tay trực tiếp trên Android (MediaPipe Vision `tasks-vision:0.10.14` + model `hand_landmarker.task` qua `MethodChannel`/`EventChannel`), chuẩn hóa bất biến vị trí/tỉ lệ/tay trái-phải và chấm điểm 0–100% theo 9 khuôn cố định (5 cơ bản + 4 mở rộng tham khảo dự án KVSL của giảng viên). `[2026-12-17 | antigravity | handspeak-mobile-app]`
  - Cơ sở dữ liệu SQLite (`handspeak.db`) gồm 8 bảng, dữ liệu mẫu 25 ký hiệu + 50 bước hướng dẫn + 15 câu hỏi quiz. `[2026-12-17 | antigravity | handspeak-mobile-app]`
  - Quản lý state bằng `Provider`, đa ngôn ngữ Việt/Anh (`AppStrings`), chế độ tối (`AppTheme.dark`), giao diện responsive cho tablet (`NavigationRail` + bố cục 2 cột). `[2026-12-17 | antigravity | handspeak-mobile-app]`
- **Không làm (để tránh lan man):**
  - Không bắt buộc chạy server Python/FastAPI cho cử chỉ tĩnh; giữ mô hình offline-first hoàn toàn trên thiết bị Android. `[2026-12-17 | antigravity | handspeak-mobile-app]`
  - Không triển khai vai trò quản trị `ADMIN` ngoài phạm vi đồ án. `[2026-12-17 | antigravity | handspeak-mobile-app]`

## Công nghệ dùng trong dự án

| Công nghệ | Vai trò | Lý do chọn |
|---|---|---|
| Flutter `3.50.1` / Dart `3.14.0` | Framework & ngôn ngữ mobile | Chuẩn môn học, hỗ trợ Android & responsive tablet `[2026-12-17 | antigravity | handspeak-mobile-app]` |
| `provider` (`^6.1.5+1`) | Quản lý state (`AppSettingsProvider`, `HistoryProvider`) | Đáp ứng tiêu chí bắt buộc, gọn nhẹ, dễ mở rộng `[2026-12-17 | antigravity | handspeak-mobile-app]` |
| `sqflite` (`^2.4.6`) | Cơ sở dữ liệu SQLite local (8 bảng) | Lưu offline 100%, không phụ thuộc mạng `[2026-12-17 | antigravity | handspeak-mobile-app]` |
| MediaPipe Tasks Vision (`0.10.14`, Kotlin Native + `hand_landmarker.task`) | Trích xuất 21 điểm khung xương bàn tay real-time | Không lệ thuộc plugin bên thứ ba trên `pub.dev`, chạy mượt trực tiếp trên Android `minSdk 24` `[2026-12-17 | antigravity | handspeak-mobile-app]` |
| `camera`, `permission_handler` | Luồng camera trước/sau & xin quyền | Hiển thị camera trực tiếp kèm overlay khung xương/khuôn `[2026-12-17 | antigravity | handspeak-mobile-app]` |
| `flutter_tts`, `audioplayers`, `vibration` | Đọc giọng tiếng Việt & báo động SOS | Hỗ trợ giao tiếp tức thì và cảnh báo khẩn cấp `[2026-12-17 | antigravity | handspeak-mobile-app]` |

## Cấu trúc thư mục dự án

```
handspeak-mobile-app/
├── android/app/src/main/
│   ├── assets/hand_landmarker.task
│   └── kotlin/com/nhom5/handspeak_mobile_app/
│       ├── HandLandmarkerChannel.kt
│       └── MainActivity.kt
├── lib/
│   ├── core/ (database/, l10n/, models/, providers/, session/, theme/, widgets/)
│   ├── features/
│   │   ├── auth_custom_gesture/ (auth_custom_gesture_screen.dart)
│   │   ├── dictionary/ (dictionary_screen.dart, sign_detail_screen.dart)
│   │   ├── hand_tracking/ (data/, models/, services/, widgets/, hand_camera_view.dart)
│   │   ├── quiz_history/ (quiz_screen.dart, history_screen.dart)
│   │   └── tts_emergency/ (communication_screen.dart, gesture_communication_service.dart, tts_service.dart, emergency_service.dart)
│   └── main.dart
└── test/ (core_models_test.dart, hand_tracking_scoring_test.dart, widget_test.dart, app_features_test.dart)
```

## Biến môi trường (chỉ tên, không giá trị)

| Tên biến | Dùng cho |
|---|---|
| *(Không dùng biến môi trường bí mật — ứng dụng chạy offline 100%)* | |

## Quy tắc riêng của dự án

- Giữ nguyên chữ ký widget `HandCameraView(onGestureDetected: (String maNhanDienAI) {...})` để dùng chung cho Giao tiếp và Luyện tập. `[2026-12-17 | antigravity | handspeak-mobile-app]`
- Giữ tên bảng/cột SQLite khớp đặc tả nhóm (`NGUOI_DUNG`, `CHU_DE`, `KY_HIEU`, `BUOC_THUC_HIEN`, `CAU_HINH_CU_CHI`, `LICH_SU_GIAO_TIEP`, `CAU_HOI_QUIZ`, `KET_QUA_LUYEN_TAP`). `[2026-12-17 | antigravity | handspeak-mobile-app]`
- Tham khảo ý tưởng từ repo giảng viên `LeNguyenAnhKhoa/KVSL` (21 điểm khung xương, nội suy 60 frame, chủ đề chữ cái/giao tiếp) nhưng cải tiến thành chấm điểm khuôn cố định on-device. `[2026-12-17 | antigravity | handspeak-mobile-app]`

## AI tham gia dự án

| AI | Vai trò trong dự án |
|---|---|
| `antigravity` | Phân tích repo KVSL, thiết kế & code toàn bộ pipeline 21 điểm khung xương + cầu nối MediaPipe Kotlin + chấm điểm theo khuôn cố định, đóng gói `hand_landmarker.task`, mở rộng 25 ký hiệu/15 câu quiz, hoàn thiện 6 màn hình, Provider, Dark Mode, Việt/Anh, Responsive tablet và 18 bài test `[2026-12-17 | antigravity | handspeak-mobile-app]` |
