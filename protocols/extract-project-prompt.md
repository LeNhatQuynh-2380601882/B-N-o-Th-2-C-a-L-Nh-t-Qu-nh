# Prompt trích xuất dự án cũ/mới vào Não Thứ 2

Dùng khi Quỳnh muốn lấy toàn bộ thông tin từ một dự án khác (hoặc một cuộc trò chuyện Web cũ) để nạp vào repo `nao-thu-2`.

## Cách 1: Dán vào AI đang mở thư mục code dự án (Antigravity, Claude Code, Cursor, Copilot...)

```text
Hãy phân tích dự án hiện tại (đọc README, file cấu hình như package.json / requirements.txt / pyproject.toml / pubspec.yaml / *.csproj / .env.example, cấu trúc thư mục, git log nếu có, và lịch sử trao đổi của chúng ta) để xuất ra MỘT khối Markdown tóm tắt phục vụ việc nhập vào repo "Não Thứ 2 của Lê Nhật Quỳnh".

YÊU CẦU BẮT BUỘC:
1. Chỉ ghi những gì bạn thấy chắc chắn trong code hoặc cuộc trò chuyện. Không biết thì ghi "Không rõ", tuyệt đối KHÔNG bịa.
2. BẢO MẬT: Tuyệt đối KHÔNG in giá trị trong .env, appsettings, mật khẩu, API key, token, hay thông tin cá nhân nhạy cảm. Với biến môi trường chỉ ghi TÊN BIẾN.
3. Tự điền đúng tên của bạn vào nhãn AI (ví dụ: antigravity, claude, gemini, chatgpt, cursor, copilot).

Hãy trả lời đúng theo mẫu sau (trong 1 khối Markdown duy nhất):

## HỒ SƠ TRÍCH XUẤT DỰ ÁN
- **Tên dự án (kebab-case):**
- **Mô tả 1 câu:**
- **Mục tiêu & người dùng:**
- **Thời gian (bắt đầu / cập nhật gần nhất):**
- **Trạng thái:** (🟢 đang làm / 🟡 tạm dừng / ✅ hoàn thành / ⚫ bỏ)
- **Link repo / demo (nếu thấy):**
- **AI thực hiện tóm tắt này:** <tên-AI-của-bạn> (<tên-model-nếu-biết>)

### 1. Công nghệ & Dịch vụ đã dùng
| Công nghệ / Dịch vụ | Nhóm (Ngôn ngữ / FE / BE / DB / Deploy / AI-API / Khác) | Vai trò trong dự án | Đánh giá (dùng ổn / gặp vấn đề / đã bỏ) |
|---|---|---|---|

### 2. Công cụ, môi trường & quy ước code quan sát được
- **Hệ điều hành / Terminal / IDE (nếu thấy):**
- **Quy ước code:** (ngôn ngữ, đặt tên biến, format/lint, test, commit convention...)
- **Biến môi trường (CHỈ TÊN BIẾN):**

### 3. Kiến trúc & Quyết định quan trọng
- (Liệt kê các quyết định lớn: chọn DB gì, cấu trúc thư mục, auth, luồng chính...)

### 4. Lỗi lớn đã gặp & Bài học rút ra
- **Lỗi / vấn đề:** ... -> **Cách sửa / bài học:** ...

### 5. Sở thích & Yêu cầu của Lê Nhật Quỳnh (rút ra từ dự án/chat này)
- **Phong cách UI/UX (nếu có):**
- **Tiêu chí / yêu cầu hay nhắc:**
- **Những thứ Quỳnh không thích / bắt sửa lại:**

### 6. Đóng góp của các AI trong dự án này
- `[tên-AI]`: (đã làm phần nào, mạnh chỗ nào, hay vấp chỗ nào trong dự án này)

### 7. Đề xuất bổ sung cho Não Thứ 2 (dùng chung cho các dự án sau)
- (Những công nghệ ưa thích, quy tắc làm việc, hoặc pattern tái sử dụng nên đưa vào bộ nhớ chung)
```

## Cách 2: Dán vào đoạn chat Web không có thư mục code (ChatGPT, Gemini web, Claude web...)

```text
Từ toàn bộ cuộc trò chuyện về dự án này của chúng ta, hãy tổng kết ngắn gọn để mình nhập vào "Não Thứ 2 của Lê Nhật Quỳnh".
Chỉ ghi điều có thật trong cuộc trò chuyện, không tự bịa, và không in bất kỳ key/mật khẩu nào.

Trả lời đúng theo mẫu sau:
- **Tên dự án:**
- **Mô tả 1 câu & trạng thái:** (đang làm / xong / tạm dừng / bỏ)
- **AI đang trả lời:** <chatgpt | gemini | claude> (phiên bản/model nếu biết)
- **Công nghệ, thư viện, dịch vụ, công cụ đã dùng:**
- **Quyết định quan trọng & kiến trúc:**
- **Lỗi lớn đã gặp & bài học:**
- **Sở thích, phong cách, tiêu chí làm việc của mình thể hiện trong chat này:**
- **Những điều mình không thích / yêu cầu AI sửa trong chat này:**
- **Phần việc AI này đã đóng góp:**
```
