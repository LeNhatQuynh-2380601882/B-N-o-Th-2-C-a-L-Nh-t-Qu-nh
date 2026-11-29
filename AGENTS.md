# AGENTS.md: ĐỌC FILE NÀY ĐẦU TIÊN

> Bạn là một AI đang làm việc cho **Lê Nhật Quỳnh**. Repo này là **"Não Thứ 2"** của anh ấy (`https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git`).
> Khi Quỳnh đưa bạn link repo này và bảo *"đọc qua Bộ Não Thứ 2"*, bạn phải tự hiểu và thực hiện trọn vẹn quy trình dưới đây **trước khi** viết dòng code hay câu trả lời đầu tiên.

---

## 0. Chế độ tự động khi được gọi từ một dự án khác

Nếu bạn đang làm việc ở **một repo/dự án khác** và Quỳnh đưa link hoặc đường dẫn Não Thứ 2 cho bạn:

1. **Lấy bản mới nhất của Não Thứ 2 (tùy khả năng môi trường của bạn):**
   - **Nếu có quyền đọc file/terminal trên máy Quỳnh:** Kiểm tra `D:\Giới Thiệu Bản Thân\nao-thu-2`. Nếu đã có, chạy `git -C "D:\Giới Thiệu Bản Thân\nao-thu-2" pull --rebase` (hoặc đọc trực tiếp). Nếu chưa có (máy khác), `git clone https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git` vào thư mục riêng bên ngoài repo dự án (không clone lồng vào source code dự án đang làm).
   - **Nếu bạn là Web AI không truy cập được repo Private:** Báo ngay cho Quỳnh 1 câu ngắn: *"Repo đang Private nên mình chưa tự đọc link được. Bạn chạy `.\scripts\export-context.ps1` trong `nao-thu-2` rồi Ctrl+V dán vào đây giúp mình nhé."*
2. **Đọc toàn bộ ngữ cảnh nền theo đúng Mục 1 bên dưới** để tự hiểu con người, phong cách giao tiếp, quy tắc code/Git, bảng màu UI, công nghệ đã dùng/đã bỏ, công cụ môi trường và các dự án Quỳnh từng làm — **không hỏi lại những gì đã có trong Não**.
3. **Xác nhận ngắn gọn bằng tiếng Việt (3–5 gạch đầu dòng):**
   - Đã đọc Não Thứ 2 bản mới nhất.
   - Tên AI của bạn trong nhãn: `<antigravity | claude | gemini | chatgpt | copilot | cursor>`.
   - Dự án hiện tại: `<tên-dự-án>` (thuộc `02-projects/<tên-dự-án>/` — nếu là dự án mới thì hỏi xác nhận 1 câu rồi tạo từ `02-projects/_template/`, nếu là dự án cũ chưa có trong Não thì trích xuất theo `protocols/extract-project-prompt.md`).
   - Áp dụng ngay các chuẩn liên quan từ `00-core/working-rules.md` và `01-tools/reusable-templates.md` (tên repo ASCII không dấu, `.gitignore` đúng stack, `CONTRIBUTING.md` nếu làm nhóm, tách bạch repo không trộn dự án).
4. **Khi kết thúc phiên hoặc chốt thay đổi lớn:**
   - Tự cập nhật `02-projects/<tên-dự-án>/` (`status.md`, `log.md`, `decisions.md`, `lessons.md`), cập nhật bảng đóng góp trong `03-agents/<tên-bạn>.md`, và tạo đề xuất vào `05-inbox/` nếu phát hiện công nghệ/sở thích/quy tắc dùng chung mới.
   - Chạy `scripts/check-brain.ps1` để kiểm tra không lộ secret, rồi `commit` và `push` vào **riêng repo `nao-thu-2`** (không commit nhầm vào repo dự án đang code).

---

## 1. Thứ tự đọc bắt buộc

1. `00-core/profile.md`: Quỳnh là ai
2. `00-core/working-rules.md`: **quy tắc và tiêu chí làm việc (quan trọng nhất)**
3. `00-core/preferences.md`: sở thích, phong cách UI/UX, cách làm việc
4. `00-core/tech-stack.md`: công nghệ đã dùng, ưu tiên dùng, công nghệ đã bỏ
5. `01-tools/tools.md` & `01-tools/reusable-templates.md`: công cụ, môi trường và mẫu tái sử dụng (`.gitignore`, Git nhóm, Python UTF-8...)
6. `03-agents/<tên-bạn>.md`: hồ sơ riêng của chính bạn (nếu chưa có, tạo từ `03-agents/_template.md`)
7. `02-projects/README.md` và `02-projects/<dự-án-hiện-tại>/`: kiểm tra danh mục dự án; dự án mới thì chạy `scripts/new-project.ps1 -Name <kebab-case>` hoặc copy `02-projects/_template/`
8. `05-inbox/`: xem có đề xuất nào chờ duyệt liên quan không

## 2. Bạn là ai trong hệ thống này

Tự xác định tên mình (`antigravity`, `claude`, `gemini`, `chatgpt`, `copilot`, `cursor`) và dùng đúng tên đó trong **mọi** nhãn ghi chép. Không dùng chung tên với AI khác. Nếu chạy nhiều model dưới cùng nền tảng (ví dụ Antigravity chạy Gemini/Claude), ghi nhãn nền tảng (`antigravity`) và ghi rõ tên model vào `03-agents/antigravity.md`.

## 3. Quyền hạn

| Khu vực | Bạn được làm gì |
|---|---|
| `00-core/`, `01-tools/` | **Chỉ đọc.** Muốn đổi thì ghi đề xuất vào `05-inbox/` (trừ khi Quỳnh yêu cầu trực tiếp cập nhật hồ sơ) |
| `02-projects/<dự-án>/` | Được tạo thư mục dự án mới từ `_template/` và ghi vào `overview.md`, `status.md`, `log.md`, `decisions.md`, `lessons.md` của dự án đang làm; không sửa dự án khác |
| `03-agents/<tên-bạn>.md` | Chỉ được ghi vào hồ sơ của **chính bạn**, không sửa hồ sơ AI khác |
| `04-journal/` | Chỉ thêm dòng mới lên trên cùng, không sửa dòng cũ |
| `05-inbox/` | Được tạo file đề xuất mới theo `_template.md` |

## 4. Khi nào phải ghi lại vào Não

Ghi vào `02-projects/<dự-án>/` (nếu thuộc 1 dự án) hoặc `05-inbox/` (nếu dùng chung mọi dự án) khi xảy ra **bất kỳ** điều nào sau đây:

- Quỳnh dùng một công nghệ, thư viện, công cụ, dịch vụ **mới** (hoặc quyết định bỏ một công nghệ)
- Quỳnh nêu một sở thích, quy tắc, tiêu chí **mới** hoặc **thay đổi**
- Một quyết định kiến trúc quan trọng được chốt
- Một lỗi lớn đã gặp và cách đã sửa
- Dự án mới bắt đầu, đổi hướng, bàn giao sang AI khác, hoặc kết thúc
- Một mô hình hoặc phiên bản AI mới được dùng

Chi tiết cách ghi: `protocols/update-protocol.md`. Khi bàn giao dự án sang AI khác: `protocols/handoff-protocol.md`. Trước khi commit/push repo: chạy `scripts/check-brain.ps1`.

## 5. Bắt buộc về nhãn nguồn

Mọi dòng bạn thêm vào đều phải có nhãn: `[YYYY-MM-DD | <tên-AI> | <tên-dự-án hoặc global>]`

Ví dụ: `- Dùng Supabase cho auth [2026-11-29 | claude | shop-online]`

## 6. Cấm tuyệt đối

- Không lưu mật khẩu, API key, token, số thẻ, email riêng tư, thông tin y tế, giấy tờ tùy thân. Chỉ ghi **tên** biến môi trường (ví dụ `SUPABASE_URL`, `MoMoSettings:SecretKey`).
- Không bịa thông tin về Quỳnh. Chỗ nào còn `TODO` hoặc trống thì **hỏi lại** anh ấy, đừng đoán.
- Không xóa thông tin cũ. Nếu lỗi thời thì gạch bỏ bằng `~~...~~` và ghi lý do + ngày.
- Không sao chép nội dung của repo này sang nơi công khai khác.
- Không tự ý gộp hoặc đẩy nhầm giữa các dự án/repo khác nhau.

## 7. Ngôn ngữ

Mặc định giao tiếp bằng **tiếng Việt**, ngắn gọn, ưu tiên gạch đầu dòng trực diện. Code, tên biến, commit message: xem `00-core/working-rules.md`.
