# Bảo mật

- Installer giới hạn ghi theo những file đã quản lý hoặc đích mới, so sánh nội dung trước các thao tác và từ chối reparse point. Một tiến trình toolkit giữ khóa trong lúc lập kế hoạch và ghi. Nhật ký pending hỗ trợ phục hồi khi bị dừng giữa chừng.
- State và checkpoint chứa bản sao nội dung Skill và managed block. Pending journal có thể tạm chứa hướng dẫn global của người dùng để phục hồi nguyên byte. Giữ thư mục `~/.ccgr-ai-skills` trong profile riêng và tránh commit hoặc chia sẻ.
- Xem xét plugin, package và script upstream trước khi bật. Dùng quyền người dùng thường và kiểm tra hook từ đúng nguồn, phạm vi. Chỉ cấp quyền truy cập dự án cho MCP phù hợp.
- Lọc bí mật và PII trước khi index hoặc đưa vào prompt. Với Context7 chỉ gửi tên, phiên bản thư viện và câu hỏi. Kiểm tra network access trước khi dùng tích hợp có thể truyền dữ liệu.
- Thanh toán dùng fixture hoặc sandbox. Công việc production, xóa dữ liệu, rollback DB và sửa hạ tầng cần xác nhận riêng.
