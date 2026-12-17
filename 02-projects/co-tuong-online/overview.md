# Tổng quan dự án: Co Tuong Online (MAN104)

## Thông tin chung

- **Tên dự án:** Co Tuong Online (`co-tuong-online`) — Đồ án môn MAN104 Quản lý dự án CNTT, nhóm **SpaceX Team** (6 thành viên) `[2026-12-17 | antigravity | co-tuong-online]`
- **Mô tả 1 câu:** Web game Cờ Tướng Online thời gian thực (client-server, server là nguồn sự thật) hỗ trợ đánh qua mạng có đồng hồ, phòng chơi & mời bạn, lưu/tải/replay ván cờ, chat text/video P2P và chơi với máy AI 3 cấp độ. `[2026-12-17 | antigravity | co-tuong-online]`
- **Mục tiêu:** Hoàn thành đầy đủ 7 chức năng đề bài theo quy trình Scrum/Agile trên Jira + Confluence (Sprint 0 → Sprint 3, từ 10/12/2026 đến 05/01/2027). `[2026-12-17 | antigravity | co-tuong-online]`
- **Vai trò của Quỳnh:** PM/BA (cùng Huy), quản lý Confluence & Git repo, Dev luật quân Sĩ (`CT-29`) và Tốt (`CT-34`), Dev tính năng Lưu/Load/Replay/Xuất-Nhập ván cờ (`E7 / CT-8`), viết báo cáo cuối kỳ + slide + video demo (`CT-17`). Tổng phân công: 25 SP (S0: 7, S1: 4, S2: 6, S3: 8). `[2026-12-17 | antigravity | co-tuong-online]`
- **Người dùng đích:** Người chơi cờ tướng trên trình duyệt web (Chrome/Edge bản mới, hỗ trợ màn hình nhỏ). `[2026-12-17 | antigravity | co-tuong-online]`
- **Ngày bắt đầu:** 2026-12-09 (Kickoff; Sprint 0: 10/12 – 15/12/2026) `[2026-12-17 | antigravity | co-tuong-online]`
- **Trạng thái:** 🟢 đang làm
- **Link repo:** `https://github.com/LeNhatQuynh-2380601882/C-T-ng-Online` (local: `D:\QuanLyDuAnCNTT\co-tuong-online\co-tuong-online`) `[2026-12-17 | antigravity | co-tuong-online]`
- **Link Jira / Confluence:**
  - Confluence: `https://cotuong-spacex.atlassian.net/wiki/spaces/CT/overview`
  - Jira Board: `https://cotuong-spacex.atlassian.net/jira/software/projects/CT/boards/4` `[2026-12-17 | antigravity | co-tuong-online]`
- **Link demo / production:** Chưa deploy (dự kiến Vercel/Netlify cho Web, Azure App Service/Render cho API, Azure SQL cho DB). `[2026-12-17 | antigravity | co-tuong-online]`

## Phạm vi

- **Có làm (7 chức năng chính):**
  1. `FR-01` (`E2 / CT-3`): Đăng ký, đăng nhập (JWT, BCrypt), quên/đặt lại mật khẩu, hồ sơ cá nhân.
  2. `FR-02` (`E4 / CT-5`): Tạo phòng, sảnh danh sách phòng realtime, chỉnh cài đặt/đóng phòng/kick.
  3. `FR-03` (`E5 / CT-6`): Tham gia phòng (Người chơi / Người xem), kết bạn, mời bạn vào phòng.
  4. `FR-04` (`E3 / CT-4`, `E6 / CT-7`): Đánh cờ online đúng luật (7 quân + lộ mặt tướng + chiếu/chiếu bí/hết nước đi xử thua), đồng hồ đồng bộ server, mất kết nối giữ ván 60s.
  5. `FR-05` (`E7 / CT-8`): Lưu ván đang chơi (FEN), tải lại/xoá ván đã lưu, xem lại (replay) lịch sử đấu, xuất/nhập file (Backlog).
  6. `FR-06` (`E8 / CT-9`): Chat text qua `ChatHub` (tối đa 500 ký tự) và gọi video P2P bằng WebRTC.
  7. `FR-07` (`E9 / CT-10`): Đánh với máy AI (Minimax + Alpha-Beta) 3 cấp độ (Easy 0,5s / Medium 1,5s / Hard 3s). `[2026-12-17 | antigravity | co-tuong-online]`
- **Không làm (để tránh lan man):** Luật lặp nước, chiếu dai (chỉ hỗ trợ cầu hoà thủ công); ứng dụng Mobile native; bảng xếp hạng Elo / Web Admin. `[2026-12-17 | antigravity | co-tuong-online]`

## Công nghệ dùng trong dự án

| Công nghệ | Vai trò | Lý do chọn |
|---|---|---|
| React + Vite, Axios, `@microsoft/signalr` | Frontend (`CoTuong.Web`) | Nhẹ, tách biệt với backend API, hỗ trợ kết nối SignalR realtime `[2026-12-17 | antigravity | co-tuong-online]` |
| ASP.NET Core Web API (.NET 8), JWT Bearer, SignalR, Swagger | Backend (`CoTuong.Api`) | Chốt theo `ADR-001` phương án B; tích hợp sẵn SignalR cho `GameHub` & `ChatHub` `[2026-12-17 | antigravity | co-tuong-online]` |
| C# Class Library + xUnit | Engine luật cờ & AI (`CoTuong.Engine`, `CoTuong.Engine.Tests`) | Không phụ thuộc Web/CSDL, dễ chia code luật từng quân song song và test độc lập `[2026-12-17 | antigravity | co-tuong-online]` |
| EF Core Code-First + SQL Server | Lưu trữ dữ liệu (`CoTuong.Data`) | Quen thuộc với nhóm .NET, dùng `dotnet ef migrations` quản lý schema `[2026-12-17 | antigravity | co-tuong-online]` |
| WebRTC + STUN công cộng | Chat video P2P | Media đi trực tiếp giữa 2 trình duyệt, giảm tải server; signaling qua `ChatHub` `[2026-12-17 | antigravity | co-tuong-online]` |
| Jira & Confluence (Atlassian Cloud) | Quản lý Sprint, Backlog, SRS, ADR, Use Case | Chuẩn quản lý dự án môn MAN104 `[2026-12-17 | antigravity | co-tuong-online]` |

## Cấu trúc thư mục dự án (định hướng theo CT-18)

```text
CoTuong.sln
  src/
    CoTuong.Api/          Controllers/, Hubs/, Services/, Dtos/, Program.cs
    CoTuong.Engine/       Board/, Rules/, Notation/ (FEN), Ai/
    CoTuong.Data/         Entities/, Configurations/, Migrations/, CoTuongDbContext.cs
  tests/
    CoTuong.Engine.Tests/
  web/
    CoTuong.Web/          src/api/, src/hubs/, src/pages/, src/components/board/
  .github/pull_request_template.md
  CONTRIBUTING.md
  README.md
```

## Biến môi trường (chỉ tên, không giá trị)

| Tên biến | Dùng cho |
|---|---|
| `ConnectionStrings__DefaultConnection` | Chuỗi kết nối SQL Server / LocalDB / Azure SQL `[2026-12-17 | antigravity | co-tuong-online]` |
| `Jwt__SecretKey`, `Jwt__Issuer`, `Jwt__Audience` | Ký và xác thực JWT Bearer (hết hạn 1 ngày) `[2026-12-17 | antigravity | co-tuong-online]` |
| `VITE_API_BASE_URL` | Địa chỉ backend API cho `CoTuong.Web` `[2026-12-17 | antigravity | co-tuong-online]` |

## Quy tắc riêng của dự án

- Nhánh làm việc theo Jira: `main` (bảo vệ: PR + tối thiểu 1 approval), `develop` (tích hợp), `feature/CT-xx-ten-ngan`, `fix/CT-xx-ten-ngan`, `docs/CT-xx-ten-ngan`. `[2026-12-17 | antigravity | co-tuong-online]`
- Commit message bắt buộc mở đầu bằng mã Jira: `CT-xx: mô tả ngắn gọn` (để liên kết GitHub for Atlassian). `[2026-12-17 | antigravity | co-tuong-online]`
- Review chéo: code luật quân của Quỳnh do **Huy** review; code Lưu/Load (`SavedGames`) của Quỳnh do **Đạt** review. `[2026-12-17 | antigravity | co-tuong-online]`
- Quy tắc phụ thuộc: `CoTuong.Engine` không tham chiếu project nào; `CoTuong.Data` không tham chiếu Engine (lưu bàn cờ dạng FEN); Controller/Hub chỉ gọi Service. `[2026-12-17 | antigravity | co-tuong-online]`

## AI tham gia dự án

| AI | Vai trò trong dự án |
|---|---|
| `antigravity` | Rà soát Jira/Confluence, viết SRS 1.0 & đặc tả `UC-07` (`CT-84`), review kiến trúc `CT-18`, chuẩn hoá Git repo/`CONTRIBUTING.md`/PR template/Branch protection (`CT-14`) `[2026-12-17 | antigravity | co-tuong-online]` |
