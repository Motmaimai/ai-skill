# RTK

Xác minh binary với `Get-Command rtk -All` và `rtk --version`. Cài trên Windows bằng `winget install --id rtk-ai.rtk --exact` hoặc chọn binary từ GitHub Releases. Kiểm tra publisher và phiên bản trước khi thực thi. Nâng cấp và gỡ qua WinGet nếu dùng WinGet để cài.

Dùng thủ công trong shell của cả hai agent, ví dụ `rtk git status`, `rtk git diff`, `rtk git log` và `rtk rg`. RTK 1.2.0 phân biệt `rtk rg` và `rtk grep`. Dùng `rtk rg` khi chỉ có ripgrep trên PATH. Xem `rtk --help` để kiểm tra lệnh listing, package, build hoặc test được hỗ trợ. Dùng `rtk gain` hoặc `rtk gain --format json` theo khả năng phiên bản. Chỉ số là ước lượng từ byte. Giữ mã thoát và chạy lệnh gốc khi tóm tắt lược bỏ nguyên nhân.

Hook là tùy chọn. Kiểm tra `rtk init --help` và guide upstream trước khi cân nhắc `rtk init -g --codex` hoặc tùy chọn tương ứng cho Claude Code. Xem diff cấu hình và trình duyệt hook của agent trước khi tin cậy. Khi Context Mode đang định tuyến shell, giữ RTK ở chế độ thủ công cho đến khi đã kiểm tra việc thay lệnh và mã thoát bằng fixture.

[RTK chính thức](https://github.com/rtk-ai/rtk) · [RTK gain](https://www.rtk-ai.app/docs/analytics/gain/)
