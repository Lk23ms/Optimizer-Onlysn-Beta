# ONLYSN STUDIO

Bộ công cụ tối ưu Windows 10/11 x64 + Discord Prank Tools (chỉ mô phỏng cục bộ).
Python/PySide6 (UI) · C# .NET 10 (thao tác Windows) · Rust (network diagnostics, micro-benchmark). Giấy phép GPL-3.0.

## 1. Tính năng
- **Dashboard**: CPU, RAM, GPU, Disk, Windows, nhiệt độ CPU (nếu phần cứng cung cấp), Network, cấu hình máy — số liệu thật.
- **Optimizer**: 22 tweak có căn cứ (Performance, Gaming, Privacy, UX/Animation, Network), mỗi tweak có cơ chế, lợi ích, rủi ro, build tương thích, trạng thái thực, Apply/Restore/Default; tab Services (phân loại, gợi ý).
- **Registry**: scan hiện tại vs đề xuất, áp dụng từng tweak, backup tự động, Undo, Restore All, xuất/nhập backup.
- **Network**: Gaming Network (đo → đề xuất → áp dụng từng mục → đo lại → so sánh), Ping/Jitter/Packet loss (TCP RTT), so sánh DNS, Download/Upload, thông tin adapter.
- **RAM Manager**: đề xuất Pagefile theo RAM, commit đỉnh, crash dump, dung lượng ổ; System Managed / Custom / Disable (có chặn điều kiện); Restore Default.
- **System Tools**: Startup, Processes, Services, Disk Cleanup, Power Plan, System Info, Hardware Monitor, Windows Version.
- **Discord Tools**: Fake Terminal, Profile Preview, Fake Notification, Fake System Scan, Prank Screen (ESC thoát). Không kết nối Discord.
- **Settings**: theme (neon-purple/crimson), ngôn ngữ, startup page, animation, logging, backup location, check updates, About.

## 2. Yêu cầu phần cứng
Windows 10 (build 10240+) hoặc 11 x64, RAM ≥ 4 GB, ~1 GB trống (build) / ~250 MB (bản portable).

## 3. Yêu cầu phần mềm (chỉ để build từ source)
Python 3.10+, .NET SDK 10, Rust (cargo) stable. **Bản portable không cần cài gì.**

## 4–6. Cài đặt từ đầu & dependency
```bat
git clone <repo> ONLYSN-STUDIO && cd ONLYSN-STUDIO
setup.bat
```
`setup.bat` kiểm tra Python/.NET/Rust (đề nghị cài bằng `winget` nếu thiếu), tạo `.venv`, cài `requirements.txt`.
Cài tay nếu cần:
```powershell
winget install -e --id Python.Python.3.12
winget install -e --id Microsoft.DotNet.SDK.10
winget install -e --id Rustlang.Rustup ; rustup default stable
```

## 7. Chạy từ source
```bat
build.bat
run.bat
```

## 8–9. Build EXE & bản portable
```bat
build.bat /portable     :: dist\ONLYSN-STUDIO\ONLYSN-STUDIO.exe
package.bat             :: Release\ONLYSN-STUDIO-portable.zip
```
Giải nén zip ở bất kỳ đâu và chạy `ONLYSN-STUDIO.exe`.

## 10. Chạy quyền Administrator
Nhiều tweak (HKLM, service, pagefile, DNS) cần Administrator. Cách 1: nút **Chạy lại với quyền Administrator** trên banner. Cách 2:
```powershell
Start-Process .\ONLYSN-STUDIO.exe -Verb RunAs
```
Chạy source: mở CMD "Run as administrator" rồi `run.bat`.

## 11. Lỗi thường gặp
| Triệu chứng | Cách xử lý |
|---|---|
| "Không khởi động được backend C#" | Chạy `build.bat`; kiểm tra `build\runtime\backend\Onlysn.Backend.exe` |
| Tweak bị khóa / "cần Administrator" | Xem mục 10 |
| "Chưa có onlysn-net" | `build.bat` (cần Rust) |
| Restore Point thất bại | System Protection đang tắt hoặc Windows giới hạn 1 điểm/24 giờ |
| Test download/upload lỗi | URL phải là `http://` (client không có TLS); đổi URL trong Settings |
| Nhiệt độ CPU "N/A" | Phần cứng/driver không công khai cảm biến ACPI qua Windows |
| Pagefile đổi nhưng chưa thấy | Cần khởi động lại |

## 12. Backup & Restore
Mỗi lần ghi tự tạo backup (trạng thái trước đó). Registry → *Lịch sử / Backup*: **Undo** từng mục, **Restore All**, **Xuất/Nhập** JSON. Thư mục mặc định `%ProgramData%\ONLYSN STUDIO\backups` (đổi trong Settings). Nên tạo Windows Restore Point trước lần chỉnh sửa đầu tiên (ứng dụng sẽ hỏi). Disk Cleanup và kết thúc process **không** hoàn tác được.

## 13. Cập nhật phiên bản
```bat
git pull
setup.bat
package.bat
```
Settings → *Check Updates* đọc JSON `{"version":"x.y.z","url":"..."}` từ URL bạn cấu hình; không tự cài.

## Kiểm thử
`check.bat` chạy: cấu trúc, unit test Python, `cargo test`, `dotnet build`, biên dịch Python, IPC smoke. Xem `PROJECT_STATUS.md` để biết cái gì đã/chưa được kiểm chứng.

## Tài liệu
`docs/ARCHITECTURE.md`, `docs/RESEARCH.md` (optimizerDuck, giấy phép, tweak bị loại).
