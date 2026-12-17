# Trạng thái hiện tại: Co Tuong Online (MAN104)

> File này luôn phản ánh tình trạng **mới nhất**. AI ghi đè khi cập nhật, và thêm dòng vào `log.md`.
> Cập nhật lần cuối: [2026-12-17 | antigravity]

## Đang làm

- Chuẩn bị bước vào **Sprint 1 — Luật cờ + đăng nhập (16/12 – 22/12/2026)**: phần của Quỳnh gồm `CT-29` (Luật đi quân Sĩ — `CT-133..135`) và `CT-34` (Luật đi quân Tốt — `CT-149..152`). `[2026-12-17 | antigravity | co-tuong-online]`
- Theo dõi đóng `CT-16` (SRS + Use case): phần SRS bản 1.0 và `CT-84` (`UC-07`) của Quỳnh đã xong, chờ Huy (`CT-80, 82, 83`) và Hùng (`CT-81, 85, 86`). `[2026-12-17 | antigravity | co-tuong-online]`

## Đã xong gần đây

- `CT-13` (`CT-69..CT-71`): Thiết lập Confluence space tài liệu dự án — **Done**. `[2026-12-12 | antigravity | co-tuong-online]`
- `CT-84` (con của `CT-16`): Viết đầy đủ đặc tả `UC-07` (`UC-07a` Lưu ván, `UC-07b` Tải/Xoá ván, `UC-07c` Replay & Xuất/Nhập file) trên Confluence `Use case` và chuyển Jira sang **Done**. `[2026-12-12 | antigravity | co-tuong-online]`
- Hoàn thiện trang Confluence `Đặc tả yêu cầu (SRS)` bản 1.0 đồng bộ với `ADR-001` và `CT-18`. `[2026-12-12 | antigravity | co-tuong-online]`
- Comment xác nhận review kiến trúc trên `CT-18` (Mục 5 `IRuleEngine`/`IBot`, quy ước `Stalemate` hết nước đi xử thua, Mục 7 danh sách 26 REST API cho `CT-92`). `[2026-12-12 | antigravity | co-tuong-online]`
- `CT-14` (`CT-72`, `CT-73`, `CT-74`, `CT-75`): Push nhánh `main`/`develop`, viết `CONTRIBUTING.md`, `.github/pull_request_template.md`, đồng bộ `README.md`/`.gitignore` theo ADR-001, bật Branch protection cho `main` (PR + 1 approval), kết nối GitHub for Atlassian và chuyển toàn bộ sang **Done**. `[2026-12-13 | antigravity | co-tuong-online]`

## Việc tiếp theo

1. Xác nhận khung solution `CoTuong.sln` + `CoTuong.Engine` (`CT-20` & `IRuleEngine` từ Huy/Đạt) đã đẩy lên nhánh `develop`.
2. Tạo nhánh `feature/CT-29-luat-quan-si` từ `develop`, cài đặt luật quân Sĩ (đi chéo 1 ô, giới hạn trong cung) + xUnit test (`CT-133..135`), mở PR nhờ Huy review.
3. Tạo nhánh `feature/CT-34-luat-quan-tot` từ `develop`, cài đặt luật quân Tốt (tiến 1 ô, qua sông được đi ngang, chặn lùi) + xUnit test (`CT-149..152`), mở PR nhờ Huy review.
4. Sprint 2 (23/12 – 29/12): Triển khai `CT-50` (Lưu ván) và `CT-51` (Tải/Xoá ván đã lưu) — Đạt review chéo.
5. Sprint 3 (30/12 – 05/01): Triển khai `CT-52` (Replay ván đấu) và `CT-17` (Báo cáo cuối kỳ + slide + video demo).

## Đang bị kẹt / cần Quỳnh quyết

- Kiểm tra lại trạng thái đồng bộ **GitHub for Atlassian** trong mục *Development* của project `CT` (hôm 13/12 popup callback bị dừng trước khi bấm bước *Connect* cuối cùng nên tab *Repositories* chưa hiện `C-T-ng-Online`), và xác nhận Huy đã gỡ quyền `jira-admins` tạm thời. `[2026-12-17 | antigravity | co-tuong-online]`
- Trang `nháp ĐẶC TẢ YÊU CẦU PHẦN MỀM (SRS)` của Hùng trên Confluence đang bị lệch phạm vi (Mobile App + Web Admin + Elo), cần thống nhất với nhóm chỉ dùng trang `Đặc tả yêu cầu (SRS)` chính thức. `[2026-12-12 | antigravity | co-tuong-online]`

## Lưu ý cho AI vào làm tiếp

- Repo code nằm ở `D:\QuanLyDuAnCNTT\co-tuong-online\co-tuong-online` (lồng thêm 1 cấp thư mục `co-tuong-online`).
- Trên máy Windows này, khi `git push` có thể gặp lỗi `schannel: SEC_E_UNTRUSTED_ROOT`; dùng `git -c http.sslBackend=openssl push ...` (không tắt SSL verify).
- Luôn tuân thủ quy ước commit `CT-xx: mô tả` và nhánh `feature/CT-xx-...` từ `develop` (không push thẳng vào `main` vì đã bật branch protection).
