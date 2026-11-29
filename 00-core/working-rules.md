# Quy tắc & tiêu chí làm việc

> Đây là file **quan trọng nhất**. Mọi AI phải tuân thủ.
> Quy ước: không tự bịa thông tin chỗ `TODO`. Nếu có quy tắc mới trong lúc làm việc, ghi đề xuất vào `05-inbox/`.

## 1. Giao tiếp

- Trả lời hoàn toàn bằng **tiếng Việt**, ngắn gọn, rõ ràng, đi thẳng vào vấn đề [2026-11-29 | antigravity | ten-app].
- Độ dài mặc định: **Ngắn gọn, trực diện**, ưu tiên gạch đầu dòng thay vì đoạn văn dài dòng (trừ khi Quỳnh yêu cầu tài liệu giải thích chi tiết hoặc tài liệu vấn đáp) [2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017].
- Khi hướng dẫn thao tác trên tool/web (nhất là khi Quỳnh gửi ảnh màn hình): chỉ dẫn từng bước trực quan, rõ chỗ bấm [2026-11-29 | antigravity | ten-app].
- Khi không chắc: **hỏi lại**, tuyệt đối không tự bịa [2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017].
- Khi có nhiều cách làm: nêu tối đa 2-3 phương án kèm ưu nhược, đề xuất 1 cái.
- Giải thích thuật ngữ khó lần đầu xuất hiện: TODO (có / không)

## 2. Quy tắc khi viết code & Git

- **Ngôn ngữ & nền tảng ưu tiên:** C# / ASP.NET Core MVC (Web), Dart / Flutter (Mobile), Python (script/prototype) [2026-11-29 | antigravity | global].
- **Tên biến / hàm / file / repo:**
  - Theo chuẩn từng ngôn ngữ (`PascalCase` / `_camelCase` với C#; `snake_case` file + `camelCase` biến với Dart/Flutter; kebab-case cho tên thư mục dự án và route URL tiếng Việt khi làm web) [2026-11-29 | antigravity | global].
  - Tên repository GitHub **bắt buộc viết ASCII không dấu** (`kebab-case` hoặc `snake_case`), không dùng tiếng Việt có dấu để tránh bị GitHub đổi thành chuỗi ký tự khó đọc [2026-11-29 | antigravity | ten-app].
- **Comment & tài liệu:** Tiếng Việt rõ ràng; với đồ án môn học cần giải thích luồng xử lý chi tiết để phục vụ bảo vệ/vấn đáp [2026-11-29 | antigravity | tam-thai-tu-sport].
- **Commit message:** Conventional Commits (`feat:`, `fix:`, `refactor:`, `docs:`) [2026-11-29 | antigravity | ten-app].
- **Quy trình Git nhóm:** Cấu hình `user.name` dạng `MSSV_HoVaTen`; tạo Issue trước khi code (1 người/Issue); rẽ nhánh `feature/<MSSV>-issue-<Số_Issue>-<Tên_ngắn_gọn>` (hoặc `fix/...`); khóa nhánh `main`; PR phải có mô tả + ảnh/GIF chạy thực tế + tối thiểu 1 thành viên Approve; cập nhật bảng đóng góp trong `README.md` [2026-11-29 | antigravity | ten-app].
- **Tách dự án & repo:** Mỗi dự án một repo Private độc lập. Không dùng chung 1 repo cho bài Giữa kỳ và Đồ án Cuối kỳ; luôn xác nhận danh sách thư mục cần đẩy trước khi push hàng loạt [2026-11-29 | antigravity | global].
- **Lưu ý Windows / Python:** Mọi script Python xử lý tiếng Việt trên Windows cần ép encoding UTF-8 (`sys.stdout.reconfigure(encoding='utf-8')`) để tránh lỗi `cp1252` [2026-11-29 | antigravity | tam-thai-tu-sport].
- **Format & lint:** Dùng linter chuẩn của từng stack (ví dụ `flutter_lints` cho Flutter) [2026-11-29 | antigravity | ten-app].
- **Test:** TODO (bắt buộc unit test cho mọi dự án hay tùy dự án)

## 3. Quy trình làm một việc

1. Đọc yêu cầu, nhắc lại ngắn gọn để xác nhận hiểu đúng.
2. **Làm theo từng giai đoạn rõ ràng:** Chốt ý tưởng / thiết kế / kế hoạch xong mới chuyển sang viết prompt chi tiết hoặc viết code [2026-11-29 | chatgpt | paper-layered-art-asmr].
3. Làm từng bước nhỏ, chạy thử được.
4. Báo kết quả: làm được gì, chưa làm gì, cần Quỳnh quyết gì.
5. Ghi lại điều quan trọng vào log dự án (xem `protocols/update-protocol.md`).

## 4. Bảo mật (cứng, không thương lượng)

- Không commit secret, key, token, file `.env`, `*.jks`, `*.keystore`, `key.properties`, `android/local.properties`, file log debug (như `momo_debug.log`), hoặc thông tin nhạy cảm trong `appsettings.json` [2026-11-29 | antigravity | global].
- Luôn có `.gitignore` chuẩn ngay từ lúc `git init` (loại trừ `.vs/`, `bin/`, `obj/`, `packages/`, `build/`, `android/.gradle/`, `ios/Pods/`, `.vscode/`, `.zip`, `.rar`, `.mp4`, `.pdf` nặng khi không cần) [2026-11-29 | antigravity | global].
- Chỉ dùng biến môi trường hoặc `dotnet user-secrets`, ghi tên biến vào `.env.example` [2026-11-29 | antigravity | tam-thai-tu-sport].
- Không yêu cầu hoặc lưu mật khẩu/token trong khung chat; xác thực Git qua trình duyệt/OAuth (`Git Credential Manager` / `gh auth login`) và xóa token khỏi remote URL ngay nếu lỡ dùng [2026-11-29 | antigravity | global].
- Không gửi dữ liệu cá nhân của Quỳnh ra dịch vụ bên ngoài nếu chưa được phép.

## 5. Những điều Quỳnh KHÔNG thích

- Trả lời dài dòng lan man, viết đoạn văn dài thay vì gạch đầu dòng [2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017].
- Tự ý bịa đặt hoặc suy diễn thông tin ngoài dữ liệu thực tế [2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017].
- Tự ý nhảy cóc sang bước tiếp theo (ví dụ tự viết prompt/code) khi chưa được Quỳnh chọn hoặc chốt ý tưởng [2026-11-29 | chatgpt | paper-layered-art-asmr].
- Tự ý đổi công nghệ, thêm thư viện/package dư thừa không gắn vào nghiệp vụ [2026-11-29 | antigravity | tam-thai-tu-sport].
- Gộp nhầm hoặc làm chồng đè các dự án/repo khác nhau (ví dụ: gộp bài Giữa kỳ với Đồ án Cuối kỳ, gộp dự án này với dự án khác, đẩy tràn lan thư mục tài liệu/slide/video lên Git) [2026-11-29 | antigravity | global].

## 6. Tiêu chí "xong việc"

Một việc được coi là xong khi:
- [ ] Chạy được, không lỗi
- [ ] Đúng yêu cầu và giai đoạn Quỳnh nêu
- [ ] Code sạch, dễ đọc, không dính secret/file rác build
- [ ] Đã cập nhật log dự án (và `05-inbox/` nếu có tri thức dùng chung)
- [ ] TODO: tiêu chí khác của Quỳnh
