# Serena

Chọn language server hỗ trợ ngôn ngữ và phiên bản dự án. Xem hướng dẫn upstream để cài Serena và runtime tương ứng. Kiểm tra `/mcp` trước khi đăng ký. Với Codex, upstream hướng dẫn `serena setup codex` hoặc đăng ký stdio `serena start-mcp-server --context=codex --project-from-cwd`. Với Claude Code dùng cấu hình client upstream cho context `claude-code`. Ưu tiên scope dự án khi chỉ cần một checkout. Gỡ server theo đúng scope đã đăng ký.

Xác nhận project đang active, kiểm tra metadata để chọn tìm symbol, tìm references và đọc đúng class/function. Xác minh kết quả đối với code động và language server chưa index xong bằng `rg` và đọc dòng gốc. Dùng ngôn ngữ cần thiết để giới hạn thời gian index.

[Kết nối client](https://oraios.github.io/serena/02-usage/030_clients) · [Chạy server](https://oraios.github.io/serena/02-usage/020_running.html)
