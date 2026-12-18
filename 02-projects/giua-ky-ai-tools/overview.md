# Tổng quan dự án: giua-ky-ai-tools

## Thông tin chung

- **Tên dự án:** `giua-ky-ai-tools` (Bài tập Giữa kỳ môn Lập trình trên thiết bị di động – Chủ đề 12: AI / Tools) `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Mô tả 1 câu:** Ứng dụng Flutter/Dart đa nền tảng của nhóm 5 thành viên tích hợp 5 công cụ AI, trong đó Lê Nhật Quỳnh (Nhóm trưởng) phụ trách toàn bộ module **Dart OpenAI** (`lib/features/openai/`). `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Mục tiêu:** Hoàn thành ứng dụng demo nhóm 5 tính năng AI và bài thuyết trình cá nhân (3–5 slide Canva + demo trực tiếp trên thiết bị di động) cho buổi báo cáo giữa kỳ (Buổi 5). `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Người dùng đích:** Giảng viên chấm điểm giữa kỳ và sinh viên trong lớp. `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Ngày bắt đầu:** 2026-12-01 `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Trạng thái:** ✅ hoàn thành (phần cá nhân `Dart OpenAI` + slide Canva 13–17 + kịch bản lời thoại + chạy thành công trên điện thoại thật Vivo V2111) `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Link repo:** `https://github.com/LeNhatQuynh-2380601882/giua-ky-ai-tools` (local: `D:\LapTrinhDiDong\giua-ky-ai-tools`, đã đổi từ đường dẫn tiếng Việt có dấu cũ `D:\LẬP TRÌNH TRÊN THIẾT BỊ DI ĐỘNG\giua-ky-ai-tools`) `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Link demo / production:** Slide Canva nhóm (`https://www.canva.com/d/LO7mF_acv_gkY_Y`, slide cá nhân: 13–17); kịch bản lời thoại local: `Thuyet_Trinh_Dart_OpenAI_LeNhatQuynh.doc`. `[2026-12-17 | antigravity | giua-ky-ai-tools]`

## Phạm vi

- **Có làm (phần cá nhân Lê Nhật Quỳnh – `lib/features/openai/`):**
  - **Chat AI Streaming (SSE):** Hội thoại nhiều lượt, chọn model (`gpt-4o-mini`, `gpt-4o`, `gpt-4.1-mini`, `gpt-4.1`, `o4-mini`, `llama-3.3-70b-versatile`, `llama-3.1-8b-instant`), chỉnh System Prompt (kèm preset) & Temperature, gợi ý nhanh, dừng stream, sao chép & xóa hội thoại. `[2026-12-17 | antigravity | giua-ky-ai-tools]`
  - **Tạo ảnh AI:** Hỗ trợ `dall-e-3`, `gpt-image-1`, `dall-e-2`, chọn kích thước theo model, chọn phong cách (`vivid` / `natural`), hiển thị ảnh từ URL hoặc Base64 kèm `revisedPrompt`. `[2026-12-17 | antigravity | giua-ky-ai-tools]`
  - **Cấu hình & Kiểm tra API Key:** Đọc từ `.env` / `--dart-define` hoặc nhập trực tiếp qua bottom sheet, hỗ trợ đổi Base URL nhanh (OpenAI, Groq, DeepSeek, Ollama) và kiểm tra kết nối `/models`. `[2026-12-17 | antigravity | giua-ky-ai-tools]`
  - **Kiểm thử tự động:** Unit & Widget Test giả lập trong `test/openai_test.dart` và `test/widget_test.dart` (6/6 test pass, `flutter analyze` 0 lỗi). `[2026-12-17 | antigravity | giua-ky-ai-tools]`
  - **Thuyết trình giữa kỳ:** Chỉnh sửa hoàn thiện slide 13–17 trên Canva kèm Speaker Notes và xuất file lời thoại Word (`Thuyet_Trinh_Dart_OpenAI_LeNhatQuynh.doc`). `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Không làm (để tránh lan man):**
  - Không sửa thư mục chức năng của 4 thành viên còn lại (`ml_kit`, `gemini_ai`, `speech_tts`, `opencv`); giữ nguyên quy tắc phân tách thư mục trong `HUONG_DAN_NHOM.md`. `[2026-12-17 | antigravity | giua-ky-ai-tools]`

## Công nghệ dùng trong dự án

| Công nghệ | Vai trò | Lý do chọn |
|---|---|---|
| Flutter `3.50.1` / Dart `^3.14.0` (`material_ui: ^1.1.0`) | Framework giao diện đa nền tảng | Đúng yêu cầu môn Lập trình trên thiết bị di động `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| `dart_openai: ^8.0.0` | SDK gọi OpenAI API & OpenAI-compatible API | Hỗ trợ `OpenAIClient` độc lập, SSE streaming, Images, Models và đổi Base URL sang Groq/DeepSeek/Ollama `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| `flutter_dotenv: ^6.0.2` | Đọc khóa API từ file `.env` | Tách biệt secret khỏi mã nguồn, tuân thủ quy tắc bảo mật `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| Groq API (`https://api.groq.com/openai`) | Provider tương thích OpenAI miễn phí để demo Chat AI | Tài khoản OpenAI chưa nạp credit billing (`HTTP 429`), Groq cho API key miễn phí chạy streaming thật với `llama-3.3-70b-versatile` `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| `google_mlkit_*`, `image_picker`, `speech_to_text`, `flutter_tts` | Các package của thành viên khác trong nhóm (merge từ `main`) | Đồng bộ khi gộp code Google ML Kit và Speech/TTS vào dự án chung `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| Canva (qua Canva MCP Plugin) | Thiết kế & chỉnh sửa slide 13–17 | Nộp link Canva lên `itexam` theo yêu cầu giảng viên `[2026-12-17 | antigravity | giua-ky-ai-tools]` |

## Cấu trúc thư mục dự án

```text
giua-ky-ai-tools/
├── HUONG_DAN_NHOM.md
├── README.md
├── .env.example                           # Mẫu biến môi trường (.env bị chặn trong .gitignore)
├── Thuyet_Trinh_Dart_OpenAI_LeNhatQuynh.doc
├── android/
│   ├── gradle.properties                  # Đã thêm kotlin.incremental=false
│   └── app/src/main/AndroidManifest.xml   # Đã thêm quyền INTERNET
├── lib/
│   ├── main.dart                          # Menu chính 5 nút (Nhóm trưởng quản lý)
│   └── features/
│       ├── ml_kit/                        # Thành viên 1 (Google ML Kit)
│       ├── gemini_ai/                     # Thành viên 2 (Google Generative AI)
│       ├── openai/                        # Lê Nhật Quỳnh (Dart OpenAI)
│       │   ├── openai_screen.dart
│       │   ├── openai_service.dart
│       │   └── widgets/
│       │       ├── api_settings_sheet.dart
│       │       ├── chat_tab.dart
│       │       └── image_tab.dart
│       ├── speech_tts/                    # Thành viên 4 (Speech to Text & Flutter TTS)
│       └── opencv/                        # Thành viên 5 (OpenCV Dart)
└── test/
    ├── widget_test.dart
    └── openai_test.dart
```

## Biến môi trường (chỉ tên, không giá trị)

| Tên biến | Dùng cho |
|---|---|
| `OPENAI_API_KEY` | Khóa API OpenAI hoặc provider tương thích (ví dụ Groq) `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| `OPENAI_BASE_URL` | (Tùy chọn) Đổi endpoint sang Groq (`https://api.groq.com/openai`), DeepSeek hoặc Ollama `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| `OPENAI_ORGANIZATION` | (Tùy chọn) Organization ID của OpenAI `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
| `GEMINI_API_KEY` | Khóa API cho module Google Generative AI (thành viên 2) `[2026-12-17 | antigravity | giua-ky-ai-tools]` |

## Quy tắc riêng của dự án

- Theo `HUONG_DAN_NHOM.md`: mỗi thành viên chỉ code trong thư mục `lib/features/<tên>/` và nhánh `feature/<tên>` của mình (`feature/openai` cho Lê Nhật Quỳnh). `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- Báo nhóm trước khi thêm package vào `pubspec.yaml`; tuyệt đối không commit `.env` hay API key. `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- Đường dẫn thư mục dự án trên Windows phải dùng tên ASCII không dấu (`D:\LapTrinhDiDong\giua-ky-ai-tools`) để tránh lỗi `gradlew.bat`. `[2026-12-17 | antigravity | giua-ky-ai-tools]`

## AI tham gia dự án

| AI | Vai trò trong dự án |
|---|---|
| `antigravity` | Code hoàn thiện module `Dart OpenAI`, viết unit/widget test, xử lý lỗi build Android/Gradle/Emulator, cấu hình chạy điện thoại thật Vivo V2111, hỗ trợ tích hợp Groq miễn phí, soạn kịch bản lời thoại Word và chỉnh sửa trực tiếp slide 13–17 trên Canva `[2026-12-17 | antigravity | giua-ky-ai-tools]` |
