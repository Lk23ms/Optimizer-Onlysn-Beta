# PROJECT_STATUS (cập nhật 2026-12-01)

## Đã kiểm chứng (chạy thật trong môi trường Linux của phiên làm việc)
- Rust `onlysn-net`: `cargo test` 12 pass, `cargo build --release` OK, CLI `version/ping/dns/bench` chạy; ping/DNS loopback đúng.
- Python (không cần Qt): 8 module test pass (catalog, config, net_advice, pagefile_plan, backend client, net tool, prank, updates), gồm test client JSON-lines với backend giả.
- `config/tweaks.json` qua test schema (22 tweak, không placebo, source đầy đủ). Biên dịch Python OK; không có tên chưa định nghĩa (kiểm bằng AST).

## CHƯA kiểm chứng (cần máy Windows)
- **C# `Onlysn.Backend` chưa được `dotnet build` trong phiên này** (môi trường không có .NET SDK). Phần mới thêm: `Core/Live.cs`, `RequireExisting` (Ops/TweakEngine), sửa GUID GPU trong `SysInfo.cs`. Phần cũ do phiên trước viết, cũng chưa có bằng chứng build trong phiên này.
- **UI PySide6 chưa chạy lần nào** (không có PySide6/GUI ở đây): mới kiểm cú pháp. Cần `check.bat` + `run.bat` trên Windows.
- Mọi thao tác ghi registry/service/pagefile/DNS/cleanup chưa chạy trên Windows thật; chưa kiểm backup/restore thực tế.
- `build.bat`/`package.bat`/PyInstaller chưa chạy. Chưa có file EXE.
- Pagefile `?:\pagefile.sys` = System Managed dựa trên hành vi Windows đã biết, cần xác nhận sau reboot.

## Hạn chế đã biết
- Ngôn ngữ: chỉ điều hướng được dịch EN/VI; nội dung còn lại tiếng Việt.
- Startup Behavior = chọn trang mở đầu (không có "chạy cùng Windows").
- Test tốc độ dùng HTTP thuần (không TLS).
- Không có video tham khảo giao diện trong workspace; UI dựa trên mô tả (dark, tím neon, đỏ nhấn).

## Quyết định kiến trúc
- Giữ kiến trúc phiên trước: C# tiến trình sống lâu (JSON lines) + Rust CLI một lần + Python UI. Catalog dữ liệu `config/tweaks.json` là nguồn duy nhất.
- Sự cố: phiên này đã ghi đè nhầm `main.rs`, `Cargo.toml`, `config/tweaks.json` của phiên trước (không có git); đã dựng lại tương thích với schema/test hiện có. Bản C# song song viết nhầm được bỏ, không nằm trong project.

## Lệnh build gần nhất
`cargo test --offline` ; `cargo build --release --offline` ; `python -m unittest` (trong `tests/`)

## Việc tiếp theo
1. Trên Windows: `setup.bat` → `check.bat` → sửa lỗi biên dịch C# nếu có.
2. `run.bat` kiểm tra từng trang; thử Apply/Undo từng tweak trên máy ảo.
3. `package.bat`.
