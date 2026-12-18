# Trạng thái hiện tại: giua-ky-ai-tools

> File này luôn phản ánh tình trạng **mới nhất**. AI ghi đè khi cập nhật, và thêm dòng vào `log.md`.
> Cập nhật lần cuối: [2026-12-17 | antigravity]

## Đang làm

- Hoàn tất đồng bộ hồ sơ dự án `giua-ky-ai-tools` lên Não Thứ 2 (`nao-thu-2`). `[2026-12-17 | antigravity | giua-ky-ai-tools]`

## Đã xong gần đây

- Hoàn thiện toàn bộ module **Dart OpenAI** (`lib/features/openai/`: `openai_service.dart`, `openai_screen.dart`, `chat_tab.dart`, `image_tab.dart`, `api_settings_sheet.dart`) và đẩy nhánh `feature/openai` lên GitHub. `[2026-12-02 | antigravity | giua-ky-ai-tools]`
- Viết và chạy pass 6/6 kiểm thử (`test/openai_test.dart`, `test/widget_test.dart`), `flutter analyze` 0 lỗi. `[2026-12-02 | antigravity | giua-ky-ai-tools]`
- Kéo code mới từ `origin/main` (Google ML Kit & Speech to Text/TTS) merge vào `feature/openai`, bổ sung các package ML Kit còn thiếu trong `pubspec.yaml`. `[2026-12-05 | antigravity | giua-ky-ai-tools]`
- Xử lý triệt để lỗi build Android: chuyển thư mục sang không dấu `D:\LapTrinhDiDong\giua-ky-ai-tools`, bật WHPX cho emulator, thêm `kotlin.incremental=false` trong `android/gradle.properties`, và build + cài thành công `app-debug.apk` lên điện thoại thật **Vivo V2111**. `[2026-12-12 | antigravity | giua-ky-ai-tools]`
- Bổ sung model miễn phí Groq (`llama-3.3-70b-versatile`, `llama-3.1-8b-instant`) để demo Chat AI streaming thật không tốn phí API OpenAI. `[2026-12-12 | antigravity | giua-ky-ai-tools]`
- Tạo file lời thoại thuyết trình thuần văn bản `Thuyet_Trinh_Dart_OpenAI_LeNhatQuynh.doc` và chỉnh sửa trực tiếp **slide 13–17** (kèm Speaker Notes) trên Canva (`DAHbt-Ij5pg`). `[2026-12-12 | antigravity | giua-ky-ai-tools]`

## Việc tiếp theo

1. Commit & push thay đổi nhỏ cuối cùng trên `giua-ky-ai-tools` (2 model Groq, `kotlin.incremental=false`, cập nhật `widget_test.dart` cho các module mới merge từ nhóm) nếu chưa push lên `feature/openai` / `main`. `[2026-12-17 | antigravity | giua-ky-ai-tools]`
2. Kiểm tra lại 2 module còn lại của nhóm (`gemini_ai`, `opencv`) khi các thành viên tạo PR và merge về `main`. `[2026-12-17 | antigravity | giua-ky-ai-tools]`

## Đang bị kẹt / cần Quỳnh quyết

- Không có điểm kẹt cho phần cá nhân `Dart OpenAI`. Lưu ý nhớ mở workspace ở đường dẫn mới `D:\LapTrinhDiDong\giua-ky-ai-tools` khi tạo phiên chat mới để terminal chạy đúng thư mục. `[2026-12-17 | antigravity | giua-ky-ai-tools]`

## Lưu ý cho AI vào làm tiếp

- Thư mục dự án đã đổi tên từ `D:\LẬP TRÌNH TRÊN THIẾT BỊ DI ĐỘNG\giua-ky-ai-tools` sang `D:\LapTrinhDiDong\giua-ky-ai-tools`.
- File `Thuyet_Trinh_Dart_OpenAI_LeNhatQuynh.doc` là tài liệu thuyết trình cá nhân nằm local, không nên commit vào repo code nhóm.
- Tài khoản OpenAI API của Quỳnh chưa nạp credit (`HTTP 429 credit_balance_exhausted`); khi demo Chat AI miễn phí hãy dùng provider **Groq** (`OPENAI_BASE_URL=https://api.groq.com/openai`) với model `llama-3.3-70b-versatile`.
