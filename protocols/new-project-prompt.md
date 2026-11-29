# Câu lệnh mở đầu dự án mới (copy dán cho AI)

> Repo Não Thứ 2: `https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git`
> Đường dẫn local trên máy Windows: `D:\Giới Thiệu Bản Thân\nao-thu-2`

## Cách 1: AI có thể đọc repo / thư mục local (Antigravity, Claude Code, Cursor, Copilot...)

```text
Hãy đọc AGENTS.md trong repo Não Thứ 2 của Lê Nhật Quỳnh (D:\Giới Thiệu Bản Thân\nao-thu-2 hoặc https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git)
trước khi làm bất cứ việc gì, rồi làm theo mọi quy tắc trong đó.
Tên của bạn trong nhãn ghi chép là: <antigravity | claude | gemini | chatgpt | copilot | cursor>.
Dự án hiện tại: <tên-dự-án>.
```

## Cách 2: AI chỉ chat được (ChatGPT web, Gemini web, Claude web...)

Dán nội dung 4 file này vào đầu cuộc trò chuyện:
`00-core/profile.md`, `00-core/working-rules.md`, `00-core/preferences.md`, `00-core/tech-stack.md`
*(Nếu cần chi tiết dự án hiện tại, dán thêm `02-projects/<dự-án>/overview.md` và `status.md`.)*

Rồi nói thêm:
```text
Đó là Não Thứ 2 của Lê Nhật Quỳnh. Hãy làm theo mọi quy tắc trong đó.
Tên của bạn trong nhãn ghi chép là: <chatgpt | gemini | claude>.
Dự án hiện tại: <tên-dự-án>.
Cuối buổi, hãy liệt kê những thông tin mới cần cập nhật vào Não theo mẫu 05-inbox/_template.md và status.md/log.md của dự án.
```

## Cách 3: Thêm repo làm submodule vào dự án mới

```bash
git submodule add https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git .brain
```
Rồi tạo file `AGENTS.md` trong dự án mới chỉ có 1 dòng:
```text
Đọc .brain/AGENTS.md trước khi làm việc.
```

## Cuối phiên: yêu cầu AI cập nhật Não

```text
Hãy tổng kết phiên làm việc này theo protocols/update-protocol.md:
cập nhật status.md, log.md của dự án, bảng đóng góp trong 03-agents/<tên-AI>.md,
và tạo đề xuất ở 05-inbox/ nếu có công nghệ, sở thích hoặc quy tắc mới.
```
