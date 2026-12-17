# Trạng thái hiện tại: HandSpeak (`handspeak-mobile-app`)

> File này luôn phản ánh tình trạng **mới nhất**. AI ghi đè khi cập nhật, và thêm dòng vào `log.md`.
> Cập nhật lần cuối: [2026-12-17 | antigravity]

## Đang làm

- Chuẩn bị kiểm thử thực tế trên thiết bị Android thật và xuất file APK nộp đồ án cuối kỳ. `[2026-12-17 | antigravity | handspeak-mobile-app]`

## Đã xong gần đây

- Khởi tạo hoàn chỉnh project Android Flutter (`com.nhom5.handspeak_mobile_app`, `minSdk 24`, quyền `CAMERA`/`VIBRATE`). `[2026-12-14 | antigravity | handspeak-mobile-app]`
- Xây dựng bộ toán học 21 điểm khung xương (`LandmarkNormalizer`, nội suy 60 frame kế thừa KVSL), 9 khuôn cố định (`DefaultGestureTemplates`), bộ chấm điểm 0–100% kèm gợi ý tiếng Việt từng ngón (`TemplateScorer`) và bộ lọc ổn định khung hình (`GestureClassifier`). `[2026-12-14 | antigravity | handspeak-mobile-app]`
- Viết cầu nối Native Kotlin MediaPipe (`HandLandmarkerChannel.kt`) và tải sẵn model `hand_landmarker.task` (~7.8 MB) vào `android/app/src/main/assets/`. `[2026-12-14 | antigravity | handspeak-mobile-app]`
- Mở rộng `seed_data.dart` lên 25 ký hiệu (4 chủ đề), 50 bước hướng dẫn, 15 câu quiz (10 `IMAGE_QUIZ` + 5 `CAMERA_PRACTICE`). `[2026-12-14 | antigravity | handspeak-mobile-app]`
- Hoàn thiện đủ 6 màn hình + bổ sung trọn bộ tiêu chí chấm điểm: `Provider` (`AppSettingsProvider`, `HistoryProvider`), xử lý lỗi/loading, Đa ngôn ngữ Việt/Anh, Chế độ tối (`AppTheme.dark`), Responsive Tablet (`NavigationRail` + bố cục 2 cột). `[2026-12-16 | antigravity | handspeak-mobile-app]`
- Kiểm thử: `flutter analyze --no-fatal-infos` đạt **0 lỗi, 0 cảnh báo**; `flutter test` đạt **18/18 test pass**. `[2026-12-16 | antigravity | handspeak-mobile-app]`

## Việc tiếp theo

1. Chạy `flutter build apk --debug` / `flutter run` trên điện thoại Android thật để kiểm tra luồng MediaPipe camera và giọng đọc `vi-VN` TTS. `[2026-12-17 | antigravity | handspeak-mobile-app]`
2. Bổ sung file âm thanh còi báo động vào `assets/sounds/` cho `EmergencyService` và ảnh minh họa PNG (nếu muốn thay khung xương 2D) vào `assets/images/`. `[2026-12-17 | antigravity | handspeak-mobile-app]`
3. Khởi tạo Git repo nhóm, đẩy mã nguồn lên GitHub theo quy trình `CONTRIBUTING.md`, xuất `app-release.apk`, quay video demo và hoàn thiện báo cáo trước 01/01/2027. `[2026-12-17 | antigravity | handspeak-mobile-app]`

## Đang bị kẹt / cần Quỳnh quyết

- Chưa có link GitHub repo chính thức cho `handspeak-mobile-app` (hiện đang ở local chưa `git init`). `[2026-12-17 | antigravity | handspeak-mobile-app]`

## Lưu ý cho AI vào làm tiếp

- Khi chạy `flutter test` trên máy Windows của Quỳnh, cần set `$env:NO_PROXY = "127.0.0.1,localhost"` và `$env:no_proxy = "127.0.0.1,localhost"` để tránh lỗi WebSocket 403. `[2026-12-17 | antigravity | handspeak-mobile-app]`
- Khi cài thêm package trong môi trường bị chặn TLS tới `pub.dev`, ưu tiên `flutter pub get --offline` với các gói đã có sẵn trong pub cache. `[2026-12-17 | antigravity | handspeak-mobile-app]`
- Không sửa `MaNhanDienAI.all` (5 mã cốt lõi) để giữ tương thích ngược; 4 mã KVSL mở rộng nằm ở `MaNhanDienAI.extended` và `MaNhanDienAI.allWithExtended`. `[2026-12-17 | antigravity | handspeak-mobile-app]`
