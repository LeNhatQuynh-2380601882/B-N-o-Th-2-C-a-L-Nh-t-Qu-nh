# Quyết định kiến trúc: HandSpeak (`handspeak-mobile-app`)

## [2026-12-14 | antigravity | handspeak-mobile-app] Chấm điểm theo khuôn cố định on-device thay vì chạy server Python KVSL
- **Bối cảnh:** Repo tham khảo `LeNguyenAnhKhoa/KVSL` dùng MediaPipe Holistic JS gửi chuỗi 60 frame lên server Python FastAPI (`STGCN`/`LSTM+GRU`) và không chứa sẵn file trọng số `.pth` trong repo.
- **Quyết định:** Chỉ kế thừa nguyên lý 21 điểm khung xương, chuẩn hóa tọa độ & nội suy 60 frame từ KVSL; triển khai chấm điểm 0–100% theo 9 khuôn cố định trực tiếp trên thiết bị bằng Dart (`TemplateScorer`) kèm gợi ý sửa từng ngón tiếng Việt.
- **Lý do:** Giữ ứng dụng chạy offline 100% theo kiến trúc SQLite của HandSpeak, độ trễ thấp, không cần triển khai backend server.

## [2026-12-14 | antigravity | handspeak-mobile-app] Tự viết cầu nối MediaPipe Kotlin Native thay vì dùng plugin bên thứ ba
- **Bối cảnh:** Môi trường mạng trên máy bị chặn TLS khi tải gói mới từ `pub.dev`, đồng thời các plugin hand landmark bên thứ ba trên `pub.dev` ít người bảo trì.
- **Quyết định:** Khai báo trực tiếp `com.google.mediapipe:tasks-vision:0.10.14` trong `android/app/build.gradle.kts`, viết `HandLandmarkerChannel.kt` (`MethodChannel` + `EventChannel`) và đóng gói model chính thức `hand_landmarker.task` vào `android/app/src/main/assets/`, kèm fallback mô phỏng 21 điểm an toàn khi chạy test/emulator.
- **Lý do:** Ổn định, dùng SDK chính chủ Google, không phụ thuộc plugin cộng đồng.

## [2026-12-16 | antigravity | handspeak-mobile-app] Dùng `Provider` + `AppStrings` offline cho Đa ngôn ngữ, Dark Mode và Responsive Tablet
- **Bối cảnh:** Bảng tiêu chí chấm điểm yêu cầu quản lý state (`Provider`/`Riverpod`/`Bloc`), xử lý lỗi/loading, và cộng điểm cho Đa ngôn ngữ (Việt/Anh), Dark Mode, Responsive Tablet, Unit/Widget test.
- **Quyết định:** Dùng `MultiProvider` (`AppSettingsProvider`, `HistoryProvider`), bộ chuỗi `AppStrings` gọn nhẹ không cần gen code `intl`, `AppTheme.dark`, và chuyển `NavigationBar` ↔ `NavigationRail` tại breakpoint `600dp`.
- **Lý do:** Không phát sinh dependency mới, đổi ngôn ngữ & giao diện tức thì không cần khởi động lại app, dễ kiểm thử bằng widget test.
