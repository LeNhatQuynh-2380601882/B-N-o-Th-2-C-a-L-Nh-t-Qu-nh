# Câu lệnh mở đầu dự án mới (copy dán cho AI)

> Repo Não Thứ 2: `https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git`
> Đường dẫn local trên máy Windows: `D:\Giới Thiệu Bản Thân\nao-thu-2`

## Cách 1: Câu lệnh siêu ngắn (cho Antigravity, Claude Code, Cursor, Copilot, Codex...)

Chỉ cần dán đúng 2 dòng này khi mở bất kỳ dự án mới hoặc cũ nào:

```text
Đọc qua Bộ Não Thứ 2 của tôi trước khi làm việc:
https://github.com/LeNhatQuynh-2380601882/B-N-o-Th-2-C-a-L-Nh-t-Qu-nh.git (local: D:\Giới Thiệu Bản Thân\nao-thu-2)
```

*(Nhờ Mục 0 trong `AGENTS.md`, AI sẽ tự động kéo bản mới nhất của Não, đọc `00-core/` + `01-tools/`, tự xác định tên AI, tạo/đọc `02-projects/<dự-án>/`, áp dụng `.gitignore` + quy tắc Git, và tự cập nhật ngược lại lên repo Não sau khi xong.)*

## Cách 2: AI chỉ chat trên Web (ChatGPT web, Gemini web, Claude web...)

Vì repo để Private nên Web AI không tự đọc được link GitHub. Trên máy Windows, mở PowerShell trong `D:\Giới Thiệu Bản Thân\nao-thu-2` và chạy:

```powershell
.\scripts\export-context.ps1
```
*(Hoặc thêm `-Project <ten-du-an>` nếu đang làm tiếp dự án đã có trong `02-projects/`.)*

Script sẽ tự copy toàn bộ ngữ cảnh chuẩn vào Clipboard — bạn chỉ cần mở khung chat và nhấn `Ctrl+V`.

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
Tổng kết và cập nhật Não Thứ 2 theo AGENTS.md và protocols/update-protocol.md, kiểm tra bằng check-brain.ps1 rồi push lên repo nao-thu-2.
```
