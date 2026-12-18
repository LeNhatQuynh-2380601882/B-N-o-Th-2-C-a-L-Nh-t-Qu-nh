# Nhật ký quyết định: giua-ky-ai-tools

> Ghi mỗi quyết định kiến trúc, công nghệ, hướng đi quan trọng. Chỉ **thêm mới**, không sửa dòng cũ.
> Nếu quyết định bị đảo ngược, thêm quyết định mới và đánh dấu quyết định cũ `Bị thay thế bởi #N`.

---

### #001: Dùng `OpenAIClient` độc lập của `dart_openai ^8.0.0` kèm `flutter_dotenv`
- **Ngày / AI:** [2026-12-02 | antigravity]
- **Bối cảnh:** Cần tích hợp OpenAI API an toàn, dễ kiểm thử và không bị xung đột cấu hình toàn cục.
- **Các lựa chọn:** Dùng global facade `OpenAI.apiKey` / `OpenAI.instance`, tự gọi HTTP qua `http`, hoặc dùng `OpenAIClient` của `dart_openai ^8.0.0`.
- **Quyết định:** Dùng `OpenAIClient` đóng gói trong `OpenAiService`, hỗ trợ inject `clientBuilder` cho test, nạp cấu hình từ `.env` (`flutter_dotenv`) hoặc bottom sheet cài đặt.
- **Lý do:** Chuẩn hóa Base URL (tránh trùng `/v1`), dễ đổi sang các provider tương thích OpenAI, dễ mock trong `test/openai_test.dart` mà không gọi API thật.
- **Hệ quả:** Cần đảm bảo mọi thành viên trong nhóm có file `.env` local (copy từ `.env.example`) vì `.env` được khai báo trong `flutter.assets`.
- **Trạng thái:** Hiệu lực

### #002: Tích hợp provider Groq miễn phí (OpenAI-compatible) cho demo Chat AI thật
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Bối cảnh:** Tài khoản OpenAI API của Quỳnh chưa nạp Billing credit (`HTTP 429 credit_balance_exhausted`), không sinh được câu trả lời thật khi demo.
- **Các lựa chọn:** Nạp \$5 credit OpenAI, chỉ trình bày ảnh tĩnh, hoặc dùng API tương thích OpenAI miễn phí qua Groq.
- **Quyết định:** Bổ sung 2 model miễn phí của Groq (`llama-3.3-70b-versatile`, `llama-3.1-8b-instant`) vào `OpenAiService.defaultChatModels` kết hợp chip Base URL **Groq** (`https://api.groq.com/openai`) trong `ApiSettingsSheet`.
- **Lý do:** Chứng minh trực tiếp `dart_openai 8.0.0` chạy streaming thật 100% trên điện thoại thật mà không tốn phí và trung thực khi báo cáo giữa kỳ.
- **Hệ quả:** Tab Chat AI demo mượt miễn phí; riêng tab Tạo ảnh (`dall-e-3` / `gpt-image-1`) vẫn cần key OpenAI có credit.
- **Trạng thái:** Hiệu lực

### #003: Tắt `kotlin.incremental=false` và chuyển đường dẫn dự án sang ASCII không dấu
- **Ngày / AI:** [2026-12-05 | antigravity]
- **Bối cảnh:** `gradlew.bat` lỗi `ClassNotFoundException: org.gradle.wrapper.GradleWrapperMain` do đường dẫn tiếng Việt có dấu, và Kotlin `2.4.20` gặp lỗi `Could not close incremental caches` khi compile plugin Android.
- **Các lựa chọn:** Dùng lệnh `subst G:` tạm thời hoặc đổi hẳn tên thư mục sang không dấu + cấu hình `gradle.properties`.
- **Quyết định:** Đổi thư mục dự án sang `D:\LapTrinhDiDong\giua-ky-ai-tools` và thêm `kotlin.incremental=false` vào `android/gradle.properties`.
- **Lý do:** Fix vĩnh viễn lỗi batch encoding và lỗi khóa file cache Kotlin trên Windows.
- **Hệ quả:** Build APK chậm hơn một chút khi biên dịch lại Kotlin nhưng ổn định 100% trên Windows.
- **Trạng thái:** Hiệu lực
