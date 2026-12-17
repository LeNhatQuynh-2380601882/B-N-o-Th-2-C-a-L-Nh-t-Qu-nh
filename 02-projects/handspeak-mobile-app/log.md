# Nhật ký dự án: HandSpeak (`handspeak-mobile-app`)

> Mới nhất ở trên cùng. Chỉ ghi thay đổi lớn.

- [2026-12-17 | antigravity | handspeak-mobile-app] đồng bộ: tạo hồ sơ dự án `handspeak-mobile-app` trong Bộ Não Thứ 2 (`overview.md`, `status.md`, `log.md`, `decisions.md`, `lessons.md`).
- [2026-12-16 | antigravity | handspeak-mobile-app] tính-năng: bổ sung trọn bộ tiêu chí chấm điểm môn học — quản lý state bằng `Provider` (`AppSettingsProvider`, `HistoryProvider`), Chế độ tối (`AppTheme.dark`), Đa ngôn ngữ Việt/Anh (`AppStrings`), giao diện Responsive cho tablet (`NavigationRail` + 2 cột), hoàn thiện đủ 6 màn hình (thêm `DictionaryScreen`, `SignDetailScreen`, `AuthCustomGestureScreen`), sửa lỗi scale `TextTheme` trên Flutter 3.50; đạt 18/18 test pass.
- [2026-12-14 | antigravity | handspeak-mobile-app] tính-năng: tải và đóng gói model `hand_landmarker.task` (~7.8 MB) vào `android/app/src/main/assets/`; mở rộng `seed_data.dart` lên 25 ký hiệu & 15 câu quiz; bổ sung chế độ trắc nghiệm `IMAGE_QUIZ` vào `QuizScreen`; xây dựng hoàn chỉnh `HistoryScreen` 2 tab; đạt 14/14 test pass.
- [2026-12-14 | antigravity | handspeak-mobile-app] kiến-trúc: nghiên cứu repo `LeNguyenAnhKhoa/KVSL`, lập kế hoạch và triển khai toàn bộ pipeline nhận diện 21 điểm khung xương bàn tay (Kotlin MediaPipe Native + `LandmarkNormalizer` + 9 khuôn cố định `DefaultGestureTemplates` + `TemplateScorer` chấm điểm 0–100% kèm gợi ý từng ngón + `HandSkeletonPainter` / `TemplateGuidePainter` / `LiveScoreOverlay`), tích hợp `QuizScreen` camera practice; đạt 12/12 test pass.
