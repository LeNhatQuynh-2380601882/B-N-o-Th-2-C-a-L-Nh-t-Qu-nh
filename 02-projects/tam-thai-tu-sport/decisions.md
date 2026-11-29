# Nhật ký quyết định: Tam Thái Tử Sport (`tam-thai-tu-sport`)

### #001: Kiến trúc MVC SSR + Area Admin + SQL Server EF Core
- **Ngày / AI:** [2026-06-09 | quynh] (ghi nhận bởi `[2026-11-29 | antigravity]`)
- **Quyết định:** Dùng ASP.NET Core 10.0 MVC tách `Areas/Admin/` (`[Authorize(Roles = "Admin,NhanVien")]`), `AppDbContext` kế thừa `IdentityDbContext<AppUser>`, auto-migrate + `DbSeeder.SeedAsync` khi khởi động.
- **Trạng thái:** Hiệu lực

### #002: Giỏ hàng `localStorage` + Transaction checkout + MoMo 2 kênh
- **Ngày / AI:** [2026-06-23 | quynh] (ghi nhận bởi `[2026-11-29 | antigravity]`)
- **Quyết định:** Lưu giỏ hàng/wishlist ở `localStorage` (`ttt_cart`, `ttt_wishlist`); khi POST checkout server đọc `cartJson`, kiểm tra tồn kho và tính lại giá trong Transaction (`EnableRetryOnFailure(3)`); MoMo dùng cả `MoMoReturn` (GET) và `MoMoIpn` (POST) với HMAC-SHA256 `FixedTimeEquals` và hoàn tồn kho nếu hủy/lỗi.
- **Trạng thái:** Hiệu lực

### #003: Tách từng dự án ổ D thành repo Private độc lập
- **Ngày / AI:** [2026-11-29 | antigravity]
- **Bối cảnh:** Trên ổ D có nhiều dự án và thư mục tài liệu; cần đưa code lên Git mà không chồng đè.
- **Quyết định:** Tách riêng `du-an-100-ti` và `Thuc-Hanh-Lap-Trinh-Web` thành các repo Private độc lập với `.gitignore` loại trừ `.vs/`, `bin/`, `obj/`, `packages/`, `.zip`, `.rar`, `.mp4`, `.pdf`.
- **Trạng thái:** Hiệu lực
