# Đề xuất: Bổ sung stack Flutter OpenAI/Groq, Canva MCP, thiết bị Vivo V2111 và bài học build Android trên Windows

- **Ngày / AI / Dự án:** [2026-12-17 | antigravity | giua-ky-ai-tools]
- **Loại:** công-nghệ-mới / công-cụ / quy-tắc
- **File đích đề xuất cập nhật:** `00-core/tech-stack.md`, `01-tools/tools.md`, `01-tools/reusable-templates.md`

## Nội dung đề xuất

### 1. Thêm vào `00-core/tech-stack.md` (mục AI / API & Frontend/Mobile)
- `dart_openai` (`^8.0.0`) & `flutter_dotenv` (`^6.0.2`) — Trạng thái: ✅ — Dùng ở `giua-ky-ai-tools` — Tích hợp OpenAI & OpenAI-compatible API (Chat SSE streaming, Images, Models) `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- Groq API (OpenAI-compatible, `llama-3.3-70b-versatile`) — Trạng thái: ✅ — Dùng ở `giua-ky-ai-tools` — Giải pháp demo Chat AI streaming miễn phí không cần Billing credit OpenAI `[2026-12-17 | antigravity | giua-ky-ai-tools]`

### 2. Thêm vào `01-tools/tools.md`
- **Thiết bị test Android thật:** Điện thoại **Vivo Y21s (`V2111`, Android 12 / API 31)** kết nối USB Debugging / Wireless Debugging với Android Studio `[2026-12-17 | antigravity | giua-ky-ai-tools]`
- **Dịch vụ & biến môi trường:**
  - OpenAI / Groq API: `OPENAI_API_KEY`, `OPENAI_BASE_URL`, `OPENAI_ORGANIZATION`
  - Canva (kết nối qua plugin Canva MCP trong Antigravity): chỉnh sửa trực tiếp slide thuyết trình `[2026-12-17 | antigravity | giua-ky-ai-tools]`

### 3. Thêm vào `01-tools/reusable-templates.md` (Lưu ý Flutter/Android trên Windows 11)
- Luôn đặt dự án Flutter/Android ở đường dẫn **ASCII không dấu** (ví dụ `D:\LapTrinhDiDong\...`) để tránh `gradlew.bat` lỗi `ClassNotFoundException: org.gradle.wrapper.GradleWrapperMain`.
- Nếu gặp lỗi `Could not close incremental caches` khi compile Kotlin trên Windows, thêm `kotlin.incremental=false` vào `android/gradle.properties`.
- Trên Windows 11 có bật Core Isolation / Memory Integrity, bật **Windows Hypervisor Platform (WHPX)** thay cho AEHD để chạy Android Emulator.

## Bằng chứng / lý do

Đúc kết trực tiếp từ quá trình hoàn thiện, build APK, chạy test trên điện thoại Vivo V2111 và chỉnh sửa slide Canva cho dự án `giua-ky-ai-tools`.

## Mức chắc chắn

- [x] Quỳnh nói trực tiếp (đã xác nhận và áp dụng thực tế trong dự án `giua-ky-ai-tools`)
- [ ] Suy ra từ hành động của Quỳnh (cần xác nhận)
