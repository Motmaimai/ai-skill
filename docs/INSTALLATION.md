# Cài đặt trên Windows

Dùng tài khoản thông thường. Kiểm tra [tương thích](COMPATIBILITY.md) và xem trước các đường dẫn đích.

```powershell
.\scripts\install.ps1 -Platform All -DryRun
.\scripts\install.ps1 -Platform Codex
.\scripts\install.ps1 -Platform Claude -Skill project-detection,website-seo
.\scripts\install.ps1 -WithContextMode -WithRTK -DryRun
```

Chọn `All`, `Codex` hoặc `Claude`. Bỏ `-Skill` để đồng bộ toàn bộ Skill hiện có trong source. Khi chỉ định `-Skill`, installer giữ các Skill đã cài ngoài danh sách. Cài đặt conflict nếu đường dẫn Skill tồn tại với dữ liệu chưa được quản lý. Hướng dẫn global được chèn bằng một managed block UTF-8. Mở phiên CLI mới sau khi cài.

`-UserRoot <path>` đặt cả hai cây đích và state bên dưới một thư mục riêng, bỏ qua biến môi trường tùy biến của CLI. Khi sử dụng profile thật, giữ nguyên `CODEX_HOME` và `CLAUDE_CONFIG_DIR` trong các lần quản lý tiếp theo.

`-WithContextMode` và `-WithRTK` hiển thị hướng dẫn setup upstream. Có thể bật chỉ dẫn bằng `config/toolkit.json`. Cài package, bật plugin và xác nhận hook là các bước chủ động trong [hướng dẫn Context Mode](../integrations/context-mode/README.md) và [hướng dẫn RTK](../integrations/rtk/README.md).

## Cập nhật, sao lưu và gỡ

```powershell
.\scripts\backup.ps1 -Platform All
.\scripts\update.ps1 -DryRun
.\scripts\update.ps1
.\scripts\sync.ps1 -Platform Codex -Skill project-detection
.\scripts\rollback.ps1 -BackupId <id> -DryRun
.\scripts\rollback.ps1 -BackupId <id>
.\scripts\uninstall.ps1 -Platform All -DryRun
.\scripts\uninstall.ps1 -Platform All
```

Cập nhật source từ bản phát hành đã duyệt trước khi chạy `update.ps1`. `update.ps1` và `sync.ps1` đồng bộ source hiện tại. Đồng bộ toàn bộ sẽ gỡ các file toolkit đã cài mà bản mới đã loại bỏ. Mỗi thay đổi tạo một checkpoint trước khi ghi, hiển thị ID dùng cho rollback. Checkpoint lưu nội dung toolkit quản lý, vì vậy rollback giữ các phần hướng dẫn của người dùng ngoài block. Hủy thay đổi nếu có xung đột với file thuộc toolkit đã bị chỉnh. Các thư mục Skill rỗng và checkpoint được giữ để phục hồi. Tích hợp cài qua upstream có quy trình gỡ riêng. Chạy kiểm thử bằng `powershell -NoProfile -File tests/run.ps1` hoặc lệnh tương ứng của `pwsh`.
