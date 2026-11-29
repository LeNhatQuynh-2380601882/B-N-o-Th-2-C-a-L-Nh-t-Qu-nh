# Công nghệ đã dùng & ưu tiên

> Mỗi dòng có nhãn nguồn `[ngày | AI | dự án]` khi cập nhật.
> Cột "Trạng thái": ⭐ ưu tiên dùng · ✅ đã dùng ổn · 🧪 đang thử · ⛔ không dùng nữa

## Ngôn ngữ lập trình

| Công nghệ | Trạng thái | Dùng ở dự án | Ghi chú |
|---|---|---|---|
| C# (.NET 10.0) | ✅ | `tam-thai-tu-sport` | Ngôn ngữ backend chính cho đồ án Web `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Dart (SDK `^3.14.0`) | ✅ | `ten-app` | Ngôn ngữ chính của đồ án Flutter `[2026-11-29 | antigravity | ten-app]` |
| HTML5 / CSS3 / JavaScript (ES6+) | ✅ | `tam-thai-tu-sport` | Vanilla CSS, `localStorage`, giao diện client `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| SQL | ✅ | `tam-thai-tu-sport`, `crm-bao-hiem-nhan-tho-is017` | Thiết kế CSDL quan hệ chuẩn 3NF `[2026-11-29 | antigravity | global]` |
| Python (3.14) | 🧪 | `tam-thai-tu-sport` | Script tự động hóa & prototype chat mã hóa `[2026-11-29 | antigravity | tam-thai-tu-sport]` |

## Frontend

| Công nghệ | Trạng thái | Dùng ở dự án | Ghi chú |
|---|---|---|---|
| ASP.NET Core MVC / Razor Pages | ✅ | `tam-thai-tu-sport` | SSR Client & `Areas/Admin` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Vanilla CSS (CSS Variables) | ⭐ | `tam-thai-tu-sport` | Tự tùy biến dark theme & animation thay cho Bootstrap mặc định `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Flutter (`material_ui`, `cupertino_icons`) | 🧪 | `ten-app` | Đồ án di động đa nền tảng `[2026-11-29 | antigravity | ten-app]` |
| Bootstrap & jQuery / jQuery Validation | ✅ | `tam-thai-tu-sport` | Dùng kèm template & validate form `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Chart.js (`4.4.0`), BoxIcons (`2.1.4`), Google Fonts | ✅ | `tam-thai-tu-sport` | Biểu đồ doanh thu, icon, font `Inter` & `Barlow Condensed` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |

## Backend

| Công nghệ | Trạng thái | Dùng ở dự án | Ghi chú |
|---|---|---|---|
| ASP.NET Core 10.0 MVC | ✅ | `tam-thai-tu-sport` | Framework backend chính `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Entity Framework Core (`10.0.8`) | ✅ | `tam-thai-tu-sport` | ORM, migration, Transaction + `EnableRetryOnFailure` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| ASP.NET Core Identity (`10.0.8`) | ✅ | `tam-thai-tu-sport` | Auth, hash mật khẩu, lockout, phân quyền Role `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| ASP.NET Core SignalR | ✅ | `tam-thai-tu-sport` | Chat real-time `/chatHub` `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| MoMo Payment API (Sandbox) | ✅ | `tam-thai-tu-sport` | Tạo link thanh toán, `MoMoReturn` & `MoMoIpn`, HMAC-SHA256 `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Flask + `pycryptodome` / `cryptography` | 🧪 | `tam-thai-tu-sport` | Prototype chat mã hóa AES-RSA / DH-AES độc lập `[2026-11-29 | antigravity | tam-thai-tu-sport]` |

## Database & lưu trữ

| Công nghệ | Trạng thái | Dùng ở dự án | Ghi chú |
|---|---|---|---|
| Microsoft SQL Server (`localdb`) | ✅ | `tam-thai-tu-sport` | CSDL chính cho đồ án .NET `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| `localStorage` | ✅ | `tam-thai-tu-sport` | Lưu tạm giỏ hàng/wishlist client-side `[2026-11-29 | antigravity | tam-thai-tu-sport]` |

## Deploy & hạ tầng

| Công nghệ | Trạng thái | Dùng ở dự án | Ghi chú |
|---|---|---|---|
| Git / GitHub | ⭐ | Mọi dự án | Lưu mã nguồn, quy trình Issue/Branch/PR và Não Thứ 2 `[2026-11-29 | antigravity | global]` |

## AI / API & Công cụ phân tích

| Công nghệ | Trạng thái | Dùng ở dự án | Ghi chú |
|---|---|---|---|
| Google ML Kit, Google Generative AI, Dart OpenAI, STT/TTS, OpenCV Dart | 🧪 | Bài giữa kỳ Chủ đề 12 (`ten-app`) | Các module AI mobile nhóm 5 người `[2026-11-29 | antigravity | ten-app]` |
| StarUML, PlantUML | ✅ | `crm-bao-hiem-nhan-tho-is017` | Mô hình hóa UML (ERD, Activity, Sequence) theo IDIC `[2026-11-29 | gemini | crm-bao-hiem-nhan-tho-is017]` |
| Gemini API (cấu hình trong `appsettings.json`) | 🧪 | `tam-thai-tu-sport` | Đã khai báo cấu hình nhưng chưa gắn vào code nghiệp vụ `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| AI tạo ảnh & video (Storyboard / Video ngắn 9:16) | 🧪 | `paper-layered-art-asmr` | Đang lên concept, chưa chốt tool tạo ảnh/video cụ thể `[2026-11-29 | chatgpt | paper-layered-art-asmr]` |

## Công nghệ đã thử nhưng bỏ / chưa dùng (và lý do)

| Công nghệ | Ngày ghi nhận | Lý do |
|---|---|---|
| TensorFlow Lite Flutter | 2026-11-25 | Không dùng trong bài giữa kỳ Chủ đề 12 (`ten-app`) `[2026-11-29 | antigravity | ten-app]` |
| LangChain Dart | 2026-11-25 | Không dùng trong bài giữa kỳ Chủ đề 12 (`ten-app`) `[2026-11-29 | antigravity | ten-app]` |
| `AutoMapper`, `ClosedXML`, `MailKit`, `SixLabors.ImageSharp` | 2026-06-23 | Khai báo NuGet trong `TamThaiTuSport.csproj` nhưng chưa sử dụng thực tế `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
