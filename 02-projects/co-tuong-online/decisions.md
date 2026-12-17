# Nhật ký quyết định: Co Tuong Online (MAN104)

> Ghi mỗi quyết định kiến trúc, công nghệ, hướng đi quan trọng. Chỉ **thêm mới**, không sửa dòng cũ.
> Nếu quyết định bị đảo ngược, thêm quyết định mới và đánh dấu quyết định cũ `Bị thay thế bởi #N`.

### #001: Chốt stack .NET 8 + SignalR + React/Vite (ADR-001 phương án B)
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Bối cảnh:** Repo ban đầu (`README.md` cũ) ghi Node.js + Express + Socket.IO, khác với định hướng mới của nhóm.
- **Các lựa chọn:** A (Node.js + Socket.IO), B (ASP.NET Core .NET 8 Web API + SignalR + React/Vite + EF Core + SQL Server).
- **Quyết định:** Theo `ADR-001` phương án B và thiết kế kiến trúc `CT-18`; đồng bộ lại `README.md` và `.gitignore` trong repo GitHub.
- **Lý do:** Tận dụng thế mạnh C#/.NET của nhóm, tách riêng `CoTuong.Engine` làm class library dễ test bằng xUnit và chạy AI Alpha-Beta hiệu năng cao.
- **Hệ quả:** Cần cấu trúc multi-project (`CoTuong.Api`, `CoTuong.Engine`, `CoTuong.Data`, `CoTuong.Web`).
- **Trạng thái:** Hiệu lực

---

### #002: Giao diện `IRuleEngine` và quy ước `Stalemate` (hết nước đi = xử thua)
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Bối cảnh:** Cần chốt hợp đồng `CoTuong.Engine` trước Sprint 1 để Huy, Đạt, Quỳnh, Hùng chia code luật từng quân song song và thống nhất điều kiện kết thúc ván.
- **Các lựa chọn:** Xử hoà như cờ vua hoặc xử thua theo luật cờ tướng; có/không xử lý luật lặp nước/chiếu dai.
- **Quyết định:** Xác nhận toạ độ `x=0..8, y=0..9` (hàng 0 phía Đỏ), chuẩn chuỗi FEN, interface `IRuleEngine` (`FromFen`, `ToFen`, `GetLegalMoves`, `Validate`, `Apply`, `GetStatus`); bên hết nước đi hợp lệ (`Stalemate`/`NoLegalMoves`) bị xử thua; luật lặp nước/chiếu dai ngoài phạm vi đồ án (chỉ cầu hoà thủ công).
- **Lý do:** Đúng luật cờ tướng truyền thống và vừa tầm thời gian đồ án 4 tuần.
- **Hệ quả:** Đã đồng bộ vào trang Confluence `Đặc tả yêu cầu (SRS)` và xác nhận trên Jira `CT-18`.
- **Trạng thái:** Hiệu lực

---

### #003: Quy trình Git + Jira cho dự án nhóm (CT-14)
- **Ngày / AI:** [2026-12-12 | antigravity]
- **Bối cảnh:** Nhóm 6 người làm song song trên nhiều Epic/Story trong 4 Sprint, cần liên kết commit/PR tự động với Jira.
- **Các lựa chọn:** Push tự do vào `main` vs phân nhánh `main`/`develop`/`feature/CT-xx-...` có bảo vệ `main`.
- **Quyết định:** Khóa `main` bằng Branch protection (PR + tối thiểu 1 approval), tích hợp trên `develop`, bắt buộc commit `CT-xx: mô tả` và dùng PR template + `CONTRIBUTING.md`.
- **Lý do:** Đạt đủ Acceptance Criteria của `CT-14`, tránh ghi đè code nhau và hỗ trợ app GitHub for Atlassian.
- **Hệ quả:** Mọi thay đổi lên `main` phải qua PR và có ít nhất 1 reviewer approve.
- **Trạng thái:** Hiệu lực
