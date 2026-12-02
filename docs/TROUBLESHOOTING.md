# Xử lý sự cố

| Triệu chứng | Cách xử lý |
| --- | --- |
| Skill không xuất hiện | Chạy `doctor.ps1`, kiểm tra flat discovery, phiên local và mở phiên mới. Xem `/skills` và kiểm tra Skill cùng tên. |
| Block Codex không được đọc | Kiểm tra `CODEX_HOME` và `AGENTS.override.md`, sau đó quyết định nơi đặt quy tắc. |
| Xung đột file hoặc block | Sao lưu thủ công nội dung người dùng và phục hồi đúng bản do toolkit quản lý trước khi thử lại. |
| Có pending transaction | Dùng cùng đường dẫn cấu hình và chạy lại thao tác ghi. Nếu file thay đổi ngoài transaction, sao lưu cả file hiện tại rồi xử lý xung đột trước. |
| Thiếu lệnh trên PATH | Dùng `Get-Command <name> -All`, kiểm tra binary chính xác và mở shell mới sau thay đổi PATH. |
| RTK che mất chi tiết lỗi | Chạy lệnh gốc, giữ mã thoát và chỉ đọc phần lỗi liên quan. |
| Tool bị gọi hai lần | Kiểm tra plugin, MCP và hook ở từng scope. Dùng một cơ chế cho mỗi điểm xử lý. |
| Context Mode thiếu Node/Git Bash | Đọc guide upstream cho bản đang chạy, dùng công cụ native có giới hạn khi chưa đáp ứng điều kiện. |
