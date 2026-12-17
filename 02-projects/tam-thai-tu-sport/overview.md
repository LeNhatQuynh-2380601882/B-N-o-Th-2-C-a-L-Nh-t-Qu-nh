# Tổng quan dự án: Tam Thái Tử Sport (`tam-thai-tu-sport`)

## Thông tin chung

- **Tên dự án:** Tam Thái Tử Sport (`TamThaiTuSport`)
- **Mô tả 1 câu:** Website thương mại điện tử bán đồ thể thao xây dựng bằng ASP.NET Core 10.0 MVC, tích hợp giỏ hàng, thanh toán MoMo Sandbox, chat thời gian thực SignalR và trang quản trị Admin.
- **Mục tiêu:** Đồ án/bài tập môn Lập trình Web (kèm tài liệu vấn đáp `gợi_ý_vấn_đáp_code.txt`, `file.txt` và comment `CHUYÊN ĐỀ PHẢN BIỆN`).
- **Người dùng đích:** `Customer` (mua hàng, giỏ hàng, wishlist, thanh toán, chat hỗ trợ), `NhanVien` và `Admin` (quản lý sản phẩm, danh mục, đơn hàng, khách hàng, coupon, báo cáo doanh thu, trực chat).
- **Ngày bắt đầu:** 2026-06-09 (migration `InitialCreate`; commit đầu `2026-06-19`)
- **Trạng thái:** 🟢 đang làm (chức năng cốt lõi đã chạy; local `main` đang đi trước `origin/main` 2 commit và còn chỉnh sửa cục bộ chưa commit; một số NuGet/config khai báo sẵn chưa gắn nghiệp vụ)
- **Link repo:** https://github.com/LeNhatQuynh-2380601882/WebTheThaoTongHop.git
- **Link demo / production:** Local `http://localhost:5088` / `https://localhost:7134`

## Phạm vi

- **Có làm:** Cửa hàng bán đồ thể thao (MVC SSR), giỏ hàng/wishlist (`localStorage`), đặt hàng Transaction + kiểm tra tồn kho, thanh toán MoMo Sandbox (`MoMoReturn` & `MoMoIpn`), Identity phân quyền 3 role, SignalR chat real-time (`/chatHub`), Admin Dashboard/Reports (Chart.js).
- **Không làm / chưa hoàn tất:** Chưa tích hợp prototype chat mã hóa Python (`chat người dung với admin/`) vào web .NET; chưa triển khai code cho 4 NuGet (`AutoMapper`, `ClosedXML`, `MailKit`, `SixLabors.ImageSharp`) và cấu hình `Gemini` trong `appsettings.json`.
- **Ghi chú tách repo:** Trong cùng phiên rà soát ổ D có tách riêng 2 repo Private khác (`du-an-100-ti` và `Thuc-Hanh-Lap-Trinh-Web`), không gộp chung vào repo này `[2026-11-29 | antigravity | tam-thai-tu-sport]`.

## Công nghệ dùng trong dự án

| Công nghệ | Vai trò | Lý do chọn |
|---|---|---|
| C# (.NET 10.0) / ASP.NET Core 10.0 MVC & Razor Pages | Backend & SSR Web (`Controllers/`, `Areas/Admin/`) | Framework chính của đồ án Web `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Entity Framework Core 10.0.8 + SQL Server (`localdb`) | ORM 13 bảng, migration, retry policy & transaction | Quản lý dữ liệu quan hệ & đặt hàng an toàn `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| ASP.NET Core Identity 10.0.8 | Đăng nhập, hash mật khẩu, lockout, phân quyền 3 role | Bảo mật & phân quyền sẵn có trong .NET `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| ASP.NET Core SignalR | Chat thời gian thực khách hàng – Admin (`/chatHub`) | Hỗ trợ trực tuyến real-time `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| MoMo Payment API (Sandbox) + HMAC-SHA256 | Tạo link thanh toán, xử lý Return & IPN webhook | Tích hợp cổng thanh toán thực tế `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| HTML5 / Vanilla CSS (Variables) / JS (ES6+) / Bootstrap / jQuery | UI dark theme (`#0f172a` / `#1e293b`, nhấn `#f97316`), giỏ hàng `localStorage` | Tùy biến giao diện hiện đại theo sở thích `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Chart.js (`4.4.0`), BoxIcons (`2.1.4`), Google Fonts (`Inter`, `Barlow Condensed`) | Biểu đồ doanh thu, icon, typography | Hiển thị trực quan báo cáo & UI `[2026-11-29 | antigravity | tam-thai-tu-sport]` |
| Python (`Flask`, `pycryptodome`, `cryptography`, `socket`) | Prototype chat mã hóa AES-RSA / DH-AES độc lập | Thử nghiệm riêng trong `chat người dung với admin/`, chưa tích hợp vào web .NET `[2026-11-29 | antigravity | tam-thai-tu-sport]` |

## Cấu trúc thư mục dự án

```text
TamThaiTuSport/
├── Areas/Admin/
│   ├── Controllers/        # Categories, Chat, Coupons, Customers, Dashboard, Orders, Products, Reports
│   └── Views/              # Giao diện quản trị + Shared/_Layout.cshtml
├── Controllers/            # Auth, Cart, ChatApi, Home, Payment, Product, Profile
├── Data/                   # AppDbContext.cs (13 DbSet), DbSeeder.cs
├── Hubs/                   # ChatHub.cs (SignalR /chatHub)
├── Migrations/             # 20260609140100_InitialCreate, 20260614040832_AddChatMessage
├── Models/
│   ├── Domain/             # AppUser, Category, ChatMessage, Coupon, ImportReceipt, Order, OrderDetail, Product, Review, UserExtensions
│   └── ViewModels/         # ViewModels.cs
├── Services/               # MoMoService.cs
├── Views/                  # Auth, Cart, Home, Product, Profile, Shared/_Layout.cshtml
├── wwwroot/                # css/ (admin, auth, chat-widget, home, navbar, products, site), js/site.js, lib/, uploads/products/
├── chat người dung với admin/ # Prototype Python Flask (aes_rsa_chat, dh_aes_chat) chạy độc lập
├── Program.cs
├── TamThaiTuSport.csproj / .sln / .slnx
├── appsettings.json / appsettings.Development.json
├── file.txt / gợi_ý_vấn_đáp_code.txt
└── momo_debug.log          # Log local (đã được .gitignore loại trừ)
```

## Biến môi trường (chỉ tên, không giá trị)

| Tên biến / khóa cấu hình | Dùng cho |
|---|---|
| `ASPNETCORE_ENVIRONMENT` | Môi trường chạy ASP.NET Core (`launchSettings.json`) |
| `ConnectionStrings:DefaultConnection` | Chuỗi kết nối SQL Server (`appsettings.json`) |
| `MoMoSettings:PartnerCode`, `AccessKey`, `SecretKey`, `ApiEndpoint`, `ReturnUrl`, `NotifyUrl` | Cấu hình MoMo Sandbox (`appsettings.json`) |
| `Gemini:ApiKey`, `Gemini:Model` | Cấu hình thử nghiệm Gemini API (`appsettings.json`) |
| `AppSettings:SiteName`, `SiteDescription`, `AdminEmail`, `UploadPath`, `MaxFileSize` | Cấu hình ứng dụng (`appsettings.json`) |

## Quy tắc riêng của dự án

- Giữ đầy đủ comment `CHUYÊN ĐỀ PHẢN BIỆN` và tài liệu giải thích luồng xử lý bằng tiếng Việt để phục vụ vấn đáp.
- Key `localStorage` dùng tiền tố `ttt_` (`ttt_cart`, `ttt_wishlist`); URL route tiếng Việt (`/san-pham`, `/khuyen-mai`, `/gio-hang`, `/thanh-toan`).

## AI tham gia dự án

| AI | Vai trò trong dự án |
|---|---|
| `antigravity` | Quét ổ D kiểm tra trạng thái Git, tách & push 2 repo Private (`du-an-100-ti`, `Thuc-Hanh-Lap-Trinh-Web`), dọn token remote URL, phân tích chi tiết kiến trúc và đối soát trạng thái Git `TamThaiTuSport` `[2026-11-29 | antigravity | tam-thai-tu-sport]`, `[2026-12-17 | antigravity | tam-thai-tu-sport]` |